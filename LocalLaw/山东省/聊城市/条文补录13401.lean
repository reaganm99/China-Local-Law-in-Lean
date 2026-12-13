import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第十一条（节选）　市、县（市、区）人民政府应当构建多层级的全民健身设施网络，利用公园、广场、街角绿地等区域建设体育场地设施、铺设健身步道，实现城镇社区“十五分钟健身圈”全民健身设施全覆盖。
机构身份与应办事项记录
-/
def check_b5d95046d618_11 : Rule :=
  ⟨"市、县（市、区）人民政府", "构建多层级的全民健身设施网络，利用公园、广场、街角绿地等区域建设体育场地设施、铺设健身步道，实现城镇社区“十五分钟健身圈”全民健身设施全覆盖", .duty⟩
theorem rule_b5d95046d618_11 (e : Evidence) :
    review check_b5d95046d618_11 e = finding check_b5d95046d618_11.role true ↔ e.sameCase = true ∧
    e.identity check_b5d95046d618_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b5d95046d618_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b5d95046d618_11.office check_b5d95046d618_11.remit = .yes :=
  seen_iff check_b5d95046d618_11 e
example : tests check_b5d95046d618_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第四十五条（节选）　县（市、区）住房城乡建设主管部门应当在历史建筑、传统风貌建筑确定公布之日起三个月内，书面告知保护责任人，并签订保护责任书。
机构身份与应办事项记录
-/
def check_3fcc33cad437_45 : Rule :=
  ⟨"县（市、区）住房城乡建设主管部门", "在历史建筑、传统风貌建筑确定公布之日起三个月内，书面告知保护责任人，并签订保护责任书", .duty⟩
theorem rule_3fcc33cad437_45 (e : Evidence) :
    review check_3fcc33cad437_45 e = finding check_3fcc33cad437_45.role true ↔ e.sameCase = true ∧
    e.identity check_3fcc33cad437_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3fcc33cad437_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3fcc33cad437_45.office check_3fcc33cad437_45.remit = .yes :=
  seen_iff check_3fcc33cad437_45 e
example : tests check_3fcc33cad437_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十二条（节选）　市、大运河沿线县（市、区）人民政府文化和旅游主管部门负责对大运河沿线非物质文化遗产进行调查发掘，根据非物质文化遗产的价值，组织申报国家级和省级非物质文化遗产代表性项目，评定市、县（市、区）级非物质文化遗产代表性项目，建立完善的代表性项目名录。
机构身份与职责记录
-/
def check_3f97e241c666_12 : Rule :=
  ⟨"市、大运河沿线县（市、区）人民政府文化和旅游主管部门", "对大运河沿线非物质文化遗产进行调查发掘，根据非物质文化遗产的价值，组织申报国家级和省级非物质文化遗产代表性项目，评定市、县（市、区）级非物质文化遗产代表性项目，建立完善的代表性项目名录", .responsible⟩
theorem rule_3f97e241c666_12 (e : Evidence) :
    review check_3f97e241c666_12 e = finding check_3f97e241c666_12.role true ↔ e.sameCase = true ∧
    e.identity check_3f97e241c666_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f97e241c666_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f97e241c666_12.office check_3f97e241c666_12.remit = .yes :=
  seen_iff check_3f97e241c666_12 e
example : tests check_3f97e241c666_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第十八条（节选）　市、县（市、区）人民政府应当转变经济发展方式，推进循环经济和清洁生产，合理规划工业布局，推动工业企业“退城进园”、转型升级，从源头上加强对工业废水的控制。
机构身份与应办事项记录
-/
def check_c05b328b2e02_18 : Rule :=
  ⟨"市、县（市、区）人民政府", "转变经济发展方式，推进循环经济和清洁生产，合理规划工业布局，推动工业企业“退城进园”、转型升级，从源头上加强对工业废水的控制", .duty⟩
theorem rule_c05b328b2e02_18 (e : Evidence) :
    review check_c05b328b2e02_18 e = finding check_c05b328b2e02_18.role true ↔ e.sameCase = true ∧
    e.identity check_c05b328b2e02_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c05b328b2e02_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c05b328b2e02_18.office check_c05b328b2e02_18.remit = .yes :=
  seen_iff check_c05b328b2e02_18 e
example : tests check_c05b328b2e02_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五十条（节选）　市、县（市、区）道路交通安全综合治理委员会负责道路交通安全工作的指导、协调和监督，建立联席会议制度和信息共享机制。
机构身份与职责记录
-/
def check_c558358b5288_50 : Rule :=
  ⟨"市、县（市、区）道路交通安全综合治理委员会", "道路交通安全工作的指导、协调和监督，建立联席会议制度和信息共享机制", .responsible⟩
theorem rule_c558358b5288_50 (e : Evidence) :
    review check_c558358b5288_50 e = finding check_c558358b5288_50.role true ↔ e.sameCase = true ∧
    e.identity check_c558358b5288_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c558358b5288_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c558358b5288_50.office check_c558358b5288_50.remit = .yes :=
  seen_iff check_c558358b5288_50 e
example : tests check_c558358b5288_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
