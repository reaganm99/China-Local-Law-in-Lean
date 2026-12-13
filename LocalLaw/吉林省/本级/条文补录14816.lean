import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第四条（节选）　县级以上人民政府电力行政管理部门主管本行政区域内反窃电的监督管理工作。
机构身份与职责记录
-/
def check_43d2f3050348_4 : Rule :=
  ⟨"县级以上人民政府电力行政管理部门", "本行政区域内反窃电的监督管理工作", .responsible⟩
theorem rule_43d2f3050348_4 (e : Evidence) :
    review check_43d2f3050348_4 e = finding check_43d2f3050348_4.role true ↔ e.sameCase = true ∧
    e.identity check_43d2f3050348_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43d2f3050348_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43d2f3050348_4.office check_43d2f3050348_4.remit = .yes :=
  seen_iff check_43d2f3050348_4 e
example : tests check_43d2f3050348_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第四条（节选）　县级以上人民政府发展改革部门负责统筹、协调、指导、督促促进民营经济发展工作，加强对民营经济发展状况的研究，建立健全促进民营经济发展服务体系，完善与民营经济组织的常态化沟通交流机制，对民营经济政策落实情况进行评估并强化结果运用。
机构身份与职责记录
-/
def check_18a634f3a76b_4 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "统筹、协调、指导、督促促进民营经济发展工作，加强对民营经济发展状况的研究，建立健全促进民营经济发展服务体系，完善与民营经济组织的常态化沟通交流机制，对民营经济政策落实情况进行评估并强化结果运用", .responsible⟩
theorem rule_18a634f3a76b_4 (e : Evidence) :
    review check_18a634f3a76b_4 e = finding check_18a634f3a76b_4.role true ↔ e.sameCase = true ∧
    e.identity check_18a634f3a76b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18a634f3a76b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18a634f3a76b_4.office check_18a634f3a76b_4.remit = .yes :=
  seen_iff check_18a634f3a76b_4 e
example : tests check_18a634f3a76b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第五条（节选）　县级以上人民政府民族事务管理部门和相关部门负责本条例的实施。
机构身份与职责记录
-/
def check_218f4dce1bfa_5 : Rule :=
  ⟨"县级以上人民政府民族事务管理部门和相关部门", "本条例的实施", .responsible⟩
theorem rule_218f4dce1bfa_5 (e : Evidence) :
    review check_218f4dce1bfa_5 e = finding check_218f4dce1bfa_5.role true ↔ e.sameCase = true ∧
    e.identity check_218f4dce1bfa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_218f4dce1bfa_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_218f4dce1bfa_5.office check_218f4dce1bfa_5.remit = .yes :=
  seen_iff check_218f4dce1bfa_5 e
example : tests check_218f4dce1bfa_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第五条（节选）　乡、镇人民政府、城市街道办事处应当指定人员，在县级以上人民政府地震工作主管部门及其他相关部门的指导下，做好防震减灾工作。
机构身份与应办事项记录
-/
def check_2d817a16367d_5 : Rule :=
  ⟨"乡、镇人民政府、城市街道办事处", "指定人员，在县级以上人民政府地震工作主管部门及其他相关部门的指导下，做好防震减灾工作", .duty⟩
theorem rule_2d817a16367d_5 (e : Evidence) :
    review check_2d817a16367d_5 e = finding check_2d817a16367d_5.role true ↔ e.sameCase = true ∧
    e.identity check_2d817a16367d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d817a16367d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d817a16367d_5.office check_2d817a16367d_5.remit = .yes :=
  seen_iff check_2d817a16367d_5 e
example : tests check_2d817a16367d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
