import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二条（节选）　本条例适用于本市行政区域内日照绿茶的生产、保护、管理、服务以及相关活动。
地域与主事项核对
-/
def check_c8919a5c769c_2 : Rule := ⟨"本市行政区域内", "日照绿茶的生产、保护、管理、服务以及相关活动", none⟩
theorem rule_c8919a5c769c_2 (e : Evidence) :
    matched (review check_c8919a5c769c_2 e) ↔ (e check_c8919a5c769c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c8919a5c769c_2).excluded = .no ∧
      ((e check_c8919a5c769c_2).primary "日照绿茶的生产、保护、管理、服务以及相关活动" = .yes ∨ extensionFact check_c8919a5c769c_2 (e check_c8919a5c769c_2) = .yes) :=
  review_iff check_c8919a5c769c_2 e
example : tests check_c8919a5c769c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二条（节选）　本条例适用于本市行政区域内饮用水水源地的保护及有关管理活动。
地域和管理活动扩展核对
-/
def check_bf14dc861168_2 : Rule := ⟨"本市行政区域内", "饮用水水源地的保护", (some "及有关管理活动")⟩
theorem rule_bf14dc861168_2 (e : Evidence) :
    matched (review check_bf14dc861168_2 e) ↔ (e check_bf14dc861168_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bf14dc861168_2).excluded = .no ∧
      ((e check_bf14dc861168_2).primary "饮用水水源地的保护" = .yes ∨ extensionFact check_bf14dc861168_2 (e check_bf14dc861168_2) = .yes) :=
  review_iff check_bf14dc861168_2 e
example : tests check_bf14dc861168_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
