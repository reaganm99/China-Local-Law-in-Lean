import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_0abe56a7124d_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_0abe56a7124d_2 (e : Evidence) :
    matched (review check_0abe56a7124d_2 e) ↔ (e check_0abe56a7124d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0abe56a7124d_2).excluded = .no ∧
      ((e check_0abe56a7124d_2).primary "的大气污染防治" = .yes ∨ extensionFact check_0abe56a7124d_2 (e check_0abe56a7124d_2) = .yes) :=
  review_iff check_0abe56a7124d_2 e
example : tests check_0abe56a7124d_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第二条（节选）　本市行政区域内太极拳的保护、传承、传播和发展，适用本条例。
地域与主事项核对
-/
def check_39c6edf11b33_2 : Rule := ⟨"本市行政区域内", "太极拳的保护、传承、传播和发展", none⟩
theorem rule_39c6edf11b33_2 (e : Evidence) :
    matched (review check_39c6edf11b33_2 e) ↔ (e check_39c6edf11b33_2).withinArea "本市行政区域内" = .yes ∧
      (e check_39c6edf11b33_2).excluded = .no ∧
      ((e check_39c6edf11b33_2).primary "太极拳的保护、传承、传播和发展" = .yes ∨ extensionFact check_39c6edf11b33_2 (e check_39c6edf11b33_2) = .yes) :=
  review_iff check_39c6edf11b33_2 e
example : tests check_39c6edf11b33_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
