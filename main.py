import tkinter as tk
from tkinter import ttk, messagebox

import db
from screens import SCREENS, LOOKUPS
from validation import clean, check_rules

GREEN, WHITE = "#14532d", "white"

def friendly(error):
    text = str(error)
    if "REFERENCE constraint" in text:
        return "This record is being used in another table. Delete the related record first."
    if "UNIQUE" in text or "duplicate key" in text:
        return "This record already exists. Please use a unique value."
    if "Could not find stored procedure" in text:
        return "The stored procedure was not found. Run the supplied SQL script in SQL Server Management Studio."
    return text

class CrudScreen(ttk.Frame):

    def __init__(self, parent, title):
        super().__init__(parent, padding=15)
        self.table, self.key, self.proc, self.fields = SCREENS[title]
        self.columns = [self.key] + [f[0] for f in self.fields]
        self.selected = None
        self.widgets, self.choices = {}, {}
        ttk.Label(self, text=title, font=("Segoe UI", 18, "bold")).pack(anchor="w")

        form = ttk.Frame(self)
        form.pack(fill="x", pady=10)
        for i, (col, label, kind, required) in enumerate(self.fields):
            row, c = divmod(i, 3)
            ttk.Label(form, text=label + (" *" if required else "")).grid(row=row, column=c * 2, sticky="w", padx=5, pady=4)
            if isinstance(kind, list) or kind.startswith("fk:"):
                w = ttk.Combobox(form, state="readonly", width=24,
                                 values=kind if isinstance(kind, list) else [])
            else:
                w = ttk.Entry(form, width=27, show="*" if kind == "password" else "")
            w.grid(row=row, column=c * 2 + 1, sticky="w", padx=5, pady=4)
            self.widgets[col] = w

        bar = ttk.Frame(self)
        bar.pack(fill="x", pady=5)
        for text, command in (("Insert", self.insert), ("Update", self.update_record),
                              ("Delete", self.delete), ("Clear", self.clear)):
            ttk.Button(bar, text=text, command=command).pack(side="left", padx=3)
        ttk.Button(bar, text="View All", command=self.view_all).pack(side="right", padx=3)
        ttk.Button(bar, text="Search", command=self.search).pack(side="right", padx=3)
        self.search_box = ttk.Entry(bar, width=25)
        self.search_box.pack(side="right", padx=3)
        self.search_box.bind("<Return>", lambda e: self.search())

        box = ttk.Frame(self)
        box.pack(fill="both", expand=True)
        self.grid_view = ttk.Treeview(box, columns=self.columns, show="headings", selectmode="browse")
        for col in self.columns:
            self.grid_view.heading(col, text=col.replace("_", " ").title())
            self.grid_view.column(col, width=120, minwidth=90)
        ys = ttk.Scrollbar(box, orient="vertical", command=self.grid_view.yview)
        xs = ttk.Scrollbar(box, orient="horizontal", command=self.grid_view.xview)
        self.grid_view.configure(yscrollcommand=ys.set, xscrollcommand=xs.set)
        ys.pack(side="right", fill="y")
        xs.pack(side="bottom", fill="x")
        self.grid_view.pack(fill="both", expand=True)
        self.grid_view.bind("<<TreeviewSelect>>", self.on_select)
        self.rows = {}
        self.run(self.load_lookups)
        self.run(self.load)

    def run(self, action):
        try:
            action()
            return True
        except ValueError as e:
            messagebox.showwarning("Validation", str(e))
        except Exception as e:
            messagebox.showerror("Error", friendly(e))
        return False

    def load_lookups(self):
        for col, _, kind, _ in self.fields:
            if isinstance(kind, str) and kind.startswith("fk:"):
                items = {r[0]: f"{r[0]} - {r[1]}" for r in db.query(LOOKUPS[kind[3:]])}
                self.choices[col] = items
                self.widgets[col]["values"] = list(items.values())

    def load(self, term=""):
        names = ", ".join(f"[{c}]" for c in self.columns)
        sql, params = f"SELECT {names} FROM {self.table}", []
        if term:
            searchable = [c for c in self.columns if c != "password"]
            sql += " WHERE " + " OR ".join(f"CAST([{c}] AS NVARCHAR(MAX)) LIKE ?" for c in searchable)
            params = [f"%{term}%"] * len(searchable)
        data = db.query(sql + f" ORDER BY [{self.key}]", params)
        self.grid_view.delete(*self.grid_view.get_children())
        self.rows = {}
        for row in data:
            shown = ["" if v is None else v for v in row]
            if "password" in self.columns:
                shown[self.columns.index("password")] = "****"
            item = self.grid_view.insert("", "end", values=[str(v) for v in shown])
            self.rows[item] = row

    def on_select(self, _event=None):
        picked = self.grid_view.selection()
        if not picked:
            return
        row = self.rows[picked[0]]
        self.selected = row[0]
        for (col, _, _, _), value in zip(self.fields, row[1:]):
            text = "" if value is None else str(self.choices.get(col, {}).get(value, value))
            self.set_value(col, text)

    def set_value(self, col, text):
        w = self.widgets[col]
        if isinstance(w, ttk.Combobox):
            w.set(text)
        else:
            w.delete(0, "end")
            w.insert(0, text)

    def read_form(self):
        data = {}
        for col, label, kind, required in self.fields:
            text = self.widgets[col].get()
            if isinstance(kind, str) and kind.startswith("fk:"):
                value = int(text.split(" - ")[0]) if text else None
                if value is None and required:
                    raise ValueError(f"Please select {label}.")
            else:
                value = clean(text, label, "text" if isinstance(kind, list) else kind, required)
            data[col] = value
        teams = None
        if self.table in ("MatchScheduling", "MatchResults"):
            teams = db.query("SELECT team1_id, team2_id FROM Matches WHERE match_id = ?", [data["match_id"]])[0]
        check_rules(self.table, data, teams)
        return data

    def finish(self, message):
        self.clear()
        self.load_lookups()
        self.load()
        messagebox.showinfo("Success", message)

    def insert(self):
        def action():
            data = self.read_form()
            params = ", ".join(f"@{c} = ?" for c in data)
            db.execute(f"EXEC {self.proc} {params}", data.values())
            self.finish("Record saved successfully.")
        self.run(action)

    def update_record(self):
        if self.selected is None:
            return messagebox.showwarning("Update", "Please select a record from the table first.")

        def action():
            data = self.read_form()
            sets = ", ".join(f"[{c}] = ?" for c in data)
            db.execute(f"UPDATE {self.table} SET {sets} WHERE [{self.key}] = ?",
                       list(data.values()) + [self.selected])
            self.finish("Record updated successfully.")
        self.run(action)

    def delete(self):
        if self.selected is None:
            return messagebox.showwarning("Delete", "Please select a record from the table first.")
        if not messagebox.askyesno("Confirm", "Are you sure you want to delete this record?"):
            return

        def action():
            db.execute(f"DELETE FROM {self.table} WHERE [{self.key}] = ?", [self.selected])
            self.finish("Record deleted successfully.")
        self.run(action)

    def search(self):
        term = self.search_box.get().strip()
        if not term:
            return messagebox.showwarning("Search", "Please enter a search term.")

        def action():
            self.clear()
            self.load(term)
            if not self.rows:
                messagebox.showinfo("Search", "No records were found.")
        self.run(action)

    def view_all(self):
        self.search_box.delete(0, "end")
        self.clear()
        self.run(self.load)

    def clear(self):
        self.selected = None
        for col in self.widgets:
            self.set_value(col, "")
        self.grid_view.selection_set(())

