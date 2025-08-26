# Source files
SRCS =	ft_printf.c \
		ft_handle_format.c \
		ft_putchr_o.c \
		ft_putstr_o.c \
		ft_putnbr_o.c \
		ft_puthex.c \
		ft_putptr.c \

# Libft
LIBFT_PATH		=	./libft
LIBFT			=	$(LIBFT_PATH)/libft.a
# Object files (regular)
OBJS = $(SRCS:.c=.o)

# Compiler and flags
CC = cc
CFLAGS = -Wall -Werror -Wextra
NAME = libftprintf.a

# Default target: build the library
all: $(NAME)

# Build the main library from regular object files
$(NAME): $(LIBFT) $(OBJS)
	cp	$(LIBFT) $(NAME)
	ar rcs $(NAME) $(OBJS)

$(LIBFT):
	make -C $(LIBFT_PATH) all

# Clean: remove object files
clean:
	make -C $(LIBFT_PATH) clean
	rm -f $(OBJS)

# Full clean: remove object files and the library
fclean: clean
	make -C $(LIBFT_PATH) fclean
	rm -f $(NAME)

# Rebuild everything: clean and then all
re: fclean all

# Phony targets
.PHONY: all clean fclean re 