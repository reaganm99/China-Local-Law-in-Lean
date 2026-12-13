import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第二十五条（节选）　湄江风景名胜区管理机构、文化和旅游主管部门应当对塞海煨鱼、万寿贡米、桃溪贡茶等地方物产的传统制作技艺，挖锣鼓土、板凳龙、傩文化、湄江山歌、尝新节等地方特色文化进行挖掘、整理、保护、保存。
义务履行逐份记录核对
-/
def check_b65071f4cc50_25 : Rule :=
  ⟨"湄江风景名胜区管理机构、文化和旅游主管部门", .duty, "对塞海煨鱼、万寿贡米、桃溪贡茶等地方物产的传统制作技艺，挖锣鼓土、板凳龙、傩文化、湄江山歌、尝新节等地方特色文化进行挖掘、整理、保护、保存"⟩
theorem rule_b65071f4cc50_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_b65071f4cc50_25 s allSeen xs = positive check_b65071f4cc50_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b65071f4cc50_25 x) ∧
    (review check_b65071f4cc50_25 s allSeen xs = negative check_b65071f4cc50_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b65071f4cc50_25 xs = .no) :=
  ⟨positive_iff check_b65071f4cc50_25 s allSeen xs, negative_iff check_b65071f4cc50_25 s allSeen xs⟩
example : tests check_b65071f4cc50_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
