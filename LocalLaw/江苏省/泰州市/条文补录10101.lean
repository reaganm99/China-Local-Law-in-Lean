import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第五十九条（节选）　住宅专项维修资金除依法购买定期存款或者国债外，不得用于其他投资，不得借贷给他人或者为他人提供担保。
并列禁止记录核对
-/
def check_c919c7221288_59 : Rule :=
  ⟨"住宅专项维修资金除依法购买定期存款或者国债外，", ["不得用于其他投资", "不得借贷给他人或者为他人提供担保"]⟩
theorem rule_c919c7221288_59 (e : Evidence) :
    (review check_c919c7221288_59 e = .noneOccurred ↔
      check_c919c7221288_59.prohibitions ≠ [] ∧ e.scope check_c919c7221288_59.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c919c7221288_59.prohibitions, e.occurred s = .no) ∧
    (review check_c919c7221288_59 e = .prohibitedSeen ↔
      check_c919c7221288_59.prohibitions ≠ [] ∧ e.scope check_c919c7221288_59.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c919c7221288_59.prohibitions, e.occurred s = .yes) :=
  outcomes check_c919c7221288_59 e
example : tests check_c919c7221288_59 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第十四条（节选）　电梯使用单位是电梯使用安全的责任主体，未明确使用单位的电梯不得投入使用。
单项禁止记录核对
-/
def check_1fbe2c8d7213_14 : Rule :=
  ⟨"电梯使用单位是电梯使用安全的责任主体，未明确使用单位的电梯", ["不得投入使用"]⟩
theorem rule_1fbe2c8d7213_14 (e : Evidence) :
    (review check_1fbe2c8d7213_14 e = .noneOccurred ↔
      check_1fbe2c8d7213_14.prohibitions ≠ [] ∧ e.scope check_1fbe2c8d7213_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1fbe2c8d7213_14.prohibitions, e.occurred s = .no) ∧
    (review check_1fbe2c8d7213_14 e = .prohibitedSeen ↔
      check_1fbe2c8d7213_14.prohibitions ≠ [] ∧ e.scope check_1fbe2c8d7213_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1fbe2c8d7213_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_1fbe2c8d7213_14 e
example : tests check_1fbe2c8d7213_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
