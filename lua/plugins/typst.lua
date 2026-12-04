return{
  pack = {
    { src = "chomosuke/typst-preview.nvim", tag = 'v1.*'},
  },
  config = function ()
    require("configs.typst")
  end
}
