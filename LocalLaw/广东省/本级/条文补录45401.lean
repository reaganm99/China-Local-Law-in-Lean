import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第一条（节选）　根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本省实际，制定本规则。
地方立法依据及事项（链接取显示文字）
-/
-- 省级议事规则列出的制定依据，档案链接仅取显示文字。第一项取「宪法」这类主体或条件，第二项取「制定本规则」这类对应事项。
def listedPair_716516e12e56_1 (scope item : String) : Bool :=
  (["宪法", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》", "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》", "《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"] : List String).contains scope && (["制定本规则"] : List String).contains item
theorem rule_716516e12e56_1 (s i : String) :
    listedPair_716516e12e56_1 s i = true ↔ s ∈ (["宪法", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》", "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》", "《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"] : List String) ∧ i ∈ (["制定本规则"] : List String) := by
  simp only [listedPair_716516e12e56_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_716516e12e56_1 "宪法" "制定本规则" = true := by decide
example : listedPair_716516e12e56_1 "《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》" "制定本规则" = true := by decide
example : listedPair_716516e12e56_1 "宪法" "未列事项" = false := by decide
example : listedPair_716516e12e56_1 "未列对象" "制定本规则" = false := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第一条（节选）　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称地方组织法），结合本省实际，制定本实施细则。
地方立法依据及事项（链接取显示文字）
-/
-- 本省实施细则列出的制定依据，档案链接仅取显示文字。第一项取「《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》」这类主体或条件，第二项取「制定本实施细则」这类对应事项。
def listedPair_de57a38d7235_1 (scope item : String) : Bool :=
  (["《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"] : List String).contains scope && (["制定本实施细则"] : List String).contains item
theorem rule_de57a38d7235_1 (s i : String) :
    listedPair_de57a38d7235_1 s i = true ↔ s ∈ (["《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"] : List String) ∧ i ∈ (["制定本实施细则"] : List String) := by
  simp only [listedPair_de57a38d7235_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_de57a38d7235_1 "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》" "制定本实施细则" = true := by decide
example : listedPair_de57a38d7235_1 "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》" "制定本实施细则" = true := by decide
example : listedPair_de57a38d7235_1 "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》" "未列事项" = false := by decide
example : listedPair_de57a38d7235_1 "未列对象" "制定本实施细则" = false := by decide

end LocalLaw.Supplement