class App(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("Cricket Management System")
        self.geometry("1150x680")
        self.minsize(1000, 600)
        style = ttk.Style(self)
        style.theme_use("vista" if "vista" in style.theme_names() else "clam")
        self.show_login()

    def reset(self):
        for w in self.winfo_children():
            w.destroy()

    def show_login(self):
        self.reset()
        box = ttk.Frame(self, padding=30)
        box.place(relx=0.5, rely=0.45, anchor="center")
        ttk.Label(box, text="Cricket Management System", font=("Segoe UI", 20, "bold")).grid(row=0, columnspan=2, pady=20)
        ttk.Label(box, text="Username").grid(row=1, column=0, sticky="w", pady=5)
        user = ttk.Entry(box, width=30)
        user.grid(row=1, column=1)
        ttk.Label(box, text="Password").grid(row=2, column=0, sticky="w", pady=5)
        password = ttk.Entry(box, width=30, show="*")
        password.grid(row=2, column=1)
        user.focus()

        def login(_event=None):
            if not user.get().strip() or not password.get():
                return messagebox.showwarning("Login", "Please enter both username and password.")
            try:
                found = db.query("SELECT username, [role] FROM Users WHERE username = ? AND [password] = ?",
                                 [user.get().strip(), password.get()])
            except Exception as e:
                return messagebox.showerror("Connection Error", str(e))
            if not found:
                return messagebox.showerror("Login", "Incorrect username or password.")
            self.unbind("<Return>")
            self.show_main(*found[0])

        ttk.Button(box, text="Login", command=login).grid(row=3, columnspan=2, pady=20)
        self.bind("<Return>", login)

    def show_main(self, username, role):
        self.reset()
        menu = tk.Frame(self, bg=GREEN, width=190)
        menu.pack(side="left", fill="y")
        self.content = ttk.Frame(self)
        self.content.pack(side="left", fill="both", expand=True)

        def button(text, command):
            tk.Button(menu, text=text, command=command, bg=GREEN, fg=WHITE, relief="flat",
                      anchor="w", padx=20, width=18, font=("Segoe UI", 10)).pack(fill="x", pady=2)

        tk.Label(menu, text=f"{username}\n({role})", bg=GREEN, fg=WHITE, pady=15).pack()
        button("Dashboard", lambda: self.show_dashboard())
        for title in SCREENS:
            if title == "Users" and role != "Admin":
                continue
            button(title, lambda t=title: self.open(t))
        button("Logout", self.show_login)
        self.show_dashboard()

    def clear_content(self):
        for w in self.content.winfo_children():
            w.destroy()

    def open(self, title):
        self.clear_content()
        CrudScreen(self.content, title).pack(fill="both", expand=True)

    def show_dashboard(self):
        self.clear_content()
        ttk.Label(self.content, text="Dashboard", font=("Segoe UI", 22, "bold")).pack(anchor="w", padx=25, pady=20)
        cards = ttk.Frame(self.content)
        cards.pack(anchor="w", padx=20)
        for i, (name, table) in enumerate((("Players", "Players"), ("Teams", "Teams"),
                                           ("Matches", "Matches"), ("Results", "MatchResults"))):
            try:
                count = db.query(f"SELECT COUNT(*) FROM {table}")[0][0]
            except Exception:
                count = "-"
            tk.Label(cards, text=f"{count}\n{name}", bg=GREEN, fg=WHITE, width=13, height=4,
                     font=("Segoe UI", 15, "bold")).grid(row=0, column=i, padx=6)

if __name__ == "__main__":
    App().mainloop()
