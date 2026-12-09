package = "org.conman.cbor"
version = "1.4.1-1"
source = {
   url = "git+https://github.com/spc476/CBOR.git",
   tag = "1.4.1"
}
description = {
   summary = "The most comprehensive CBOR module in the Lua universe.",
   detailed = [[
	A complete implementation of CBOR (Concise Binary Object
	Representation) with all the currently defined bells and whistles,
	including string, array and map references (if so desired).  A
	simpler, small implementation of CBOR is also provided for less
	intensive or simpler uses.
	]],
   homepage = "http://github.com/spc476/CBOR.git",
   license = "LGPL3+",
   maintainer = "Sean Conner <sean@conman.org>"
}
dependencies = {
   "lua  >= 5.1, <= 5.4",
   "lpeg ~= 1.0"
}
build = {
   type = "make",
   platforms = {
      linux = {
         build_variables = {
            CC = "gcc -std=c99"
         }
      },
      solaris = {
         build_varaibles = {
            CC = "c99"
         }
      },
      windows = {
         modules = {
            ["org.conman.cbor"] = "cbor.lua",
            ["org.conman.cbor_c"] = {
               defines = {
                  "VERSION=\"1.4.0\""
               },
               sources = {
                  "cbor_c.c",
                  "dnf.c"
               }
            },
            ["org.conman.cbor_s"] = "cbor_s.lua",
            ["org.conman.cbormisc"] = "cbormisc.lua"
         },
         type = "builtin"
      }
   },
   build_variables = {
      CC = "$(CC)",
      CFLAGS = "$(CFLAGS) -DNDEBUG -I$(LUA_INCDIR)",
      LDFLAGS = "$(LIBFLAG)",
      LUA = "$(LUA)"
   },
   install_variables = {
      LIBDIR = "$(LIBDIR)",
      LUA = "$(LUA)",
      LUADIR = "$(LUADIR)"
   }
}
