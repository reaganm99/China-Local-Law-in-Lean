import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动。
地域与主事项核对
-/
def check_95c5dd905a4d_2 : Rule := ⟨"本市行政区域内", "城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动", none⟩
theorem rule_95c5dd905a4d_2 (e : Evidence) :
    matched (review check_95c5dd905a4d_2 e) ↔ (e check_95c5dd905a4d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_95c5dd905a4d_2).excluded = .no ∧
      ((e check_95c5dd905a4d_2).primary "城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_95c5dd905a4d_2 (e check_95c5dd905a4d_2) = .yes) :=
  review_iff check_95c5dd905a4d_2 e
example : tests check_95c5dd905a4d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二条（节选）　本市行政区域内民间传世铜鼓的保护、利用、管理、传承等活动适用本条例。
地域与主事项核对
-/
def check_f16056c8603f_2 : Rule := ⟨"本市行政区域内", "民间传世铜鼓的保护、利用、管理、传承等活动", none⟩
theorem rule_f16056c8603f_2 (e : Evidence) :
    matched (review check_f16056c8603f_2 e) ↔ (e check_f16056c8603f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f16056c8603f_2).excluded = .no ∧
      ((e check_f16056c8603f_2).primary "民间传世铜鼓的保护、利用、管理、传承等活动" = .yes ∨ extensionFact check_f16056c8603f_2 (e check_f16056c8603f_2) = .yes) :=
  review_iff check_f16056c8603f_2 e
example : tests check_f16056c8603f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第二条（节选）　本市行政区域内非物质文化遗产的保护、保存、传承、利用等活动适用本条例。
地域与主事项核对
-/
def check_7554250bfca3_2 : Rule := ⟨"本市行政区域内", "非物质文化遗产的保护、保存、传承、利用等活动", none⟩
theorem rule_7554250bfca3_2 (e : Evidence) :
    matched (review check_7554250bfca3_2 e) ↔ (e check_7554250bfca3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7554250bfca3_2).excluded = .no ∧
      ((e check_7554250bfca3_2).primary "非物质文化遗产的保护、保存、传承、利用等活动" = .yes ∨ extensionFact check_7554250bfca3_2 (e check_7554250bfca3_2) = .yes) :=
  review_iff check_7554250bfca3_2 e
example : tests check_7554250bfca3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
