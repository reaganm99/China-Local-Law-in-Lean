import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二条（节选）　本市行政区域内促进旅游业发展的相关活动,适用本条例。
地域与主事项核对
-/
def check_823df23ae0bf_2 : Rule := ⟨"本市行政区域内", "促进旅游业发展的相关活动,", none⟩
theorem rule_823df23ae0bf_2 (e : Evidence) :
    matched (review check_823df23ae0bf_2 e) ↔ (e check_823df23ae0bf_2).withinArea "本市行政区域内" = .yes ∧
      (e check_823df23ae0bf_2).excluded = .no ∧
      ((e check_823df23ae0bf_2).primary "促进旅游业发展的相关活动," = .yes ∨ extensionFact check_823df23ae0bf_2 (e check_823df23ae0bf_2) = .yes) :=
  review_iff check_823df23ae0bf_2 e
example : tests check_823df23ae0bf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第二条（节选）　本市行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。
地域与主事项核对
-/
def check_95551916b0be_2 : Rule := ⟨"本市行政区域内", "的火灾预防、扑救和相关应急救援工作", none⟩
theorem rule_95551916b0be_2 (e : Evidence) :
    matched (review check_95551916b0be_2 e) ↔ (e check_95551916b0be_2).withinArea "本市行政区域内" = .yes ∧
      (e check_95551916b0be_2).excluded = .no ∧
      ((e check_95551916b0be_2).primary "的火灾预防、扑救和相关应急救援工作" = .yes ∨ extensionFact check_95551916b0be_2 (e check_95551916b0be_2) = .yes) :=
  review_iff check_95551916b0be_2 e
example : tests check_95551916b0be_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
