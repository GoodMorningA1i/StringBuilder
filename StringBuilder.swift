func split(_ s: String, _ c: Character) -> [String] {
    var stringBuilder: [Character] = []
    var index = 0
    for element in s {
        stringBuilder.append(element)
    }
    
    var results: [String] = []
    
    func joinArrSeq(_ lastWordStartIndex: Int, _ endOfWordIndex: Int) -> String {
        var resultStr = ""
        for i in lastWordStartIndex..<endOfWordIndex {
            resultStr += String(stringBuilder[i]) //Concatenations is making copies, extra space. Is there a better way to do this?
        }
        return resultStr
    }
    
    var lastWordStartIndex = 0
    for i in 0..<stringBuilder.count {
        if stringBuilder[i] == c {
            results.append(joinArrSeq(lastWordStartIndex, i))
            lastWordStartIndex = i + 1
        }
        if i == stringBuilder.count - 1 {
            results.append(joinArrSeq(lastWordStartIndex, stringBuilder.count))
        }
    }
    return results
}

print(split("Hello, my name is Ali", " "))





func join(_ arr: [String], _ s: String) -> String {
    var result: String = ""
    for element in arr {
        result += element + s //Concatenations is making copies, extra space. Is there a better way to do this?
    }
    
    return result
}

print(join(["join by spaces"], " "))

