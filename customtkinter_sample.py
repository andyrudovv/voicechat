import customtkinter as ctk

ctk.set_appearance_mode("System")  # Modes: "System" (default), "Dark", "Light"
ctk.set_default_color_theme("blue")  # Themes: "blue" (default), "green", "dark-blue"

class App(ctk.CTk):
    def __init__(self):
        super().__init__()
        self.title("CustomTkinter Chat App")
        self.geometry("800x600")  # Increased size for better layout

        # Configure grid layout (2x1)
        self.grid_columnconfigure(1, weight=1)
        self.grid_rowconfigure(0, weight=1)

        # Contacts list (left side)
        self.contacts_frame = ctk.CTkFrame(self, width=200)
        self.contacts_frame.grid(row=0, column=0, padx=(10, 5), pady=10, sticky="nsew")

        self.contacts_label = ctk.CTkLabel(self.contacts_frame, text="Contacts", font=ctk.CTkFont(size=16, weight="bold"))
        self.contacts_label.pack(pady=(10, 0))

        # Scrollable frame for contacts
        self.scrollable_frame = ctk.CTkScrollableFrame(self.contacts_frame, width=180)
        self.scrollable_frame.pack(padx=10, pady=5, fill="both", expand=True)

        self.contact_buttons = []
        for i in range(50):  # Example contacts
            contact_name = f"Contact {i+1}"
            button = ctk.CTkButton(self.scrollable_frame, text=contact_name, command=lambda name=contact_name: self.on_contact_click(name), fg_color="transparent", border_width=0, corner_radius=0, hover_color=("gray70", "gray30"))
            button.pack(pady=5, fill="x")
            self.contact_buttons.append(button)

        # Messages area (right side)
        self.messages_frame = ctk.CTkFrame(self)
        self.messages_frame.grid(row=0, column=1, padx=(5, 10), pady=10, sticky="nsew")

        self.messages_label = ctk.CTkLabel(self.messages_frame, text="Messages", font=ctk.CTkFont(size=16, weight="bold"))
        self.messages_label.pack(pady=(10, 0))

        self.message_textbox = ctk.CTkTextbox(self.messages_frame, state="disabled")
        self.message_textbox.pack(padx=10, pady=10, fill="both", expand=True)

        # Message input
        self.input_frame = ctk.CTkFrame(self.messages_frame)
        self.input_frame.pack(padx=10, pady=(0, 10), fill="x")
        self.input_frame.grid_columnconfigure(0, weight=1)
        self.input_frame.grid_columnconfigure(1, weight=0)

        self.message_entry = ctk.CTkEntry(self.input_frame, placeholder_text="Type a message...")
        self.message_entry.grid(row=0, column=0, padx=(0, 5), pady=5, sticky="ew")

        self.send_button = ctk.CTkButton(self.input_frame, text="Send", command=self.on_send_click)
        self.send_button.grid(row=0, column=1, padx=(5, 0), pady=5, sticky="e")

        self.current_contact = None

    def on_contact_click(self, contact_name):
        self.current_contact = contact_name
        self.messages_label.configure(text=f"Messages with {contact_name}")
        self.message_textbox.configure(state="normal")
        self.message_textbox.delete("0.0", "end")  # Clear previous messages
        self.message_textbox.insert("0.0", f"Start of conversation with {contact_name}...\n") # Example message
        self.message_textbox.configure(state="disabled")

    def on_send_click(self):
        if self.current_contact:
            message = self.message_entry.get()
            if message:
                self.message_textbox.configure(state="normal")
                self.message_textbox.insert("end", f"You: {message}\n")
                self.message_textbox.configure(state="disabled")
                self.message_entry.delete(0, "end")
        else:
            print("No contact selected.")


if __name__ == "__main__":
    app = App()
    app.mainloop()