import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第五条（节选）　乡镇人民政府、街道办事处负责指导本辖区人民调解工作，日常工作由本辖区司法所具体承担。
机构身份与职责记录
-/
def check_48547aa4c076_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "指导本辖区人民调解工作，日常工作由本辖区司法所具体承担", .responsible⟩
theorem rule_48547aa4c076_5 (e : Evidence) :
    review check_48547aa4c076_5 e = finding check_48547aa4c076_5.role true ↔ e.sameCase = true ∧
    e.identity check_48547aa4c076_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48547aa4c076_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48547aa4c076_5.office check_48547aa4c076_5.remit = .yes :=
  seen_iff check_48547aa4c076_5 e
example : tests check_48547aa4c076_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第六条（节选）　街道办事处、乡（镇）人民政府应当加强巡查，及时发现、制止违反基本生态控制线管理规定的违法行为，并向有关部门报告。
机构身份与应办事项记录
-/
def check_2d0221cc7fc0_6 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", "加强巡查，及时发现、制止违反基本生态控制线管理规定的违法行为，并向有关部门报告", .duty⟩
theorem rule_2d0221cc7fc0_6 (e : Evidence) :
    review check_2d0221cc7fc0_6 e = finding check_2d0221cc7fc0_6.role true ↔ e.sameCase = true ∧
    e.identity check_2d0221cc7fc0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d0221cc7fc0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d0221cc7fc0_6.office check_2d0221cc7fc0_6.remit = .yes :=
  seen_iff check_2d0221cc7fc0_6 e
example : tests check_2d0221cc7fc0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四十七条（节选）　街道办事处、乡（镇）人民政府应当在市、区建设、规划、房管、城管等部门的指导下，对村民自建房屋在村庄规划、建筑规范、施工质量等方面逐步推行规范化管理，向村民提供备选房型，引导村民选择有资质单位设计的方案和有资质的施工单位，通过合同约定房屋保修责任，保障房屋使用安全。
机构身份与应办事项记录
-/
def check_de65460be91e_47 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", "在市、区建设、规划、房管、城管等部门的指导下，对村民自建房屋在村庄规划、建筑规范、施工质量等方面逐步推行规范化管理，向村民提供备选房型，引导村民选择有资质单位设计的方案和有资质的施工单位，通过合同约定房屋保修责任，保障房屋使用安全", .duty⟩
theorem rule_de65460be91e_47 (e : Evidence) :
    review check_de65460be91e_47 e = finding check_de65460be91e_47.role true ↔ e.sameCase = true ∧
    e.identity check_de65460be91e_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_de65460be91e_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_de65460be91e_47.office check_de65460be91e_47.remit = .yes :=
  seen_iff check_de65460be91e_47 e
example : tests check_de65460be91e_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第八条（节选）　（二）广播电视行政管理部门负责非文化行政管理部门所属单位音像制品经营活动的日常管理。
机构身份与职责记录
-/
def check_1ec5836c191b_8 : Rule :=
  ⟨"（二）广播电视行政管理部门", "非文化行政管理部门所属单位音像制品经营活动的日常管理", .responsible⟩
theorem rule_1ec5836c191b_8 (e : Evidence) :
    review check_1ec5836c191b_8 e = finding check_1ec5836c191b_8.role true ↔ e.sameCase = true ∧
    e.identity check_1ec5836c191b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ec5836c191b_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ec5836c191b_8.office check_1ec5836c191b_8.remit = .yes :=
  seen_iff check_1ec5836c191b_8 e
example : tests check_1ec5836c191b_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
