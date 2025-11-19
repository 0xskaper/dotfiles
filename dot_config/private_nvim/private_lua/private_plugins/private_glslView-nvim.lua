return {
  "timtro/glslView-nvim",
  config = function()
    require("glslView").setup({
      viewer_path = "glslViewer",
      args = { "-w 200 -h 200" },
    })
  end,
}
