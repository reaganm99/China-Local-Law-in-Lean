import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第九条（节选）　村（居）民负责其住宅庭院、房屋周边、入户道路和承包管理的田地、林地、池塘等区域的清洁工作，规范处置垃圾、污水、农业生产废弃物等，积极参加乡村清洁公益活动，养成文明卫生习惯，不乱丢乱扔垃圾，保持居住环境干净、整洁、有序。
职责分配中的具体承办事项
-/
def check_9c91266d1792_9 : Rule :=
  ⟨"村（居）民", "负责其住宅庭院、房屋周边、入户道路和承包管理的田地、林地、池塘等区域的清洁工作", .responsible⟩
def applies_9c91266d1792_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_9c91266d1792_9 e == .carriedOut
theorem rule_9c91266d1792_9 (s : String → Bool) (e : Evidence) :
    applies_9c91266d1792_9 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "村（居）民" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责其住宅庭院、房屋周边、入户道路和承包管理的田地、林地、池塘等区域的清洁工作" = .yes ∧ e.conditions = .yes ∧ e.action "村（居）民" "负责其住宅庭院、房屋周边、入户道路和承包管理的田地、林地、池塘等区域的清洁工作" = .yes := by
  unfold applies_9c91266d1792_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9c91266d1792_9 e
example : tests check_9c91266d1792_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9c91266d1792_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
