import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二条（节选）　本条例适用于本市行政区域内城乡供水安全及其监督管理活动。
地域和管理活动扩展核对
-/
def check_0aad0ee87cbc_2 : Rule := ⟨"本市行政区域内", "城乡供水安全", (some "及其监督管理活动")⟩
theorem rule_0aad0ee87cbc_2 (e : Evidence) :
    matched (review check_0aad0ee87cbc_2 e) ↔ (e check_0aad0ee87cbc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0aad0ee87cbc_2).excluded = .no ∧
      ((e check_0aad0ee87cbc_2).primary "城乡供水安全" = .yes ∨ extensionFact check_0aad0ee87cbc_2 (e check_0aad0ee87cbc_2) = .yes) :=
  review_iff check_0aad0ee87cbc_2 e
example : tests check_0aad0ee87cbc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作，适用本条例。
地域与主事项核对
-/
def check_7605d4e0e6dc_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_7605d4e0e6dc_2 (e : Evidence) :
    matched (review check_7605d4e0e6dc_2 e) ↔ (e check_7605d4e0e6dc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7605d4e0e6dc_2).excluded = .no ∧
      ((e check_7605d4e0e6dc_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_7605d4e0e6dc_2 (e check_7605d4e0e6dc_2) = .yes) :=
  review_iff check_7605d4e0e6dc_2 e
example : tests check_7605d4e0e6dc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
