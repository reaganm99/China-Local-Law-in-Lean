import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第九条（节选）　县级以上人民政府及其相关规划主管部门应当按照各自的职责加强对海南国际旅游岛建设发展各项规划的编制、审批、实施、修改的监督检查，及时查处违反规划的行为。
机构身份与应办事项记录
-/
def check_9227e2f3ffe9_9 : Rule :=
  ⟨"县级以上人民政府及其相关规划主管部门", "按照各自的职责加强对海南国际旅游岛建设发展各项规划的编制、审批、实施、修改的监督检查，及时查处违反规划的行为", .duty⟩
theorem rule_9227e2f3ffe9_9 (e : Evidence) :
    review check_9227e2f3ffe9_9 e = finding check_9227e2f3ffe9_9.role true ↔ e.sameCase = true ∧
    e.identity check_9227e2f3ffe9_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9227e2f3ffe9_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9227e2f3ffe9_9.office check_9227e2f3ffe9_9.remit = .yes :=
  seen_iff check_9227e2f3ffe9_9 e
example : tests check_9227e2f3ffe9_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第十二条（节选）　市政设施行政主管部门应当督促各养护管理单位保持道路设施完好、路面平整、行车方便。
机构身份与应办事项记录
-/
def check_814bb514de71_12 : Rule :=
  ⟨"市政设施行政主管部门", "督促各养护管理单位保持道路设施完好、路面平整、行车方便", .duty⟩
theorem rule_814bb514de71_12 (e : Evidence) :
    review check_814bb514de71_12 e = finding check_814bb514de71_12.role true ↔ e.sameCase = true ∧
    e.identity check_814bb514de71_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_814bb514de71_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_814bb514de71_12.office check_814bb514de71_12.remit = .yes :=
  seen_iff check_814bb514de71_12 e
example : tests check_814bb514de71_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第二十四条（节选）　气象主管机构负责组织对国土空间规划、重点工程建设、生态建设、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用、保护项目的气候可行性论证。
机构身份与职责记录
-/
def check_39ea35ecfdcb_24 : Rule :=
  ⟨"气象主管机构", "组织对国土空间规划、重点工程建设、生态建设、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用、保护项目的气候可行性论证", .responsible⟩
theorem rule_39ea35ecfdcb_24 (e : Evidence) :
    review check_39ea35ecfdcb_24 e = finding check_39ea35ecfdcb_24.role true ↔ e.sameCase = true ∧
    e.identity check_39ea35ecfdcb_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39ea35ecfdcb_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39ea35ecfdcb_24.office check_39ea35ecfdcb_24.remit = .yes :=
  seen_iff check_39ea35ecfdcb_24 e
example : tests check_39ea35ecfdcb_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第四条（节选）　县级以上人民政府住房城乡建设主管部门或者县级以上人民政府确定的其他部门负责本行政区域燃气管理工作（以下统称燃气管理部门）。
机构身份与职责记录
-/
def check_1f668803a248_4 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门或者县级以上人民政府确定的其他部门", "本行政区域燃气管理工作（以下统称燃气管理部门）", .responsible⟩
theorem rule_1f668803a248_4 (e : Evidence) :
    review check_1f668803a248_4 e = finding check_1f668803a248_4.role true ↔ e.sameCase = true ∧
    e.identity check_1f668803a248_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f668803a248_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f668803a248_4.office check_1f668803a248_4.remit = .yes :=
  seen_iff check_1f668803a248_4 e
example : tests check_1f668803a248_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第四条（节选）　省人民政府计量行政部门负责全省计量监督的管理工作，各市、县、自治县人民政府计量行政部门负责本行政区域内的计量监督管理工作。
机构身份与职责记录
-/
def check_80853f44d315_4 : Rule :=
  ⟨"省人民政府计量行政部门", "全省计量监督的管理工作，各市、县、自治县人民政府计量行政部门负责本行政区域内的计量监督管理工作", .responsible⟩
theorem rule_80853f44d315_4 (e : Evidence) :
    review check_80853f44d315_4 e = finding check_80853f44d315_4.role true ↔ e.sameCase = true ∧
    e.identity check_80853f44d315_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_80853f44d315_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_80853f44d315_4.office check_80853f44d315_4.remit = .yes :=
  seen_iff check_80853f44d315_4 e
example : tests check_80853f44d315_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
