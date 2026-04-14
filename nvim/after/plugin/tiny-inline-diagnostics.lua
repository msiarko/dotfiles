vim.diagnostic.config({ virtual_text = false }) -- Disable default virtual text
require("tiny-inline-diagnostic").setup({
    -- Style preset for diagnostic messages
    -- Available options: "modern", "classic", "minimal", "powerline", "ghost", "simple", "nonerdfont", "amongus"
    preset = "modern",

    -- Set the background of the diagnostic to transparent
    transparent_bg = false,
    hi = {
        background = "None"
    }
})
