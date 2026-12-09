/* Copyright (C) 2026 Free Software Foundation, Inc.

   This file is part of GDB.

   This program is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.

   This linker script is used to produce an executable that starts with a
   non-allocatable section, does not contain a `.text` section and has three
   LOAD segments.  */

MEMORY
{
  TEXT (rx) : ORIGIN = 0x80000000, LENGTH = 0x10000
  DATA (rw) : ORIGIN = 0x80010000, LENGTH = 0x10000
}

PHDRS
{
  text PT_LOAD ;
  data1 PT_LOAD ;
  data2 PT_LOAD ;
}

SECTIONS
{
  . = SIZEOF_HEADERS;
  .my_non_alloc_sec (INFO) : { . = . + 0x10; }
  .text.all : { *(.text) } > TEXT :text
  .data : { *(.data) } > DATA :data1
  .bss : { *(.bss) } > DATA :data2
}
