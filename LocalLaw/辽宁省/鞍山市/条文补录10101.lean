import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第十条（节选）　任何单位和个人都不得在政府规定的临街建筑物及市政公用设施上钉挂、拴挂有碍市容观瞻的物品，不得在道路及其两侧种植农作物、堆放各种物料和设置各类加工场点。
并列禁止记录核对
-/
def check_04c0d6be4552_10 : Rule :=
  ⟨"任何单位和个人都", ["不得在政府规定的临街建筑物及市政公用设施上钉挂、拴挂有碍市容观瞻的物品", "不得在道路及其两侧种植农作物、堆放各种物料和设置各类加工场点"]⟩
theorem rule_04c0d6be4552_10 (e : Evidence) :
    (review check_04c0d6be4552_10 e = .noneOccurred ↔
      check_04c0d6be4552_10.prohibitions ≠ [] ∧ e.scope check_04c0d6be4552_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_04c0d6be4552_10.prohibitions, e.occurred s = .no) ∧
    (review check_04c0d6be4552_10 e = .prohibitedSeen ↔
      check_04c0d6be4552_10.prohibitions ≠ [] ∧ e.scope check_04c0d6be4552_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_04c0d6be4552_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_04c0d6be4552_10 e
example : tests check_04c0d6be4552_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第二十一条（节选）　风景区要建立、健全防火组织，完善防火设施，划定禁止吸烟区。
单项禁止记录核对
-/
def check_f9b6e26766b2_21 : Rule :=
  ⟨"风景区要建立、健全防火组织，完善防火设施，划定", ["禁止吸烟区"]⟩
theorem rule_f9b6e26766b2_21 (e : Evidence) :
    (review check_f9b6e26766b2_21 e = .noneOccurred ↔
      check_f9b6e26766b2_21.prohibitions ≠ [] ∧ e.scope check_f9b6e26766b2_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f9b6e26766b2_21.prohibitions, e.occurred s = .no) ∧
    (review check_f9b6e26766b2_21 e = .prohibitedSeen ↔
      check_f9b6e26766b2_21.prohibitions ≠ [] ∧ e.scope check_f9b6e26766b2_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f9b6e26766b2_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_f9b6e26766b2_21 e
example : tests check_f9b6e26766b2_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
