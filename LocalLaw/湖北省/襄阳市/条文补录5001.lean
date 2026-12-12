import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第二条（节选）　本市行政区域内的古山寨保护、管理和利用活动适用本条例。
地域与主事项核对
-/
def check_16098b8f2cf0_2 : Rule := ⟨"本市行政区域内", "的古山寨保护、管理和利用活动", none⟩
theorem rule_16098b8f2cf0_2 (e : Evidence) :
    matched (review check_16098b8f2cf0_2 e) ↔ (e check_16098b8f2cf0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_16098b8f2cf0_2).excluded = .no ∧
      ((e check_16098b8f2cf0_2).primary "的古山寨保护、管理和利用活动" = .yes ∨ extensionFact check_16098b8f2cf0_2 (e check_16098b8f2cf0_2) = .yes) :=
  review_iff check_16098b8f2cf0_2 e
example : tests check_16098b8f2cf0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第二条（节选）　本条例适用于本市行政区域内沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动。
地域与主事项核对
-/
def check_44290cc1c61a_2 : Rule := ⟨"本市行政区域内", "沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动", none⟩
theorem rule_44290cc1c61a_2 (e : Evidence) :
    matched (review check_44290cc1c61a_2 e) ↔ (e check_44290cc1c61a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_44290cc1c61a_2).excluded = .no ∧
      ((e check_44290cc1c61a_2).primary "沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动" = .yes ∨ extensionFact check_44290cc1c61a_2 (e check_44290cc1c61a_2) = .yes) :=
  review_iff check_44290cc1c61a_2 e
example : tests check_44290cc1c61a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
