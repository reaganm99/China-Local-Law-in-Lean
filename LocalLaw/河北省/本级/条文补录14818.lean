import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二十六条（节选）　设区的市人民政府生活垃圾管理部门应当根据经济社会发展水平和生活垃圾处理需要等，制定并公布分地域、场所、单位的生活垃圾具体分类目录和配套的投放规范，并提供多种形式的查询服务，指导单位和个人准确分类投放生活垃圾。
机构身份与应办事项记录
-/
def check_8b9a2175b1ed_26 : Rule :=
  ⟨"设区的市人民政府生活垃圾管理部门", "根据经济社会发展水平和生活垃圾处理需要等，制定并公布分地域、场所、单位的生活垃圾具体分类目录和配套的投放规范，并提供多种形式的查询服务，指导单位和个人准确分类投放生活垃圾", .duty⟩
theorem rule_8b9a2175b1ed_26 (e : Evidence) :
    review check_8b9a2175b1ed_26 e = finding check_8b9a2175b1ed_26.role true ↔ e.sameCase = true ∧
    e.identity check_8b9a2175b1ed_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b9a2175b1ed_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b9a2175b1ed_26.office check_8b9a2175b1ed_26.remit = .yes :=
  seen_iff check_8b9a2175b1ed_26 e
example : tests check_8b9a2175b1ed_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十三条（节选）　城市、县人民政府城乡规划主管部门、省人民政府授权的镇人民政府应当自受理之日起二十个工作日内，对符合城乡规划要求的核发建设工程规划许可证。
机构身份与应办事项记录
-/
def check_0713ee63705a_53 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门、省人民政府授权的镇人民政府", "自受理之日起二十个工作日内，对符合城乡规划要求的核发建设工程规划许可证", .duty⟩
theorem rule_0713ee63705a_53 (e : Evidence) :
    review check_0713ee63705a_53 e = finding check_0713ee63705a_53.role true ↔ e.sameCase = true ∧
    e.identity check_0713ee63705a_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0713ee63705a_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0713ee63705a_53.office check_0713ee63705a_53.remit = .yes :=
  seen_iff check_0713ee63705a_53 e
example : tests check_0713ee63705a_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十七条（节选）　城市、县人民政府城乡规划主管部门应当通过图件核验、现场踏勘等方式进行核实。
机构身份与应办事项记录
-/
def check_0713ee63705a_57 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门", "通过图件核验、现场踏勘等方式进行核实", .duty⟩
theorem rule_0713ee63705a_57 (e : Evidence) :
    review check_0713ee63705a_57 e = finding check_0713ee63705a_57.role true ↔ e.sameCase = true ∧
    e.identity check_0713ee63705a_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0713ee63705a_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0713ee63705a_57.office check_0713ee63705a_57.remit = .yes :=
  seen_iff check_0713ee63705a_57 e
example : tests check_0713ee63705a_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第四十六条（节选）　机动车驾驶人行业组织应当依法维护驾驶人的合法权益，对其进行道路交通安全法律、法规教育。
机构身份与应办事项记录
-/
def check_50416c5d08e1_46 : Rule :=
  ⟨"机动车驾驶人行业组织", "依法维护驾驶人的合法权益，对其进行道路交通安全法律、法规教育", .duty⟩
theorem rule_50416c5d08e1_46 (e : Evidence) :
    review check_50416c5d08e1_46 e = finding check_50416c5d08e1_46.role true ↔ e.sameCase = true ∧
    e.identity check_50416c5d08e1_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_50416c5d08e1_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_50416c5d08e1_46.office check_50416c5d08e1_46.remit = .yes :=
  seen_iff check_50416c5d08e1_46 e
example : tests check_50416c5d08e1_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十六条（节选）　国家机关可以确定新闻发言人，通过新闻发言人发表谈话或者举行新闻发布会发布新闻。
机构身份与可选事项记录
-/
def check_8a75f6250797_26 : Rule :=
  ⟨"国家机关", "确定新闻发言人，通过新闻发言人发表谈话或者举行新闻发布会发布新闻", .permission⟩
theorem rule_8a75f6250797_26 (e : Evidence) :
    review check_8a75f6250797_26 e = finding check_8a75f6250797_26.role true ↔ e.sameCase = true ∧
    e.identity check_8a75f6250797_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8a75f6250797_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8a75f6250797_26.office check_8a75f6250797_26.remit = .yes :=
  seen_iff check_8a75f6250797_26 e
example : tests check_8a75f6250797_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
