import time


# Завдання 1


def odd_numbers(start, end):
    for number in range(start, end + 1):
        if number % 2 != 0:
            yield number


# Завдання 2


def outside_range(numbers_list, start, end):
    for number in numbers_list:
        if number < start or number > end:
            yield number


# Завдання 3


def horizontal_line(symbol):
    print(symbol * 10)


def vertical_line(symbol):
    for _ in range(10):
        print(symbol)


def show_line(symbol, function_to_call):
    function_to_call(symbol)


# Завдання 4 і 5


def timer_decorator(func):
    def wrapper(*args, **kwargs):
        start_time = time.time()
        result = func(*args, **kwargs)
        end_time = time.time()
        print(f"\nЧас виконання: {end_time - start_time:.6f} секунд")
        return result
    return wrapper


@timer_decorator
def even_numbers(start=0, end=100000):
    even_list = []
    for number in range(start, end + 1):
        if number % 2 == 0:
            even_list.append(number)
    return even_list


# Перевірка роботи


if __name__ == "__main__":
    print("Завдання 1:")
    print(list(odd_numbers(1, 20)))

    print("\nЗавдання 2:")
    test_list = [1, 5, 10, 15, 20, 25, 30]
    print(list(outside_range(test_list, 10, 20)))

    print("\nЗавдання 3:")
    show_line("*", horizontal_line)
    print()
    show_line("#", vertical_line)

    print("\nЗавдання 4 і 5:")
    evens = even_numbers(0, 100000)
    print(evens)
