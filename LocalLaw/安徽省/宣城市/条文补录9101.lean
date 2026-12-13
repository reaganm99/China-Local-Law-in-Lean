import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三十四条（节选）　公共客运经营者应当在高峰时段和人流量大的地段及时合理调度车辆；
义务履行逐份记录核对
-/
def check_48202f8019e7_34 : Rule :=
  ⟨"公共客运经营者", .duty, "在高峰时段和人流量大的地段及时合理调度车辆"⟩
theorem rule_48202f8019e7_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_48202f8019e7_34 s allSeen xs = positive check_48202f8019e7_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_48202f8019e7_34 x) ∧
    (review check_48202f8019e7_34 s allSeen xs = negative check_48202f8019e7_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_48202f8019e7_34 xs = .no) :=
  ⟨positive_iff check_48202f8019e7_34 s allSeen xs, negative_iff check_48202f8019e7_34 s allSeen xs⟩
example : tests check_48202f8019e7_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第六十七条（节选）　市人民政府可以根据本条例制定城市管理的具体实施办法。
可选行为逐份记录核对
-/
def check_48202f8019e7_67 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定城市管理的具体实施办法"⟩
theorem rule_48202f8019e7_67 (s allSeen : Fact) (xs : List Entry) :
    (review check_48202f8019e7_67 s allSeen xs = positive check_48202f8019e7_67.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_48202f8019e7_67 x) ∧
    (review check_48202f8019e7_67 s allSeen xs = negative check_48202f8019e7_67.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_48202f8019e7_67 xs = .no) :=
  ⟨positive_iff check_48202f8019e7_67 s allSeen xs, negative_iff check_48202f8019e7_67 s allSeen xs⟩
example : tests check_48202f8019e7_67 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
