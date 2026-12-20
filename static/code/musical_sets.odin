package main

import "core:fmt"
import "core:bufio"
import "core:os"
import "core:strings"
import "core:slice"

main :: proc()
{
    reader: bufio.Reader
    bufio.reader_init(&reader, os.to_stream(os.stdin))
    defer bufio.reader_destroy(&reader)

    output_sb := strings.builder_make()
    defer strings.builder_destroy(&output_sb)

    sb := strings.builder_make()
    defer strings.builder_destroy(&sb)

    visited_strings: [dynamic]string
    for
    {
        strings.builder_reset(&sb)

        fmt.print("\n> ")
        os.flush(os.stdout)

        // ---------------------------------------------------------- read input
        line, err := bufio.reader_read_string(&reader, '\n', context.temp_allocator)
        if err != nil {
            continue
        }

        input := strings.trim_space(line)
        if len(input) == 0 {
            continue
        }
        if input == "exit" {
            break
        }

        // ---------------------------------------------------------- processing
        order := len(input)
        arr: [dynamic]i32
        defer delete(arr)

        // ------------------------------ convert to int array
        valid := true
        for i in 0..<order
        {
            append(&arr, 0)
            arr[i], valid = map_char_to_int(input[i])

            if !valid {
                fmt.printfln("Invalid String: {}", input )
                break
            }
        }
        if !valid {
            continue
        }
        fmt.printfln("Valid String: {}", input )

        // ------------------------------ get all modes
        strings.write_string(&sb, "(")

        visited := false
        for i in 0..<order
        {
            str := map_int_arr_to_string(arr[:])
            fmt.printfln("{} ", str)
            visited = slice.contains(visited_strings[:], str)
            if visited {
                if i == 0 {
                    fmt.printfln("Already Visited: {}", str)
                }
                else {
                    visited = false
                }
                break
            }
            append(&visited_strings, str)
            if i > 0 {
                strings.write_string(&sb, " ")
            }
            strings.write_string(&sb, str)

            // ------------------------------ transpose string
            sub := arr[1]
            for j in 0..<order
            {
                arr[j] = (arr[j] - sub + 12) % 12
            }

            first := arr[0]
            for j in 0..<(order-1)
            {
                arr[j] = arr[j + 1]
            }
            arr[order - 1] = first
        }
        if visited {
            continue
        }

        strings.write_string(&sb, ")")
        fmt.printfln("{}", strings.to_string(sb))

        strings.write_string(&output_sb, strings.to_string(sb))
        strings.write_string(&output_sb, "\n")
    }

    output := strings.to_string(output_sb)
    err := os.write_entire_file("output.txt", transmute([]byte)output)
}

map_char_to_int :: proc(c: u8) -> (i32, bool)
{
    switch c
    {
        case '0', 'C', 'c':
            return 0, true
        case '1':
            return 1, true
        case '2':
            return 2, true
        case '3':
            return 3, true
        case '4':
            return 4, true
        case '5':
            return 5, true
        case '6':
            return 6, true
        case '7':
            return 7, true
        case '8':
            return 8, true
        case '9':
            return 9, true
        case 'X', 'x':
            return 10, true
        case 'Y', 'y':
            return 11, true
        case:
            return -1, false
    }
}

map_int_to_char :: proc(i: i32) -> u8
{
    switch i
    {
        case 0:
            return 'C'
        case 1:
            return '1'
        case 2:
            return '2'
        case 3:
            return '3'
        case 4:
            return '4'
        case 5:
            return '5'
        case 6:
            return '6'
        case 7:
            return '7'
        case 8:
            return '8'
        case 9:
            return '9'
        case 10:
            return 'X'
        case 11:
            return 'Y'
        case:
            return ' '
    }
}

map_int_arr_to_string :: proc(arr: []i32) -> string
{
    chars: [dynamic]u8
    defer delete(chars)

    for i in 0..<len(arr)
    {
        append(&chars, ' ')
        chars[i] = map_int_to_char(arr[i])
    }

    return strings.clone(string(chars[:]))
}