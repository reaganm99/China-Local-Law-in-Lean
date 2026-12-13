import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第十三条（节选）　代表对市人民代表大会及其常务委员会工作提出的建议、批评和意见，交由市人民代表大会有关专门委员会、市人大常委会办事机构或者工作机构负责办理。
职责分配中的具体承办事项
-/
def check_880eefcdc7c9_13 : Rule :=
  ⟨"市人民代表大会有关专门委员会、市人大常委会办事机构或者工作机构", "负责办理", .responsible⟩
def applies_880eefcdc7c9_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "代表对市人民代表大会及其常务委员会工作提出的建议、批评和意见，交" && review check_880eefcdc7c9_13 e == .carriedOut
theorem rule_880eefcdc7c9_13 (s : String → Bool) (e : Evidence) :
    applies_880eefcdc7c9_13 s e = true ↔ s "代表对市人民代表大会及其常务委员会工作提出的建议、批评和意见，交" = true ∧
    e.sameCase = true ∧ e.identity "市人民代表大会有关专门委员会、市人大常委会办事机构或者工作机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责办理" = .yes ∧ e.conditions = .yes ∧ e.action "市人民代表大会有关专门委员会、市人大常委会办事机构或者工作机构" "负责办理" = .yes := by
  unfold applies_880eefcdc7c9_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_880eefcdc7c9_13 e
example : tests check_880eefcdc7c9_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_880eefcdc7c9_13 (fun _ => false) e = false := rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第四十一条（节选）　尚未出售或者已出售但是未交给业主的物业，物业服务费由建设单位承担。
指定承办关系与权限
-/
def check_038f39fadb8d_41 : Rule :=
  ⟨"建设单位", "物业服务费", .responsible⟩
def applies_038f39fadb8d_41 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "尚未出售或者已出售但是未交给业主的物业" && review check_038f39fadb8d_41 e == .carriedOut
theorem rule_038f39fadb8d_41 (s : String → Bool) (e : Evidence) :
    applies_038f39fadb8d_41 s e = true ↔ s "尚未出售或者已出售但是未交给业主的物业" = true ∧
    e.sameCase = true ∧ e.identity "建设单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "物业服务费" = .yes ∧ e.conditions = .yes ∧ e.action "建设单位" "物业服务费" = .yes := by
  unfold applies_038f39fadb8d_41
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_038f39fadb8d_41 e
example : tests check_038f39fadb8d_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_038f39fadb8d_41 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
