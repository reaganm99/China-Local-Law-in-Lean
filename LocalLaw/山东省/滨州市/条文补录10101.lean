import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第四条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_0c9ba6bfcf7f_4 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_0c9ba6bfcf7f_4 (e : Evidence) :
    (review check_0c9ba6bfcf7f_4 e = .noneOccurred ↔
      check_0c9ba6bfcf7f_4.prohibitions ≠ [] ∧ e.scope check_0c9ba6bfcf7f_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c9ba6bfcf7f_4.prohibitions, e.occurred s = .no) ∧
    (review check_0c9ba6bfcf7f_4 e = .prohibitedSeen ↔
      check_0c9ba6bfcf7f_4.prohibitions ≠ [] ∧ e.scope check_0c9ba6bfcf7f_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c9ba6bfcf7f_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_0c9ba6bfcf7f_4 e
example : tests check_0c9ba6bfcf7f_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第十条（节选）　电梯交付使用前，除必要的调试和试运行外，禁止使用。
单项禁止记录核对
-/
def check_292afea25931_10 : Rule :=
  ⟨"电梯交付使用前，除必要的调试和试运行外，", ["禁止使用"]⟩
theorem rule_292afea25931_10 (e : Evidence) :
    (review check_292afea25931_10 e = .noneOccurred ↔
      check_292afea25931_10.prohibitions ≠ [] ∧ e.scope check_292afea25931_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_292afea25931_10.prohibitions, e.occurred s = .no) ∧
    (review check_292afea25931_10 e = .prohibitedSeen ↔
      check_292afea25931_10.prohibitions ≠ [] ∧ e.scope check_292afea25931_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_292afea25931_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_292afea25931_10 e
example : tests check_292afea25931_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
