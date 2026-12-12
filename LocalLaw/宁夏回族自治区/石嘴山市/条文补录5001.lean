import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二条（节选）　本市行政区域内工业遗产的调查、认定、保护、利用及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_5d52a1278cf9_2 : Rule := ⟨"本市行政区域内", "工业遗产的调查、认定、保护、利用", (some "及其监督管理活动")⟩
theorem rule_5d52a1278cf9_2 (e : Evidence) :
    matched (review check_5d52a1278cf9_2 e) ↔ (e check_5d52a1278cf9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5d52a1278cf9_2).excluded = .no ∧
      ((e check_5d52a1278cf9_2).primary "工业遗产的调查、认定、保护、利用" = .yes ∨ extensionFact check_5d52a1278cf9_2 (e check_5d52a1278cf9_2) = .yes) :=
  review_iff check_5d52a1278cf9_2 e
example : tests check_5d52a1278cf9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第二条（节选）　本市行政区域内的祭祀活动适用本条例。
地域与主事项核对
-/
def check_c60ebdb02dd1_2 : Rule := ⟨"本市行政区域内", "的祭祀活动", none⟩
theorem rule_c60ebdb02dd1_2 (e : Evidence) :
    matched (review check_c60ebdb02dd1_2 e) ↔ (e check_c60ebdb02dd1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c60ebdb02dd1_2).excluded = .no ∧
      ((e check_c60ebdb02dd1_2).primary "的祭祀活动" = .yes ∨ extensionFact check_c60ebdb02dd1_2 (e check_c60ebdb02dd1_2) = .yes) :=
  review_iff check_c60ebdb02dd1_2 e
example : tests check_c60ebdb02dd1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
