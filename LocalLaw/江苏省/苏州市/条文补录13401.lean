import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第十九条（节选）　市、县级市（区）人民政府应当推动人工智能“一人公司”创新创业生态建设，构建算力、技术、资本、服务全要素支撑体系。
机构身份与应办事项记录
-/
def check_0bcad175eeac_19 : Rule :=
  ⟨"市、县级市（区）人民政府", "推动人工智能“一人公司”创新创业生态建设，构建算力、技术、资本、服务全要素支撑体系", .duty⟩
theorem rule_0bcad175eeac_19 (e : Evidence) :
    review check_0bcad175eeac_19 e = finding check_0bcad175eeac_19.role true ↔ e.sameCase = true ∧
    e.identity check_0bcad175eeac_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0bcad175eeac_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0bcad175eeac_19.office check_0bcad175eeac_19.remit = .yes :=
  seen_iff check_0bcad175eeac_19 e
example : tests check_0bcad175eeac_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第五条（节选）　市和县级市、区人民政府负责教育督导的机构（以下统称教育督导机构），承担本行政区域的教育督导实施工作，同时接受上级教育督导机构的业务指导。
机构身份与职责记录
-/
def check_841d0bc83b42_5 : Rule :=
  ⟨"市和县级市、区人民政府", "教育督导的机构（以下统称教育督导机构），承担本行政区域的教育督导实施工作，同时接受上级教育督导机构的业务指导", .responsible⟩
theorem rule_841d0bc83b42_5 (e : Evidence) :
    review check_841d0bc83b42_5 e = finding check_841d0bc83b42_5.role true ↔ e.sameCase = true ∧
    e.identity check_841d0bc83b42_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_841d0bc83b42_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_841d0bc83b42_5.office check_841d0bc83b42_5.remit = .yes :=
  seen_iff check_841d0bc83b42_5 e
example : tests check_841d0bc83b42_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第六条（节选）　市、县级市（区）档案行政管理部门主管本行政区域内的档案工作，负责档案工作的统筹规划、组织协调、监督和指导。
机构身份与职责记录
-/
def check_3bcc3d766935_6 : Rule :=
  ⟨"市、县级市（区）档案行政管理部门", "本行政区域内的档案工作，负责档案工作的统筹规划、组织协调、监督和指导", .responsible⟩
theorem rule_3bcc3d766935_6 (e : Evidence) :
    review check_3bcc3d766935_6 e = finding check_3bcc3d766935_6.role true ↔ e.sameCase = true ∧
    e.identity check_3bcc3d766935_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3bcc3d766935_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3bcc3d766935_6.office check_3bcc3d766935_6.remit = .yes :=
  seen_iff check_3bcc3d766935_6 e
example : tests check_3bcc3d766935_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第二十八条（节选）　市、县级市（区）人民政府应当构建以科技型中小企业为基础，以高新技术企业为主体，以专精特新企业、瞪羚企业和独角兽企业等为标杆的科技企业梯队，培育具有影响力和竞争力的科技领军企业。
机构身份与应办事项记录
-/
def check_89dce6e46fe9_28 : Rule :=
  ⟨"市、县级市（区）人民政府", "构建以科技型中小企业为基础，以高新技术企业为主体，以专精特新企业、瞪羚企业和独角兽企业等为标杆的科技企业梯队，培育具有影响力和竞争力的科技领军企业", .duty⟩
theorem rule_89dce6e46fe9_28 (e : Evidence) :
    review check_89dce6e46fe9_28 e = finding check_89dce6e46fe9_28.role true ↔ e.sameCase = true ∧
    e.identity check_89dce6e46fe9_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89dce6e46fe9_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89dce6e46fe9_28.office check_89dce6e46fe9_28.remit = .yes :=
  seen_iff check_89dce6e46fe9_28 e
example : tests check_89dce6e46fe9_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
