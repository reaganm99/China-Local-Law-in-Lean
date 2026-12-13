import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第二条（节选）　省人民代表大会财政经济委员会（以下简称省人大财经委员会）负责对省级预算初步方案、草案、省级预算变更方案草案、省级决算草案进行初步审查，协助省人大常委会监督预算的执行，办理预算审批监督方面的其他具体工作。
职责分配中的具体承办事项
-/
def check_effea198ecce_2 : Rule :=
  ⟨"省人民代表大会财政经济委员会（以下简称省人大财经委员会）", "负责对省级预算初步方案、草案、省级预算变更方案草案、省级决算草案进行初步审查", .responsible⟩
def applies_effea198ecce_2 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_effea198ecce_2 e == .carriedOut
theorem rule_effea198ecce_2 (s : String → Bool) (e : Evidence) :
    applies_effea198ecce_2 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省人民代表大会财政经济委员会（以下简称省人大财经委员会）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责对省级预算初步方案、草案、省级预算变更方案草案、省级决算草案进行初步审查" = .yes ∧ e.conditions = .yes ∧ e.action "省人民代表大会财政经济委员会（以下简称省人大财经委员会）" "负责对省级预算初步方案、草案、省级预算变更方案草案、省级决算草案进行初步审查" = .yes := by
  unfold applies_effea198ecce_2
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_effea198ecce_2 e
example : tests check_effea198ecce_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_effea198ecce_2 (fun _ => false) e = false := rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第四条（节选）　县级以上人民政府各业务主管部门、事业单位和大中型企业的统计机构，小型企业的统计人员，负责综合协调本部门、本单位各职能机构的统计工作，组织指导下属机构的统计工作，在业务上接受同级人民政府统计机构的指导。
监督、指导与职权范围
-/
def check_4a8782d81a4a_4 : Rule :=
  ⟨"组织", "指导下属机构的统计工作", .responsible⟩
def applies_4a8782d81a4a_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "县级以上人民政府各业务主管部门、事业单位和大中型企业的统计机构，小型企业的统计人员，负责综合协调本部门、本单位各职能机构的统计工作" && review check_4a8782d81a4a_4 e == .carriedOut
theorem rule_4a8782d81a4a_4 (s : String → Bool) (e : Evidence) :
    applies_4a8782d81a4a_4 s e = true ↔ s "县级以上人民政府各业务主管部门、事业单位和大中型企业的统计机构，小型企业的统计人员，负责综合协调本部门、本单位各职能机构的统计工作" = true ∧
    e.sameCase = true ∧ e.identity "组织" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "指导下属机构的统计工作" = .yes ∧ e.conditions = .yes ∧ e.action "组织" "指导下属机构的统计工作" = .yes := by
  unfold applies_4a8782d81a4a_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4a8782d81a4a_4 e
example : tests check_4a8782d81a4a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4a8782d81a4a_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
