import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第二条（节选）　本市行政区域内的优化营商环境工作,适用本条例。
地域与主事项核对
-/
def check_17ce3eecf48b_2 : Rule := ⟨"本市行政区域内", "的优化营商环境工作,", none⟩
theorem rule_17ce3eecf48b_2 (e : Evidence) :
    matched (review check_17ce3eecf48b_2 e) ↔ (e check_17ce3eecf48b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_17ce3eecf48b_2).excluded = .no ∧
      ((e check_17ce3eecf48b_2).primary "的优化营商环境工作," = .yes ∨ extensionFact check_17ce3eecf48b_2 (e check_17ce3eecf48b_2) = .yes) :=
  review_iff check_17ce3eecf48b_2 e
example : tests check_17ce3eecf48b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第二条（节选）　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_3c1549533e0f_2 : Rule := ⟨"本市行政区域内", "大气污染防治", (some "及其监督管理活动")⟩
theorem rule_3c1549533e0f_2 (e : Evidence) :
    matched (review check_3c1549533e0f_2 e) ↔ (e check_3c1549533e0f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3c1549533e0f_2).excluded = .no ∧
      ((e check_3c1549533e0f_2).primary "大气污染防治" = .yes ∨ extensionFact check_3c1549533e0f_2 (e check_3c1549533e0f_2) = .yes) :=
  review_iff check_3c1549533e0f_2 e
example : tests check_3c1549533e0f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二条（节选）　本市行政区域内文明行为促进及其相关工作适用本条例。
地域与主事项核对
-/
def check_8f3d0a0a6e65_2 : Rule := ⟨"本市行政区域内", "文明行为促进及其相关工作", none⟩
theorem rule_8f3d0a0a6e65_2 (e : Evidence) :
    matched (review check_8f3d0a0a6e65_2 e) ↔ (e check_8f3d0a0a6e65_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8f3d0a0a6e65_2).excluded = .no ∧
      ((e check_8f3d0a0a6e65_2).primary "文明行为促进及其相关工作" = .yes ∨ extensionFact check_8f3d0a0a6e65_2 (e check_8f3d0a0a6e65_2) = .yes) :=
  review_iff check_8f3d0a0a6e65_2 e
example : tests check_8f3d0a0a6e65_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
