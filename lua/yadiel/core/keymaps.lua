vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

---------------------
-- General Keymaps -------------------

-- use jk to exit insert mode
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

-- clear search highlights
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- delete single character without copying into register
-- keymap.set("n", "x", '"_x')

-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- increment
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" }) -- decrement

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

keymap.set("n", "<M-c>", '"+y', { desc = "Yank to system clipboard", silent = true })
keymap.set("n", "<leader>y", '"+y', { desc = "Yank to system clipboard", silent = true })
keymap.set("v", "<M-c>", '"+y', { desc = "Yank to system clipboard", silent = true })
keymap.set("v", "x", '"_x', { desc = "Delete without yanking", silent = true })
keymap.set("n", "x", '"_x', { desc = "Delete without yanking", silent = true })
keymap.set("x", "p", 'p:let @+=@0<CR>:let @"=@0<CR>', { silent = true, desc = "Don't copy replaced text" })
keymap.set("i", "<C-h>", "<Left>", { desc = "Move left", silent = true })
keymap.set("i", "<C-l>", "<Right>", { desc = "Move right", silent = true })
keymap.set("i", "<C-j>", "<Down>", { desc = "Move down", silent = true })
keymap.set("i", "<C-k>", "<Up>", { desc = "Move up", silent = true })
-- save
keymap.set("n", "<C-s>", "<cmd>silent! update | redraw<CR>", { desc = "Save", silent = true })
keymap.set(
	{ "i", "x" },
	"<C-s>",
	"<Esc><cmd>silent! update | redraw<CR>",
	{ desc = "Save and go to normal mode", silent = true }
)
-- Remap for dealing with word wrap
keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Move selected block up
keymap.set("x", "K", ":move '<-2<CR>gv=gv", { desc = "Move block up" })

-- Move selected block down
keymap.set("x", "J", ":move '>+1<CR>gv=gv", { desc = "Move block down" })


-- toggle wrap
keymap.set("n", "yow", function()
	local wrap_option = vim.wo.wrap
	vim.wo.wrap = not wrap_option
end, { silent = true, desc = "Toggle wrap/nowrap" })

keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center cursor", silent = true })
keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center cursor", silent = true })

vim.keymap.set('n', '<leader>ll', '<cmd>ALEFix prettier<cr>', { desc = 'ALEFix prettier', silent = true })
