import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二条（节选）　本市行政区域内的古村落的申报、规划、保护和利用适用本条例。
地域与主事项核对
-/
def check_726544264685_2 : Rule := ⟨"本市行政区域内", "的古村落的申报、规划、保护和利用", none⟩
theorem rule_726544264685_2 (e : Evidence) :
    matched (review check_726544264685_2 e) ↔ (e check_726544264685_2).withinArea "本市行政区域内" = .yes ∧
      (e check_726544264685_2).excluded = .no ∧
      ((e check_726544264685_2).primary "的古村落的申报、规划、保护和利用" = .yes ∨ extensionFact check_726544264685_2 (e check_726544264685_2) = .yes) :=
  review_iff check_726544264685_2 e
example : tests check_726544264685_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作适用本条例。
地域与主事项核对
-/
def check_4f8c9b50beff_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_4f8c9b50beff_2 (e : Evidence) :
    matched (review check_4f8c9b50beff_2 e) ↔ (e check_4f8c9b50beff_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4f8c9b50beff_2).excluded = .no ∧
      ((e check_4f8c9b50beff_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_4f8c9b50beff_2 (e check_4f8c9b50beff_2) = .yes) :=
  review_iff check_4f8c9b50beff_2 e
example : tests check_4f8c9b50beff_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二条（节选）　本条例适用于本市行政区域内绿化规划、建设、保护和管理。
地域和管理活动扩展核对
-/
def check_e4e2300e5ea0_2 : Rule := ⟨"本市行政区域内", "绿化规划、建设、保护", (some "和管理")⟩
theorem rule_e4e2300e5ea0_2 (e : Evidence) :
    matched (review check_e4e2300e5ea0_2 e) ↔ (e check_e4e2300e5ea0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e4e2300e5ea0_2).excluded = .no ∧
      ((e check_e4e2300e5ea0_2).primary "绿化规划、建设、保护" = .yes ∨ extensionFact check_e4e2300e5ea0_2 (e check_e4e2300e5ea0_2) = .yes) :=
  review_iff check_e4e2300e5ea0_2 e
example : tests check_e4e2300e5ea0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
