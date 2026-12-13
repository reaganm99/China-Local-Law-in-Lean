import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第五条（节选）　其他有关部门按照各自职责，负责有关专项发展规划的编制和实施工作。
同一办理主体的机构身份与职责记录
-/
def check_d41f376829e3_5 : Rule :=
  ⟨"其他有关部门", "有关专项发展规划的编制和实施工作", .responsible⟩
theorem rule_d41f376829e3_5 (e : Evidence) :
    review check_d41f376829e3_5 e = finding check_d41f376829e3_5.role true ↔ e.sameCase = true ∧
    e.identity check_d41f376829e3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d41f376829e3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d41f376829e3_5.office check_d41f376829e3_5.remit = .yes :=
  seen_iff check_d41f376829e3_5 e
example : tests check_d41f376829e3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十三条（节选）　部门档案馆、企业事业单位档案馆负责收集、整理、保管本部门或者本单位及其所属单位形成的档案，在规定范围内提供利用服务。
同一办理主体的机构身份与职责记录
-/
def check_771023c484ae_13 : Rule :=
  ⟨"部门档案馆、企业事业单位档案馆", "收集、整理、保管本部门或者本单位及其所属单位形成的档案，在规定范围内提供利用服务", .responsible⟩
theorem rule_771023c484ae_13 (e : Evidence) :
    review check_771023c484ae_13 e = finding check_771023c484ae_13.role true ↔ e.sameCase = true ∧
    e.identity check_771023c484ae_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_771023c484ae_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_771023c484ae_13.office check_771023c484ae_13.remit = .yes :=
  seen_iff check_771023c484ae_13 e
example : tests check_771023c484ae_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十条（节选）　公安机关负责收购废旧电力设施的行政许可，查处盗窃、破坏电力设施等涉电违法犯罪案件。
同一办理主体的机构身份与职责记录
-/
def check_b5cedd6ce132_10 : Rule :=
  ⟨"公安机关", "收购废旧电力设施的行政许可，查处盗窃、破坏电力设施等涉电违法犯罪案件", .responsible⟩
theorem rule_b5cedd6ce132_10 (e : Evidence) :
    review check_b5cedd6ce132_10 e = finding check_b5cedd6ce132_10.role true ↔ e.sameCase = true ∧
    e.identity check_b5cedd6ce132_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b5cedd6ce132_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b5cedd6ce132_10.office check_b5cedd6ce132_10.remit = .yes :=
  seen_iff check_b5cedd6ce132_10 e
example : tests check_b5cedd6ce132_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十二条（节选）　个人设置的门诊部、诊所等医疗机构不得配备常用药品和急救药品以外的其他药品。
同一办理主体的机构身份与禁止事项记录
-/
def check_517a249f2352_22 : Rule :=
  ⟨"个人设置的门诊部、诊所等医疗机构", "配备常用药品和急救药品以外的其他药品", .prohibition⟩
theorem rule_517a249f2352_22 (e : Evidence) :
    review check_517a249f2352_22 e = finding check_517a249f2352_22.role true ↔ e.sameCase = true ∧
    e.identity check_517a249f2352_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_517a249f2352_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_517a249f2352_22.office check_517a249f2352_22.remit = .yes :=
  seen_iff check_517a249f2352_22 e
example : tests check_517a249f2352_22 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第六十一条（节选）　公安机关交通管理部门可以不再作出交通事故认定。
同一办理主体的机构身份与可选事项记录
-/
def check_3448b42a8954_61 : Rule :=
  ⟨"公安机关交通管理部门", "不再作出交通事故认定", .permission⟩
theorem rule_3448b42a8954_61 (e : Evidence) :
    review check_3448b42a8954_61 e = finding check_3448b42a8954_61.role true ↔ e.sameCase = true ∧
    e.identity check_3448b42a8954_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3448b42a8954_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3448b42a8954_61.office check_3448b42a8954_61.remit = .yes :=
  seen_iff check_3448b42a8954_61 e
example : tests check_3448b42a8954_61 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第五条（节选）　风景名胜区所在地县级以上人民政府设置的风景名胜区管理机构，负责风景名胜区的保护、利用和统一管理工作。
同一办理主体的机构身份与职责记录
-/
def check_4527826d65d0_5 : Rule :=
  ⟨"风景名胜区所在地县级以上人民政府设置的风景名胜区管理机构", "风景名胜区的保护、利用和统一管理工作", .responsible⟩
theorem rule_4527826d65d0_5 (e : Evidence) :
    review check_4527826d65d0_5 e = finding check_4527826d65d0_5.role true ↔ e.sameCase = true ∧
    e.identity check_4527826d65d0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4527826d65d0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4527826d65d0_5.office check_4527826d65d0_5.remit = .yes :=
  seen_iff check_4527826d65d0_5 e
example : tests check_4527826d65d0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
