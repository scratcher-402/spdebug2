
#define SPDEBUG_IMPLEMENTATION
#include "spdebug.h"

int main() {
    // Объект debug_config используется для управления логированием.
    // Можно задать уровень логирования, имя файла, имя программы.
    debug_config.log_file_path = "example.log";

    // Макрос для инициализации библиотеки и лог-файла.
    // Его использовать необязательно, но если использовать,
    // то лог-файл не будет создан.
    $init;

    // Вывод логов с разными уровнями.
    // Функции поддерживают форматирование вывода, как в функции printf.
    $debug("Hello World");
    $verbose("spdebug2 supports different log levels");
    int a = 2, b = 2;
    $info("%d + %d = %d", a, b, a + b);
    $warn("Some warning");
    $err("Some error");
    $fatal("Some fatal error");

    // Детальный вывод строк (с индексами, экранированием непечатных символов)
    const char* str = "Hello\tSPDebug2\n\xea";
    $vs(str);

    int arr[5] = {67, 42, 52, 57, 376};

    // Детальный вывод массивов
    $vd(arr, 5);

    // Hex Dump объектов (автоматическое определление размера)
    $xdi(arr);
    // Hex Dump массивов байт (если размер нельзя определить через sizeof)
    $xdv(arr, 5 * sizeof(int));

    return 0;
}
