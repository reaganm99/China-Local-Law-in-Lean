import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第二条（节选）　本条例适用于本市行政区域内安肇新河流域地表水体的污染防治。
地域与主事项核对
-/
def check_3807ba8aef1f_2 : Rule := ⟨"本市行政区域内", "安肇新河流域地表水体的污染防治", none⟩
theorem rule_3807ba8aef1f_2 (e : Evidence) :
    matched (review check_3807ba8aef1f_2 e) ↔ (e check_3807ba8aef1f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3807ba8aef1f_2).excluded = .no ∧
      ((e check_3807ba8aef1f_2).primary "安肇新河流域地表水体的污染防治" = .yes ∨ extensionFact check_3807ba8aef1f_2 (e check_3807ba8aef1f_2) = .yes) :=
  review_iff check_3807ba8aef1f_2 e
example : tests check_3807ba8aef1f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第二条（节选）　本条例适用于本市行政区域内规模以下畜禽养殖污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_7b4c070c6a9b_2 : Rule := ⟨"本市行政区域内", "规模以下畜禽养殖污染防治", (some "及其监督管理活动")⟩
theorem rule_7b4c070c6a9b_2 (e : Evidence) :
    matched (review check_7b4c070c6a9b_2 e) ↔ (e check_7b4c070c6a9b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7b4c070c6a9b_2).excluded = .no ∧
      ((e check_7b4c070c6a9b_2).primary "规模以下畜禽养殖污染防治" = .yes ∨ extensionFact check_7b4c070c6a9b_2 (e check_7b4c070c6a9b_2) = .yes) :=
  review_iff check_7b4c070c6a9b_2 e
example : tests check_7b4c070c6a9b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
