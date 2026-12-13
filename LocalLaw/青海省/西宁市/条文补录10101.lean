import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第三十一条（节选）　现有的公墓一律不得扩建。
单项禁止记录核对
-/
def check_313ea1f1c963_31 : Rule :=
  ⟨"现有的公墓一律", ["不得扩建"]⟩
theorem rule_313ea1f1c963_31 (e : Evidence) :
    (review check_313ea1f1c963_31 e = .noneOccurred ↔
      check_313ea1f1c963_31.prohibitions ≠ [] ∧ e.scope check_313ea1f1c963_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_313ea1f1c963_31.prohibitions, e.occurred s = .no) ∧
    (review check_313ea1f1c963_31 e = .prohibitedSeen ↔
      check_313ea1f1c963_31.prohibitions ≠ [] ∧ e.scope check_313ea1f1c963_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_313ea1f1c963_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_313ea1f1c963_31 e
example : tests check_313ea1f1c963_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第八条（节选）　本市行政区域内的室内工作场所、室内公共场所、公共交通工具内禁止吸烟。
单项禁止记录核对
-/
def check_6468c4915423_8 : Rule :=
  ⟨"本市行政区域内的室内工作场所、室内公共场所、公共交通工具内", ["禁止吸烟"]⟩
theorem rule_6468c4915423_8 (e : Evidence) :
    (review check_6468c4915423_8 e = .noneOccurred ↔
      check_6468c4915423_8.prohibitions ≠ [] ∧ e.scope check_6468c4915423_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6468c4915423_8.prohibitions, e.occurred s = .no) ∧
    (review check_6468c4915423_8 e = .prohibitedSeen ↔
      check_6468c4915423_8.prohibitions ≠ [] ∧ e.scope check_6468c4915423_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6468c4915423_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_6468c4915423_8 e
example : tests check_6468c4915423_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第十条（节选）　物业管理区域地上以及地下建筑物、设施设备和相关场地不得分割管理。
单项禁止记录核对
-/
def check_0e50ab69a8e7_10 : Rule :=
  ⟨"物业管理区域地上以及地下建筑物、设施设备和相关场地", ["不得分割管理"]⟩
theorem rule_0e50ab69a8e7_10 (e : Evidence) :
    (review check_0e50ab69a8e7_10 e = .noneOccurred ↔
      check_0e50ab69a8e7_10.prohibitions ≠ [] ∧ e.scope check_0e50ab69a8e7_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0e50ab69a8e7_10.prohibitions, e.occurred s = .no) ∧
    (review check_0e50ab69a8e7_10 e = .prohibitedSeen ↔
      check_0e50ab69a8e7_10.prohibitions ≠ [] ∧ e.scope check_0e50ab69a8e7_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0e50ab69a8e7_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_0e50ab69a8e7_10 e
example : tests check_0e50ab69a8e7_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
