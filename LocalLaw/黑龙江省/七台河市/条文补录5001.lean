import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第二条（节选）　本市行政区域内的祭祀以及生产、销售祭祀用品等活动适用本条例。
地域与主事项核对
-/
def check_5e45bb5eadd5_2 : Rule := ⟨"本市行政区域内", "的祭祀以及生产、销售祭祀用品等活动", none⟩
theorem rule_5e45bb5eadd5_2 (e : Evidence) :
    matched (review check_5e45bb5eadd5_2 e) ↔ (e check_5e45bb5eadd5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5e45bb5eadd5_2).excluded = .no ∧
      ((e check_5e45bb5eadd5_2).primary "的祭祀以及生产、销售祭祀用品等活动" = .yes ∨ extensionFact check_5e45bb5eadd5_2 (e check_5e45bb5eadd5_2) = .yes) :=
  review_iff check_5e45bb5eadd5_2 e
example : tests check_5e45bb5eadd5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第二条（节选）　本市行政区域内煤矸石污染环境防治和综合利用适用本条例。
地域与主事项核对
-/
def check_2a112754cd8e_2 : Rule := ⟨"本市行政区域内", "煤矸石污染环境防治和综合利用", none⟩
theorem rule_2a112754cd8e_2 (e : Evidence) :
    matched (review check_2a112754cd8e_2 e) ↔ (e check_2a112754cd8e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2a112754cd8e_2).excluded = .no ∧
      ((e check_2a112754cd8e_2).primary "煤矸石污染环境防治和综合利用" = .yes ∨ extensionFact check_2a112754cd8e_2 (e check_2a112754cd8e_2) = .yes) :=
  review_iff check_2a112754cd8e_2 e
example : tests check_2a112754cd8e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
