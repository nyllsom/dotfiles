from gi.repository import Nautilus, GObject
import subprocess
import urllib.parse
import os

KITTY_CMD = "/home/nyllsom/.local/bin/kitty-fcitx"

OPENCODE_ENV = os.environ.copy()
OPENCODE_ENV.update({
		"http_proxy": "http://127.0.0.1:10808",
		"https_proxy": "http://127.0.0.1:10808",
    "HTTP_PROXY": "http://127.0.0.1:10808",
    "HTTPS_PROXY": "http://127.0.0.1:10808"
})

def uri_to_path(uri):
    if uri and uri.startswith("file://"):
        return urllib.parse.unquote(uri[7:])
    return os.path.expanduser("~")

def normalize_target(path):
    if os.path.isfile(path):
        return os.path.dirname(path)
    return path

class OpenToolsExtension(GObject.GObject, Nautilus.MenuProvider):
    def open_in_vscode(self, menu, files):
        if files:
            path = normalize_target(uri_to_path(files[0].get_uri()))
        else:
            path = os.path.expanduser("~")

        subprocess.Popen(["code", path])

    def open_in_kitty(self, menu, files):
        if files:
            path = normalize_target(uri_to_path(files[0].get_uri()))
        else:
            path = os.path.expanduser("~")

        subprocess.Popen([KITTY_CMD], cwd=path)

    def open_in_opencode(self, menu, files):
        if files:
            path = normalize_target(uri_to_path(files[0].get_uri()))
        else:
            path = os.path.expanduser("~")

        subprocess.Popen([KITTY_CMD, "-d", path, "opencode"], env=OPENCODE_ENV)

    def open_current_folder_in_vscode(self, menu, current_folder):
        path = uri_to_path(current_folder.get_uri())
        subprocess.Popen(["code", path])

    def open_current_folder_in_kitty(self, menu, current_folder):
        path = uri_to_path(current_folder.get_uri())
        subprocess.Popen([KITTY_CMD], cwd=path)

    def open_current_folder_in_opencode(self, menu, current_folder):
        path = uri_to_path(current_folder.get_uri())
        subprocess.Popen([KITTY_CMD, "-d", path, "opencode"], env=OPENCODE_ENV)

    def get_file_items(self, files):
        vscode_item = Nautilus.MenuItem(
            name="OpenToolsExtension::OpenInVSCode",
            label="Open in VS Code",
            tip="Open selected file or folder in VS Code"
        )
        vscode_item.connect("activate", self.open_in_vscode, files)

        kitty_item = Nautilus.MenuItem(
            name="OpenToolsExtension::OpenInKitty",
            label="Open in kitty",
            tip="Open selected file or folder in kitty"
        )
        kitty_item.connect("activate", self.open_in_kitty, files)

        opencode_item = Nautilus.MenuItem(
            name="OpenToolsExtension::OpenInOpencode",
            label="Open in Opencode",
            tip="Open selected file or folder in Opencode"
        )
        opencode_item.connect("activate", self.open_in_opencode, files)

        return [vscode_item, kitty_item, opencode_item]

    def get_background_items(self, current_folder):
        vscode_item = Nautilus.MenuItem(
            name="OpenToolsExtension::OpenCurrentFolderInVSCode",
            label="Open in VS Code",
            tip="Open current folder in VS Code"
        )
        vscode_item.connect("activate", self.open_current_folder_in_vscode, current_folder)

        kitty_item = Nautilus.MenuItem(
            name="OpenToolsExtension::OpenCurrentFolderInKitty",
            label="Open in kitty",
            tip="Open current folder in kitty"
        )
        kitty_item.connect("activate", self.open_current_folder_in_kitty, current_folder)

        opencode_item = Nautilus.MenuItem(
            name="OpenToolsExtension::OpenCurrentFolderInOpencode",
            label="Open in Opencode",
            tip="Open current folder in Opencode"
        )
        opencode_item.connect("activate", self.open_current_folder_in_opencode, current_folder)

        return [vscode_item, kitty_item, opencode_item]
