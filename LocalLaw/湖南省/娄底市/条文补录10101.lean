import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第二十条（节选）　仙女寨区域内禁止在允许建造坟墓的范围外建造坟墓，禁止在允许建造坟墓的范围内超标准建造坟墓、建造永固性墓冢或者活人墓。
并列禁止记录核对
-/
def check_4f09f67f024d_20 : Rule :=
  ⟨"仙女寨区域内", ["禁止在允许建造坟墓的范围外建造坟墓", "禁止在允许建造坟墓的范围内超标准建造坟墓、建造永固性墓冢或者活人墓"]⟩
theorem rule_4f09f67f024d_20 (e : Evidence) :
    (review check_4f09f67f024d_20 e = .noneOccurred ↔
      check_4f09f67f024d_20.prohibitions ≠ [] ∧ e.scope check_4f09f67f024d_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4f09f67f024d_20.prohibitions, e.occurred s = .no) ∧
    (review check_4f09f67f024d_20 e = .prohibitedSeen ↔
      check_4f09f67f024d_20.prohibitions ≠ [] ∧ e.scope check_4f09f67f024d_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4f09f67f024d_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_4f09f67f024d_20 e
example : tests check_4f09f67f024d_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第十三条（节选）　在森林公园生态保育区内，除建设必要的生态资源保护设施外，禁止从事其他建设活动。
单项禁止记录核对
-/
def check_61a10b6a14ea_13 : Rule :=
  ⟨"在森林公园生态保育区内，除建设必要的生态资源保护设施外，", ["禁止从事其他建设活动"]⟩
theorem rule_61a10b6a14ea_13 (e : Evidence) :
    (review check_61a10b6a14ea_13 e = .noneOccurred ↔
      check_61a10b6a14ea_13.prohibitions ≠ [] ∧ e.scope check_61a10b6a14ea_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_61a10b6a14ea_13.prohibitions, e.occurred s = .no) ∧
    (review check_61a10b6a14ea_13 e = .prohibitedSeen ↔
      check_61a10b6a14ea_13.prohibitions ≠ [] ∧ e.scope check_61a10b6a14ea_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_61a10b6a14ea_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_61a10b6a14ea_13 e
example : tests check_61a10b6a14ea_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
