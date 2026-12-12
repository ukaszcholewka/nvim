return {
  "niT-Tin/springboot-start.nvim",
  cmd = { "SpringBootStartMenu" },
  config = function()
    require("springboot-start").setup()
  end
}
