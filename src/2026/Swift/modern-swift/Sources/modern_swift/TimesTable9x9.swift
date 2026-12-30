import Foundation
import BasicContainers
import simd

struct Table9x9: ~Copyable {
    var elements: [81 of Int]
}

// InlineArray<N, T> を返すパターン
func make9x9Table1() -> Table9x9 {
    var table = Table9x9(elements: .init(repeating: 0))
    for row in 0..<9 {
        for col in 0..<9 {
            table.elements[row * 9 + col] = (row + 1) * (col + 1)
        }
    }
    return table
}

// InlineArray<N, T> を引数で受け取るパターン
func make9x9Table2(table: inout Table9x9) {
    for row in 0..<9 {
        for col in 0..<9 {
            table.elements[row * 9 + col] = (row + 1) * (col + 1)
        }
    }
}

// InlineArray<N, T> を消費するパターン
func make9x9Table3(table: consuming Table9x9) -> Table9x9 {
    for row in 0..<9 {
        for col in 0..<9 {
            table.elements[row * 9 + col] = (row + 1) * (col + 1)
        }
    }
    return table
}

// UniqueArray<T> を返すパターン
func make9x9Table4() -> Swift::UniqueArray<Int> {
    var table = Swift::UniqueArray<Int>(repeating: 0, count: 81)
    for row in 0..<9 {
        for col in 0..<9 {
            table[row * 9 + col] = (row + 1) * (col + 1)
        }
    }
    return table
}

// RigidArray<T> を返すパターン
func make9x9Table5() -> RigidArray<Int> {
    var table = RigidArray<Int>(repeating: 0, count: 81)
    for row in 0..<9 {
        for col in 0..<9 {
            table[row * 9 + col] = (row + 1) * (col + 1)
        }
    }
    return table
}

// MutableCell<T> を返すパターン
func make9x9Table6() -> MutableCell<[81 of Int]> {
    let table = MutableCell<[81 of Int]>(.init(repeating: 0))
    for row in 0..<9 {
        for col in 0..<9 {
            table.value[row * 9 + col] = (row + 1) * (col + 1)
        }
    }
    return table
}

// SIMD で計算した結果を InlineArray<N, T> で返すパターン
func make9x9Table7() -> Table9x9 {
    var table = Table9x9(elements: .init(repeating: 0))
    for row in 0..<9 {
        let rowVector = SIMD8<Int32>(repeating: Int32(row + 1))
        for col in stride(from: 0, to: 9, by: 8) {
            let c = Int32(col)
            let colVector = SIMD8<Int32>(c + 1, c + 2, c + 3, c + 4, c + 5, c + 6, c + 7, c + 8)
            let resultVector = rowVector &* colVector
            for i in 0..<8 {
                if col + i < 9 {
                    table.elements[row * 9 + (col + i)] = Int(resultVector[i])
                }
            }
        }
    }
    return table
}

// SIMD8<Int32> 版
@inline(__always)
func fill9x9Row(_ row: Int, in table: inout Table9x9) {
    let multiplier = Int32(row + 1)
    let products = SIMD8<Int32>(repeating: multiplier) &* SIMD8<Int32>(1, 2, 3, 4, 5, 6, 7, 8)
    let offset = row * 9

    table.elements[offset + 0] = Int(products[0])
    table.elements[offset + 1] = Int(products[1])
    table.elements[offset + 2] = Int(products[2])
    table.elements[offset + 3] = Int(products[3])
    table.elements[offset + 4] = Int(products[4])
    table.elements[offset + 5] = Int(products[5])
    table.elements[offset + 6] = Int(products[6])
    table.elements[offset + 7] = Int(products[7])
    table.elements[offset + 8] = Int(multiplier * 9)
}

func make9x9Table8() -> Table9x9 {
    var table = Table9x9(elements: .init(repeating: 0))
    fill9x9Row(0, in: &table)
    fill9x9Row(1, in: &table)
    fill9x9Row(2, in: &table)
    fill9x9Row(3, in: &table)
    fill9x9Row(4, in: &table)
    fill9x9Row(5, in: &table)
    fill9x9Row(6, in: &table)
    fill9x9Row(7, in: &table)
    fill9x9Row(8, in: &table)
    return table
}

// MARK: - Print

func print9x9Table() {
    let table = make9x9Table1()
    for row in 0..<9 {
        for col in 0..<9 {
            let value = table.elements[row * 9 + col]
            print(value, terminator: "\t")
        }
        print()
    }
}

func print9x9Table2() {
    var table = Table9x9(elements: .init(repeating: 0))
    make9x9Table2(table: &table)
    for row in 0..<9 {
        for col in 0..<9 {
            let value = table.elements[row * 9 + col]
            print(value, terminator: "\t")
        }
        print()
    }
}

func print9x9Table3() {
    let table = Table9x9(elements: .init(repeating: 0))
    let updatedTable = make9x9Table3(table: table)
    for row in 0..<9 {
        for col in 0..<9 {
            let value = updatedTable.elements[row * 9 + col]
            print(value, terminator: "\t")
        }
        print()
    }
}

func print9x9Table4() {
    let table = make9x9Table4()
    // let _ = table // compile error
    let table2 = consume table
    for row in 0..<9 {
        for col in 0..<9 {
            let value = table2[row * 9 + col]
            print(value, terminator: "\t")
        }
        print()
    }
}

func print9x9Table5() {
    let table = make9x9Table5()
    // let _ = table // compile error
    let table2 = consume table
    for row in 0..<9 {
        for col in 0..<9 {
            let value = table2[row * 9 + col]
            print(value, terminator: "\t")
        }
        print()
    }
}

func print9x9Table6() {
    let table = make9x9Table6()
    for row in 0..<9 {
        for col in 0..<9 {
            let value = table.value[row * 9 + col]
            print(value, terminator: "\t")
        }
        print()
    }
}
