def calculate_sum(numbers):
    total = 0
    for n in numbers:
        total += n
    return total


def main():
    sample_values = [10, 20, 30, 40]
    result = calculate_sum(sample_values)
    print(f"Python (interpreted via python3) -> Total sum is: {result}")


if __name__ == "__main__":
    main()
