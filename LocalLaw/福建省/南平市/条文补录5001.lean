import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第二条（节选）　本办法适用于本市行政区域内户外广告设施和招牌的设置及相关管理活动。
地域和管理活动扩展核对
-/
def check_2d0f699c5cce_2 : Rule := ⟨"本市行政区域内", "户外广告设施和招牌的设置", (some "及相关管理活动")⟩
theorem rule_2d0f699c5cce_2 (e : Evidence) :
    matched (review check_2d0f699c5cce_2 e) ↔ (e check_2d0f699c5cce_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2d0f699c5cce_2).excluded = .no ∧
      ((e check_2d0f699c5cce_2).primary "户外广告设施和招牌的设置" = .yes ∨ extensionFact check_2d0f699c5cce_2 (e check_2d0f699c5cce_2) = .yes) :=
  review_iff check_2d0f699c5cce_2 e
example : tests check_2d0f699c5cce_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二条（节选）　本市行政区域内朱子文化遗存的认定、保护、管理和利用，适用本条例。
地域与主事项核对
-/
def check_e2baa7a7ae66_2 : Rule := ⟨"本市行政区域内", "朱子文化遗存的认定、保护、管理和利用", none⟩
theorem rule_e2baa7a7ae66_2 (e : Evidence) :
    matched (review check_e2baa7a7ae66_2 e) ↔ (e check_e2baa7a7ae66_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e2baa7a7ae66_2).excluded = .no ∧
      ((e check_e2baa7a7ae66_2).primary "朱子文化遗存的认定、保护、管理和利用" = .yes ∨ extensionFact check_e2baa7a7ae66_2 (e check_e2baa7a7ae66_2) = .yes) :=
  review_iff check_e2baa7a7ae66_2 e
example : tests check_e2baa7a7ae66_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
