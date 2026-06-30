# ft_printf

A custom implementation of the standard C `printf` function, written as part of the 42 curriculum.

## Description

`ft_printf` replicates the behavior of `printf` with the following conversions:

| Specifier | Output |
|-----------|--------|
| `%c` | Character |
| `%s` | String |
| `%d` / `%i` | Signed integer |
| `%u` | Unsigned integer |
| `%x` | Hexadecimal (lowercase) |
| `%X` | Hexadecimal (uppercase) |
| `%p` | Pointer address |
| `%%` | Percent sign |

## Compilation

```sh
make          # builds libftprintf.a
make clean    # removes object files
make fclean   # removes object files and the library
make re       # rebuilds everything
```

The library includes `libft` as a dependency.

## Usage

```c
#include "ft_printf.h"

int main(void)
{
    int len;

    len = ft_printf("Hello %s, your age is %d\n", "Alice", 25);
    ft_printf("Hex: %x, Pointer: %p\n", 255, &len);
    return (0);
}
```

Compile with:

```sh
cc main.c libftprintf.a -o program
```

## Functions

| Function | Description |
|----------|-------------|
| `ft_printf` | Main entry point, parses the format string |
| `ft_handle_format` | Dispatches conversion specifiers |
| `ft_putchr_o` | Writes a single character |
| `ft_putstr_o` | Writes a string, handles `NULL` |
| `ft_putnbr_o` | Writes a signed/unsigned integer |
| `ft_puthex` | Writes a number in hexadecimal |
| `ft_putptr` | Writes a pointer address |

## Author

**dikhalil** — [dikhalil@student.42amman.com]
