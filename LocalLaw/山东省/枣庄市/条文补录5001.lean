import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二条（节选）　在本市行政区域内从事山体保护管理、修复治理、开发利用相关活动，适用本条例。
地域与主事项核对
-/
def check_0970d1bafc92_2 : Rule := ⟨"本市行政区域内", "从事山体保护管理、修复治理、开发利用相关活动", none⟩
theorem rule_0970d1bafc92_2 (e : Evidence) :
    matched (review check_0970d1bafc92_2 e) ↔ (e check_0970d1bafc92_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0970d1bafc92_2).excluded = .no ∧
      ((e check_0970d1bafc92_2).primary "从事山体保护管理、修复治理、开发利用相关活动" = .yes ∨ extensionFact check_0970d1bafc92_2 (e check_0970d1bafc92_2) = .yes) :=
  review_iff check_0970d1bafc92_2 e
example : tests check_0970d1bafc92_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第二条（节选）　本条例适用于本市行政区域内饮用水水源的保护管理。
地域与主事项核对
-/
def check_c4070f56d359_2 : Rule := ⟨"本市行政区域内", "饮用水水源的保护管理", none⟩
theorem rule_c4070f56d359_2 (e : Evidence) :
    matched (review check_c4070f56d359_2 e) ↔ (e check_c4070f56d359_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c4070f56d359_2).excluded = .no ∧
      ((e check_c4070f56d359_2).primary "饮用水水源的保护管理" = .yes ∨ extensionFact check_c4070f56d359_2 (e check_c4070f56d359_2) = .yes) :=
  review_iff check_c4070f56d359_2 e
example : tests check_c4070f56d359_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
