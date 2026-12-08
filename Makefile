# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: lensauva <lensauva@student.42lyon.fr>      +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/12/08 21:17:23 by lensauva          #+#    #+#              #
#    Updated: 2026/12/08 21:31:29 by lensauva         ###   ########lyon.fr    #
#                                                                              #
# **************************************************************************** #

# ================================ DIRECTORY ================================= #

DIR_INC			:= .

# ================================ PROJET ==================================== #

NAME			:= push_swap
BONUS			:= checker

# ================================ FLAGS ===================================== #

CC				:= cc
CFLAGS			:= -Wall -Wextra -Werror
DEPFLAGS		:= -MMD -MP
INC				:= -I$(DIR_INC)
INC_BONUS		:= -I$(DIR_INC_BONUS)

# =============================== SOURCES ==================================== #

SRC_FILES		:= push_swap.c \
				   ft_put.c

SRC_FILES_BONUS	:= checker.c \
				   ft_put.c

SRCS			:= $(SRC_FILES)
SRCS_BONUS		:= $(SRC_FILES_BONUS)
OBJS			:= $(SRCS:%.c=%.o)
OBJS_BONUS		:= $(SRCS_BONUS:%.c=%.o)
DEPS			:= $(OBJS:%.o=%.d) $(OBJS_BONUS:%.o=%.d)

# ================================ REGLES ==================================== #

.PHONY: all bonus clean fclean re

# === MANDATORY === #

all: $(NAME)

$(NAME): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $@

# === BONUS === #

bonus: $(BONUS)

$(BONUS): $(OBJS_BONUS)
	$(CC) $(CFLAGS) $(OBJS_BONUS) -o $@

# === GENERAL === #

%.o: %.c
	$(CC) $(CFLAGS) $(DEPFLAGS) $(INC) -c $< -o $@

clean:
	rm -f $(OBJS) $(OBJS_BONUS) $(DEPS)

fclean: clean
	rm -f $(NAME) $(BONUS)

re: fclean
	$(MAKE) all

-include $(DEPS)
