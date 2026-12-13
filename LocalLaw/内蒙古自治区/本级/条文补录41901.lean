import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第二十八条（节选）　取得执业医师资格的中医从业人员，在执业范围内可以运用相关的现代医学诊疗技术
地方条文中可独立核对的职责、事项和对象
-/
-- 限执业范围内可运用的相关技术类别，不涉及临床判断。第一项取「取得执业医师资格的中医从业人员」这类主体或条件，第二项取「现代医学诊疗技术」这类对应事项。
def listedPair_ee63266b09b3_28 (scope item : String) : Bool :=
  (["取得执业医师资格的中医从业人员"] : List String).contains scope && (["现代医学诊疗技术"] : List String).contains item
theorem rule_ee63266b09b3_28 (s i : String) :
    listedPair_ee63266b09b3_28 s i = true ↔ s ∈ (["取得执业医师资格的中医从业人员"] : List String) ∧ i ∈ (["现代医学诊疗技术"] : List String) := by
  simp only [listedPair_ee63266b09b3_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ee63266b09b3_28 "取得执业医师资格的中医从业人员" "现代医学诊疗技术" = true := by decide
example : listedPair_ee63266b09b3_28 "取得执业医师资格的中医从业人员" "现代医学诊疗技术" = true := by decide
example : listedPair_ee63266b09b3_28 "取得执业医师资格的中医从业人员" "未列事项" = false := by decide
example : listedPair_ee63266b09b3_28 "未列对象" "现代医学诊疗技术" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第二十二条（节选）　医疗机构内部科室不得私设药房，
地方条文中可独立核对的职责、事项和对象
-/
-- 科室设置禁令。第一项取「医疗机构内部科室」这类主体或条件，第二项取「私设药房」这类对应事项。
def listedPair_a3bd5ca8520a_22 (scope item : String) : Bool :=
  (["医疗机构内部科室"] : List String).contains scope && (["私设药房"] : List String).contains item
theorem rule_a3bd5ca8520a_22 (s i : String) :
    listedPair_a3bd5ca8520a_22 s i = true ↔ s ∈ (["医疗机构内部科室"] : List String) ∧ i ∈ (["私设药房"] : List String) := by
  simp only [listedPair_a3bd5ca8520a_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a3bd5ca8520a_22 "医疗机构内部科室" "私设药房" = true := by decide
example : listedPair_a3bd5ca8520a_22 "医疗机构内部科室" "私设药房" = true := by decide
example : listedPair_a3bd5ca8520a_22 "医疗机构内部科室" "未列事项" = false := by decide
example : listedPair_a3bd5ca8520a_22 "未列对象" "私设药房" = false := by decide

end LocalLaw.Supplement
