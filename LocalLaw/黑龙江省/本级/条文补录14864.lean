import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二条（节选）　本办法适用于本省行政区域内与公益事业捐赠活动有关的捐赠、受赠及管理行为。
地域与主事项核对
-/
def check_7cfc5bd2fa3b_2 : Rule := ⟨"本省行政区域内", "与公益事业捐赠活动有关的捐赠、受赠及管理行为", none⟩
theorem rule_7cfc5bd2fa3b_2 (e : Evidence) :
    matched (review check_7cfc5bd2fa3b_2 e) ↔ (e check_7cfc5bd2fa3b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7cfc5bd2fa3b_2).excluded = .no ∧
      ((e check_7cfc5bd2fa3b_2).primary "与公益事业捐赠活动有关的捐赠、受赠及管理行为" = .yes ∨ extensionFact check_7cfc5bd2fa3b_2 (e check_7cfc5bd2fa3b_2) = .yes) :=
  review_iff check_7cfc5bd2fa3b_2 e
example : tests check_7cfc5bd2fa3b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
