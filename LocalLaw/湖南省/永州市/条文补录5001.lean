import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《永州市候鸟保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
原文节选
第二条（节选）　本市行政区域内候鸟保护及其相关工作适用本规定。
地域与主事项核对
-/
def check_916ea3522b27_2 : Rule := ⟨"本市行政区域内", "候鸟保护及其相关工作", none⟩
theorem rule_916ea3522b27_2 (e : Evidence) :
    matched (review check_916ea3522b27_2 e) ↔ (e check_916ea3522b27_2).withinArea "本市行政区域内" = .yes ∧
      (e check_916ea3522b27_2).excluded = .no ∧
      ((e check_916ea3522b27_2).primary "候鸟保护及其相关工作" = .yes ∨ extensionFact check_916ea3522b27_2 (e check_916ea3522b27_2) = .yes) :=
  review_iff check_916ea3522b27_2 e
example : tests check_916ea3522b27_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第二条（节选）　本市行政区域内饮用水水源地保护及管理适用本规定。
地域和管理活动扩展核对
-/
def check_0c2142efe1a9_2 : Rule := ⟨"本市行政区域内", "饮用水水源地保护", (some "及管理")⟩
theorem rule_0c2142efe1a9_2 (e : Evidence) :
    matched (review check_0c2142efe1a9_2 e) ↔ (e check_0c2142efe1a9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0c2142efe1a9_2).excluded = .no ∧
      ((e check_0c2142efe1a9_2).primary "饮用水水源地保护" = .yes ∨ extensionFact check_0c2142efe1a9_2 (e check_0c2142efe1a9_2) = .yes) :=
  review_iff check_0c2142efe1a9_2 e
example : tests check_0c2142efe1a9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
