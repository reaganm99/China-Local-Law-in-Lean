import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第四条（节选）　县级以上人民代表大会审查本级总预算草案及本级总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_3becb9c2f46d_4 : Rule :=
  ⟨"县级以上人民代表大会", "审查本级总预算草案及本级总预算执行情况的报告", .responsible⟩
theorem rule_3becb9c2f46d_4 (e : Evidence) :
    review check_3becb9c2f46d_4 e = finding check_3becb9c2f46d_4.role true ↔ e.sameCase = true ∧
    e.identity check_3becb9c2f46d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3becb9c2f46d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3becb9c2f46d_4.office check_3becb9c2f46d_4.remit = .yes :=
  seen_iff check_3becb9c2f46d_4 e
example : tests check_3becb9c2f46d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十五条（节选）　省医疗保障行政部门根据国家有关规定，会同卫生健康部门制定基本医疗保险定点医疗机构或者定点零售药店（以下简称定点医药机构）的管理办法。
分句明示机构与承办事项
-/
def check_42f4603e0bfc_35 : Rule :=
  ⟨"省医疗保障行政部门", "根据国家有关规定，会同卫生健康部门制定基本医疗保险定点医疗机构或者定点零售药店（以下简称定点医药机构）的管理办法", .responsible⟩
theorem rule_42f4603e0bfc_35 (e : Evidence) :
    review check_42f4603e0bfc_35 e = finding check_42f4603e0bfc_35.role true ↔ e.sameCase = true ∧
    e.identity check_42f4603e0bfc_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42f4603e0bfc_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42f4603e0bfc_35.office check_42f4603e0bfc_35.remit = .yes :=
  seen_iff check_42f4603e0bfc_35 e
example : tests check_42f4603e0bfc_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第三条（节选）　省气象主管机构在省人民政府和国务院气象主管机构领导下，负责全省的气象工作，对非气象主管机构所属的气象台站的气象工作实行指导、扶持和监督管理。
分句明示机构与承办事项
-/
def check_39ea35ecfdcb_3 : Rule :=
  ⟨"省气象主管机构在省人民政府和国务院气象主管机构", "领导下，负责全省的气象工作，对非气象主管机构所属的气象台站的气象工作实行指导、扶持和监督管理", .responsible⟩
theorem rule_39ea35ecfdcb_3 (e : Evidence) :
    review check_39ea35ecfdcb_3 e = finding check_39ea35ecfdcb_3.role true ↔ e.sameCase = true ∧
    e.identity check_39ea35ecfdcb_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39ea35ecfdcb_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39ea35ecfdcb_3.office check_39ea35ecfdcb_3.remit = .yes :=
  seen_iff check_39ea35ecfdcb_3 e
example : tests check_39ea35ecfdcb_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第二十四条（节选）　县级以上人民政府根据省动物和动物产品集中无害化处理场所建设规划设立区域性动物和动物产品集中无害化处理场所。
分句明示机构与承办事项
-/
def check_3a76c6a7c110_24 : Rule :=
  ⟨"县级以上人民政府", "根据省动物和动物产品集中无害化处理场所建设规划设立区域性动物和动物产品集中无害化处理场所", .responsible⟩
theorem rule_3a76c6a7c110_24 (e : Evidence) :
    review check_3a76c6a7c110_24 e = finding check_3a76c6a7c110_24.role true ↔ e.sameCase = true ∧
    e.identity check_3a76c6a7c110_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a76c6a7c110_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a76c6a7c110_24.office check_3a76c6a7c110_24.remit = .yes :=
  seen_iff check_3a76c6a7c110_24 e
example : tests check_3a76c6a7c110_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第三条（节选）　乡镇人民政府、街道办事处负责将校外托管机构纳入日常安全管理，协助负有校外托管机构监督管理职责的部门对校外托管机构进行安全监督管理。
分句明示机构与承办事项
-/
def check_07ca87ca45ce_3 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "负责将校外托管机构纳入日常安全管理，协助负有校外托管机构监督管理职责的部门对校外托管机构进行安全监督管理", .responsible⟩
theorem rule_07ca87ca45ce_3 (e : Evidence) :
    review check_07ca87ca45ce_3 e = finding check_07ca87ca45ce_3.role true ↔ e.sameCase = true ∧
    e.identity check_07ca87ca45ce_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07ca87ca45ce_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07ca87ca45ce_3.office check_07ca87ca45ce_3.remit = .yes :=
  seen_iff check_07ca87ca45ce_3 e
example : tests check_07ca87ca45ce_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第七条（节选）　县级以上人民政府林业主管部门负责本行政区域森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作。
分句明示机构与承办事项
-/
def check_e9152350f818_7 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "负责本行政区域森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作", .responsible⟩
theorem rule_e9152350f818_7 (e : Evidence) :
    review check_e9152350f818_7 e = finding check_e9152350f818_7.role true ↔ e.sameCase = true ∧
    e.identity check_e9152350f818_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e9152350f818_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e9152350f818_7.office check_e9152350f818_7.remit = .yes :=
  seen_iff check_e9152350f818_7 e
example : tests check_e9152350f818_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第五条（节选）　省公安边防机关主管本省沿海边防治安管理工作。
分句明示机构与承办事项
-/
def check_6ac0902661c9_5 : Rule :=
  ⟨"省公安边防机关", "主管本省沿海边防治安管理工作", .responsible⟩
theorem rule_6ac0902661c9_5 (e : Evidence) :
    review check_6ac0902661c9_5 e = finding check_6ac0902661c9_5.role true ↔ e.sameCase = true ∧
    e.identity check_6ac0902661c9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ac0902661c9_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ac0902661c9_5.office check_6ac0902661c9_5.remit = .yes :=
  seen_iff check_6ac0902661c9_5 e
example : tests check_6ac0902661c9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第十九条（节选）　县级以上人民政府自然资源和规划主管部门根据规定的权限，负责本行政区域毗邻海域海底电缆海域使用的监督管理和海底电缆保护工作。
分句明示机构与承办事项
-/
def check_b939f600d908_19 : Rule :=
  ⟨"县级以上人民政府自然资源和规划主管部门", "根据规定的权限，负责本行政区域毗邻海域海底电缆海域使用的监督管理和海底电缆保护工作", .responsible⟩
theorem rule_b939f600d908_19 (e : Evidence) :
    review check_b939f600d908_19 e = finding check_b939f600d908_19.role true ↔ e.sameCase = true ∧
    e.identity check_b939f600d908_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b939f600d908_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b939f600d908_19.office check_b939f600d908_19.remit = .yes :=
  seen_iff check_b939f600d908_19 e
example : tests check_b939f600d908_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
