return {
	"goolord/alpha-nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		dashboard.section.header.val = {
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                 Solve Better Problems In Life!                                                         ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                      My melancholy is the most faithful mistress I have known;                                         ]],
			[[                                            what wonder, then, that I love her in return.                                               ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
			[[                                                                                                                                        ]],
		}

		dashboard.section.buttons.val = {}
		alpha.setup(dashboard.opts)
	end,
}
