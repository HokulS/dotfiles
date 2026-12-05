return {
    {
        'nvim-mini/mini.nvim',
	verion = false,
	config = function()
	    require('mini.ai').setup()
	    require('mini.indentscope').setup()
	end
    }
}
