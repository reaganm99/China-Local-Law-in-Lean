import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第十六条（节选）　未完成献血计划单位的职工和符合献血条件而未献血的公民，其医疗用血费用由省人民政府规定。
指定办理主体与事项
-/
def check_ca6aba71fa52_16 : Rule :=
  ⟨"省人民政府", "规定", .responsible⟩
def applies_ca6aba71fa52_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "未完成献血计划单位的职工和符合献血条件而未献血的公民，其医疗用血费用" && review check_ca6aba71fa52_16 e == .carriedOut
theorem rule_ca6aba71fa52_16 (s : String → Bool) (e : Evidence) :
    applies_ca6aba71fa52_16 s e = true ↔ s "未完成献血计划单位的职工和符合献血条件而未献血的公民，其医疗用血费用" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "规定" = .yes := by
  unfold applies_ca6aba71fa52_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ca6aba71fa52_16 e
example : tests check_ca6aba71fa52_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ca6aba71fa52_16 (fun _ => false) e = false := rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十九条（节选）　省农业农村主管部门负责制定并公布限制使用农药定点经营的规定。
职责主体与前置条件
-/
def check_feb8921bf9fd_19 : Rule :=
  ⟨"省农业农村主管部门", "制定并公布限制使用农药定点经营的规定", .responsible⟩
def applies_feb8921bf9fd_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_feb8921bf9fd_19 e == .carriedOut
theorem rule_feb8921bf9fd_19 (s : String → Bool) (e : Evidence) :
    applies_feb8921bf9fd_19 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省农业农村主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定并公布限制使用农药定点经营的规定" = .yes ∧ e.conditions = .yes ∧ e.action "省农业农村主管部门" "制定并公布限制使用农药定点经营的规定" = .yes := by
  unfold applies_feb8921bf9fd_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_feb8921bf9fd_19 e
example : tests check_feb8921bf9fd_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_feb8921bf9fd_19 (fun _ => false) e = false := rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第七条（节选）　县级以上地方人民政府承担市场主体登记工作的部门负责本行政区域内射钉器材生产、销售经营主体的注册登记，县级以上地方人民政府承担市场监管执法的部门负责依法查处违法违规生产、销售射钉器材等行为。
职责主体与前置条件
-/
def check_2ec83db58aa3_7 : Rule :=
  ⟨"县级以上地方人民政府承担市场主体登记工作的部门", "本行政区域内射钉器材生产、销售经营主体的注册登记", .responsible⟩
def applies_2ec83db58aa3_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_2ec83db58aa3_7 e == .carriedOut
theorem rule_2ec83db58aa3_7 (s : String → Bool) (e : Evidence) :
    applies_2ec83db58aa3_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上地方人民政府承担市场主体登记工作的部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内射钉器材生产、销售经营主体的注册登记" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上地方人民政府承担市场主体登记工作的部门" "本行政区域内射钉器材生产、销售经营主体的注册登记" = .yes := by
  unfold applies_2ec83db58aa3_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2ec83db58aa3_7 e
example : tests check_2ec83db58aa3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2ec83db58aa3_7 (fun _ => false) e = false := rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第五条（节选）　省、市（州）、县（市、区）征兵工作领导小组负责统筹协调本行政区域的征兵工作。
职责主体与前置条件
-/
def check_426e0aff018a_5 : Rule :=
  ⟨"省、市（州）、县（市、区）征兵工作领导小组", "统筹协调本行政区域的征兵工作", .responsible⟩
def applies_426e0aff018a_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_426e0aff018a_5 e == .carriedOut
theorem rule_426e0aff018a_5 (s : String → Bool) (e : Evidence) :
    applies_426e0aff018a_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省、市（州）、县（市、区）征兵工作领导小组" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "统筹协调本行政区域的征兵工作" = .yes ∧ e.conditions = .yes ∧ e.action "省、市（州）、县（市、区）征兵工作领导小组" "统筹协调本行政区域的征兵工作" = .yes := by
  unfold applies_426e0aff018a_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_426e0aff018a_5 e
example : tests check_426e0aff018a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_426e0aff018a_5 (fun _ => false) e = false := rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十一条（节选）　标志样式由省公安厅规定。
指定办理主体与事项
-/
def check_98b3c83a6de2_11 : Rule :=
  ⟨"省公安厅", "规定", .responsible⟩
def applies_98b3c83a6de2_11 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "标志样式" && review check_98b3c83a6de2_11 e == .carriedOut
theorem rule_98b3c83a6de2_11 (s : String → Bool) (e : Evidence) :
    applies_98b3c83a6de2_11 s e = true ↔ s "标志样式" = true ∧
    e.sameCase = true ∧ e.identity "省公安厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "省公安厅" "规定" = .yes := by
  unfold applies_98b3c83a6de2_11
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_98b3c83a6de2_11 e
example : tests check_98b3c83a6de2_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_98b3c83a6de2_11 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
