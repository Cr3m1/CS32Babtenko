class PositiveNumbersSorter:
    """Клас, який сортує список і залишає лише додатні числа."""

    def __init__(self, numbers, student_name="Бабтенко Демід Андрійович", group="КН-32"):
        """Приймає список чисел і дані студента."""
        self.numbers = list(numbers)
        self.student_name = student_name
        self.group = group
        self._result = None

    def process(self):
        """Відсортовує список і залишає лише додатні значення."""
        self._result = sorted(number for number in self.numbers if number > 0)
        return self._result

    @property
    def result(self):
        """Повертає відсортований список додатних чисел."""
        if self._result is None:
            self.process()
        return self._result

    def __str__(self):
        """Виводить ім'я та групу студента."""
        return f"Студент: {self.student_name}, Група: {self.group}"


if __name__ == "__main__":
    datasets = [
        [1, -5, 2, 0, 6, 8, 3],
        [-10, -3, 0, 4, 4, 9],
        [15, 2, -1, 7, 0, -8, 5],
    ]

    print("=== Демонстрація роботи класу PositiveNumbersSorter ===")
    print()

    for index, numbers in enumerate(datasets, start=1):
        sorter = PositiveNumbersSorter(numbers)
        print(sorter)
        print(f"Об'єкт {index}")
        print(f"Вхідний список: {sorter.numbers}")
        sorter.process()
        print(f"Відсортовані додатні числа: {sorter.result}")
        print()
