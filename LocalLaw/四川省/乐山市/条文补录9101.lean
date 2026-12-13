import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第十一条（节选）　东风堰遗产保护管理机构应当按照划定的核心区域、管理范围和保护范围标明界区，设立统一规范的界桩、公告牌、警示标志、遗产徽志等标识标牌。
义务履行逐份记录核对
-/
def check_62cc8d957b21_11 : Rule :=
  ⟨"东风堰遗产保护管理机构", .duty, "按照划定的核心区域、管理范围和保护范围标明界区，设立统一规范的界桩、公告牌、警示标志、遗产徽志等标识标牌"⟩
theorem rule_62cc8d957b21_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_62cc8d957b21_11 s allSeen xs = positive check_62cc8d957b21_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_62cc8d957b21_11 x) ∧
    (review check_62cc8d957b21_11 s allSeen xs = negative check_62cc8d957b21_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_62cc8d957b21_11 xs = .no) :=
  ⟨positive_iff check_62cc8d957b21_11 s allSeen xs, negative_iff check_62cc8d957b21_11 s allSeen xs⟩
example : tests check_62cc8d957b21_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第三十一条（节选）　市人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_d878293bde03_31 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_d878293bde03_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_d878293bde03_31 s allSeen xs = positive check_d878293bde03_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d878293bde03_31 x) ∧
    (review check_d878293bde03_31 s allSeen xs = negative check_d878293bde03_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d878293bde03_31 xs = .no) :=
  ⟨positive_iff check_d878293bde03_31 s allSeen xs, negative_iff check_d878293bde03_31 s allSeen xs⟩
example : tests check_d878293bde03_31 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
