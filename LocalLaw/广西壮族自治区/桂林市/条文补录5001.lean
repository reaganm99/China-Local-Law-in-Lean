import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二条（节选）　本市行政区域内石刻的保护、管理、研究和合理利用，适用本条例。
地域与主事项核对
-/
def check_3054a57c1cae_2 : Rule := ⟨"本市行政区域内", "石刻的保护、管理、研究和合理利用", none⟩
theorem rule_3054a57c1cae_2 (e : Evidence) :
    matched (review check_3054a57c1cae_2 e) ↔ (e check_3054a57c1cae_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3054a57c1cae_2).excluded = .no ∧
      ((e check_3054a57c1cae_2).primary "石刻的保护、管理、研究和合理利用" = .yes ∨ extensionFact check_3054a57c1cae_2 (e check_3054a57c1cae_2) = .yes) :=
  review_iff check_3054a57c1cae_2 e
example : tests check_3054a57c1cae_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
