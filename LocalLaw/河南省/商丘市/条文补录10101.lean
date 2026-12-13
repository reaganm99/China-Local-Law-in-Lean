import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十条（节选）　需要由两个以上同级部门分别实施的具有关联性的行政审批事项，除法律、法规、规章明确规定外，不得将一个行政审批事项的办理结果设置为另一个行政审批事项的前置条件。
单项禁止记录核对
-/
def check_fb1d9cc573bc_10 : Rule :=
  ⟨"需要由两个以上同级部门分别实施的具有关联性的行政审批事项，除法律、法规、规章明确规定外，", ["不得将一个行政审批事项的办理结果设置为另一个行政审批事项的前置条件"]⟩
theorem rule_fb1d9cc573bc_10 (e : Evidence) :
    (review check_fb1d9cc573bc_10 e = .noneOccurred ↔
      check_fb1d9cc573bc_10.prohibitions ≠ [] ∧ e.scope check_fb1d9cc573bc_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fb1d9cc573bc_10.prohibitions, e.occurred s = .no) ∧
    (review check_fb1d9cc573bc_10 e = .prohibitedSeen ↔
      check_fb1d9cc573bc_10.prohibitions ≠ [] ∧ e.scope check_fb1d9cc573bc_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fb1d9cc573bc_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_fb1d9cc573bc_10 e
example : tests check_fb1d9cc573bc_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
