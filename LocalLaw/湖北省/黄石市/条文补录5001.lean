import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二条（节选）　本市行政区域内地表水饮用水水源地的确定、保护和监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_915e26d67ffc_2 : Rule := ⟨"本市行政区域内", "地表水饮用水水源地的确定、保护", (some "和监督管理")⟩
theorem rule_915e26d67ffc_2 (e : Evidence) :
    matched (review check_915e26d67ffc_2 e) ↔ (e check_915e26d67ffc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_915e26d67ffc_2).excluded = .no ∧
      ((e check_915e26d67ffc_2).primary "地表水饮用水水源地的确定、保护" = .yes ∨ extensionFact check_915e26d67ffc_2 (e check_915e26d67ffc_2) = .yes) :=
  review_iff check_915e26d67ffc_2 e
example : tests check_915e26d67ffc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
