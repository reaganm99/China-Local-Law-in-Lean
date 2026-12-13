import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第五条（节选）　市、县（市、区）人民政府教育督导机构，代表本级人民政府行使教育督导职权，业务上接受上级教育督导机构的指导。
职责分配中的具体承办事项
-/
def check_193bb6ef1ee3_5 : Rule :=
  ⟨"代表本级人民政府", "行使教育督导职权", .responsible⟩
def applies_193bb6ef1ee3_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市、县（市、区）人民政府教育督导机构" && review check_193bb6ef1ee3_5 e == .carriedOut
theorem rule_193bb6ef1ee3_5 (s : String → Bool) (e : Evidence) :
    applies_193bb6ef1ee3_5 s e = true ↔ s "市、县（市、区）人民政府教育督导机构" = true ∧
    e.sameCase = true ∧ e.identity "代表本级人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "行使教育督导职权" = .yes ∧ e.conditions = .yes ∧ e.action "代表本级人民政府" "行使教育督导职权" = .yes := by
  unfold applies_193bb6ef1ee3_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_193bb6ef1ee3_5 e
example : tests check_193bb6ef1ee3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_193bb6ef1ee3_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
