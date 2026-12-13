import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第二十三条（节选）　县级以上人民政府应当编制并组织实施水产养殖水域滩涂规划，合理划定禁养区、限养区、养殖区，科学确定养殖规模和养殖密度；
义务履行逐份记录核对
-/
def check_9fd83f97aa05_23 : Rule :=
  ⟨"县级以上人民政府", .duty, "编制并组织实施水产养殖水域滩涂规划，合理划定禁养区、限养区、养殖区，科学确定养殖规模和养殖密度"⟩
theorem rule_9fd83f97aa05_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_9fd83f97aa05_23 s allSeen xs = positive check_9fd83f97aa05_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9fd83f97aa05_23 x) ∧
    (review check_9fd83f97aa05_23 s allSeen xs = negative check_9fd83f97aa05_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9fd83f97aa05_23 xs = .no) :=
  ⟨positive_iff check_9fd83f97aa05_23 s allSeen xs, negative_iff check_9fd83f97aa05_23 s allSeen xs⟩
example : tests check_9fd83f97aa05_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
