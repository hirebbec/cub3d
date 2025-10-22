NAME        = cub3D

SRC_D       = srcs
GNL_D       = gnl
LIBFT_D     = libft
MLX_D       = minilibx

SRCS        = $(SRC_D)/init/map_reader.c \
              $(SRC_D)/init/map_validate.c \
              $(SRC_D)/init/color_reader.c \
              $(SRC_D)/init/player_pos.c \
              $(SRC_D)/init/init_pic.c \
              $(SRC_D)/raycast/update_screen.c \
              $(SRC_D)/raycast/second.c \
              $(SRC_D)/raycast/first.c \
              $(SRC_D)/raycast/third.c \
              $(SRC_D)/raycast/fourth.c \
              $(SRC_D)/raycast/utils.c \
              $(SRC_D)/raycast/raycast.c \
              $(SRC_D)/raycast/mini_map.c \
              $(SRC_D)/raycast/wall_collion.c \
              $(SRC_D)/raycast/mouse_move.c \
              $(SRC_D)/raycast/hit_tmp_1.c \
              $(SRC_D)/raycast/hit_tmp_2.c \
              $(SRC_D)/raycast/hit_tmp_3.c \
              $(SRC_D)/raycast/hit_tmp_4.c \
              $(SRC_D)/moves/turning.c \
              $(SRC_D)/moves/WASD.c \
              $(SRC_D)/init/pic_validate.c \
              $(SRC_D)/init/map_fixer.c \
              $(SRC_D)/init/pic_reader.c \
              $(SRC_D)/init/color_pos_checker.c \
              $(GNL_D)/get_next_line.c \
              $(GNL_D)/get_next_line_utils.c \
              main.c

OBJS        = $(SRCS:.c=.o)

CC          = gcc
RM          = rm -rf
CFLAGS      = -Wall -Wextra -Werror

# --- Автоопределение ОС ---
UNAME_S := $(shell uname -s)

ifeq ($(UNAME_S),Linux)
    MLX_FLAGS = -L$(MLX_D) -lmlx -lXext -lX11 -lm -lbsd
else
    MLX_FLAGS = -L$(MLX_D) -lmlx -framework OpenGL -framework AppKit
endif

MLX_PATH    = $(MLX_D)/libmlx.a
LIBFT_PATH  = $(LIBFT_D)/libft.a

INCLUDES    = -I include -I $(LIBFT_D) -I $(MLX_D)

# --- Основное правило сборки ---
all: $(NAME)

$(NAME): $(OBJS)
	@echo "🔧 Building libft..."
	$(MAKE) -C $(LIBFT_D)
	@echo "🔧 Building minilibx..."
	$(MAKE) -C $(MLX_D)
	@echo "🚀 Linking $(NAME)..."
	$(CC) $(CFLAGS) $(OBJS) $(LIBFT_PATH) $(MLX_FLAGS) -o $(NAME)

# --- Компиляция .c -> .o ---
%.o: %.c
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

# --- Очистка ---
clean:
	$(MAKE) clean -C $(LIBFT_D)
	$(MAKE) clean -C $(MLX_D)
	$(RM) $(OBJS)

fclean: clean
	$(MAKE) fclean -C $(LIBFT_D)
	$(RM) $(NAME)

re: fclean all

norm:
	norminette include main.c srcs gnl libft

.PHONY: all clean fclean re norm
