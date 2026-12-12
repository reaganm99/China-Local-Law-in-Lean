import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二条（节选）　本市行政区域内中小学校、幼儿园的规划和建设适用本条例。
地域与主事项核对
-/
def check_0515e26b9ec8_2 : Rule := ⟨"本市行政区域内", "中小学校、幼儿园的规划和建设", none⟩
theorem rule_0515e26b9ec8_2 (e : Evidence) :
    matched (review check_0515e26b9ec8_2 e) ↔ (e check_0515e26b9ec8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0515e26b9ec8_2).excluded = .no ∧
      ((e check_0515e26b9ec8_2).primary "中小学校、幼儿园的规划和建设" = .yes ∨ extensionFact check_0515e26b9ec8_2 (e check_0515e26b9ec8_2) = .yes) :=
  review_iff check_0515e26b9ec8_2 e
example : tests check_0515e26b9ec8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第二条（节选）　本市行政区域内燃煤污染防治及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_dd849316cd96_2 : Rule := ⟨"本市行政区域内", "燃煤污染防治", (some "及其监督管理活动")⟩
theorem rule_dd849316cd96_2 (e : Evidence) :
    matched (review check_dd849316cd96_2 e) ↔ (e check_dd849316cd96_2).withinArea "本市行政区域内" = .yes ∧
      (e check_dd849316cd96_2).excluded = .no ∧
      ((e check_dd849316cd96_2).primary "燃煤污染防治" = .yes ∨ extensionFact check_dd849316cd96_2 (e check_dd849316cd96_2) = .yes) :=
  review_iff check_dd849316cd96_2 e
example : tests check_dd849316cd96_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二条（节选）　本条例适用于本市行政区域内集中式饮用水水源地保护及其监督管理活动。
地域和管理活动扩展核对
-/
def check_a0f77e9bab36_2 : Rule := ⟨"本市行政区域内", "集中式饮用水水源地保护", (some "及其监督管理活动")⟩
theorem rule_a0f77e9bab36_2 (e : Evidence) :
    matched (review check_a0f77e9bab36_2 e) ↔ (e check_a0f77e9bab36_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a0f77e9bab36_2).excluded = .no ∧
      ((e check_a0f77e9bab36_2).primary "集中式饮用水水源地保护" = .yes ∨ extensionFact check_a0f77e9bab36_2 (e check_a0f77e9bab36_2) = .yes) :=
  review_iff check_a0f77e9bab36_2 e
example : tests check_a0f77e9bab36_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
