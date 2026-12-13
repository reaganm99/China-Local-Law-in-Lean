import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第六条（节选）　县级以上人民政府有关主管部门分工管理本部门、本行业的标准化工作。
明示公职主体的承办范围
-/
def check_68fd06760ad0_6 : Rule :=
  ⟨"县级以上人民政府有关主管部门", "分工管理本部门、本行业的标准化工作", .responsible⟩
def applies_68fd06760ad0_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_68fd06760ad0_6 e == .carriedOut
theorem rule_68fd06760ad0_6 (s : String → Bool) (e : Evidence) :
    applies_68fd06760ad0_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府有关主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "分工管理本部门、本行业的标准化工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府有关主管部门" "分工管理本部门、本行业的标准化工作" = .yes := by
  unfold applies_68fd06760ad0_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_68fd06760ad0_6 e
example : tests check_68fd06760ad0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_68fd06760ad0_6 (fun _ => false) e = false := rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第十七条（节选）　交通运输部门配合公安部门维护和整顿车站、码头、机场的治安秩序，打击车匪路霸等违法犯罪活动；
明示公职主体的承办范围
-/
def check_ef23a25d815c_17 : Rule :=
  ⟨"交通运输部门", "配合公安部门维护和整顿车站、码头、机场的治安秩序，打击车匪路霸等违法犯罪活动", .responsible⟩
def applies_ef23a25d815c_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ef23a25d815c_17 e == .carriedOut
theorem rule_ef23a25d815c_17 (s : String → Bool) (e : Evidence) :
    applies_ef23a25d815c_17 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "交通运输部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "配合公安部门维护和整顿车站、码头、机场的治安秩序，打击车匪路霸等违法犯罪活动" = .yes ∧ e.conditions = .yes ∧ e.action "交通运输部门" "配合公安部门维护和整顿车站、码头、机场的治安秩序，打击车匪路霸等违法犯罪活动" = .yes := by
  unfold applies_ef23a25d815c_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ef23a25d815c_17 e
example : tests check_ef23a25d815c_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ef23a25d815c_17 (fun _ => false) e = false := rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第三条（节选）　各级审计部门分别在省长、市长、县（市、区）长和上一级审计部门的领导下，负责对本级财政预算执行情况、其他财政收支情况以及下级人民政府预算执行情况和决算的真实、合法、效益进行审计监督。
明示公职主体的承办范围
-/
def check_e77297139ef6_3 : Rule :=
  ⟨"各级审计部门", "分别在省长、市长、县（市、区）长和上一级审计部门的领导下，负责对本级财政预算执行情况、其他财政收支情况以及下级人民政府预算执行情况和决算的真实、合法、效益进行审计监督", .responsible⟩
def applies_e77297139ef6_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_e77297139ef6_3 e == .carriedOut
theorem rule_e77297139ef6_3 (s : String → Bool) (e : Evidence) :
    applies_e77297139ef6_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "各级审计部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "分别在省长、市长、县（市、区）长和上一级审计部门的领导下，负责对本级财政预算执行情况、其他财政收支情况以及下级人民政府预算执行情况和决算的真实、合法、效益进行审计监督" = .yes ∧ e.conditions = .yes ∧ e.action "各级审计部门" "分别在省长、市长、县（市、区）长和上一级审计部门的领导下，负责对本级财政预算执行情况、其他财政收支情况以及下级人民政府预算执行情况和决算的真实、合法、效益进行审计监督" = .yes := by
  unfold applies_e77297139ef6_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e77297139ef6_3 e
example : tests check_e77297139ef6_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e77297139ef6_3 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
