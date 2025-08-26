/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   libftprintf.h                                      :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: dikhalil <dikhalil@student.42amman.com>    +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/08/24 22:44:54 by dikhalil          #+#    #+#             */
/*   Updated: 2025/08/24 23:25:59 by dikhalil         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#ifndef FT_PRINTF_H
# define FT_PRINTF_H

# include "./libft/libft.h"
# include <stdarg.h>

int	ft_printf(const char *format, ...);
int	ft_handle_format(va_list args, const char format);
int	ft_puthex(unsigned long n, char format);
int	ft_putnbr_o(long n);
int	ft_putchr_o(int c);
int	ft_putptr(void *ptr);
int	ft_putstr_o(char *s);

#endif
