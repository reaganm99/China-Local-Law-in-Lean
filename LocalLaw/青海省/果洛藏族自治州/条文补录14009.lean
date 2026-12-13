import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第四条（节选）　州、县人民政府应当将城乡垃圾治理纳入本级国民经济和社会发展规划，统筹协调本行政区域内城乡垃圾处置工作，保障财政资金投入，完善环境卫生管理和服务体系，制定城乡垃圾处理目标，落实城乡垃圾清扫、分类、收集、运输、处置的保障措施，优化人居环境和生态环境。
机构身份与应办事项记录
-/
def check_1710a407b6c0_4 : Rule :=
  ⟨"州、县人民政府", "将城乡垃圾治理纳入本级国民经济和社会发展规划，统筹协调本行政区域内城乡垃圾处置工作，保障财政资金投入，完善环境卫生管理和服务体系，制定城乡垃圾处理目标，落实城乡垃圾清扫、分类、收集、运输、处置的保障措施，优化人居环境和生态环境", .duty⟩
theorem rule_1710a407b6c0_4 (e : Evidence) :
    review check_1710a407b6c0_4 e = finding check_1710a407b6c0_4.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_4.office check_1710a407b6c0_4.remit = .yes :=
  seen_iff check_1710a407b6c0_4 e
example : tests check_1710a407b6c0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第六条（节选）　各级人民政府应当加强垃圾处理的宣传教育，增强公众垃圾减量、分类意识，倡导绿色健康的生活方式，鼓励公众参与生活垃圾处理的监督活动。
机构身份与应办事项记录
-/
def check_1710a407b6c0_6 : Rule :=
  ⟨"各级人民政府", "加强垃圾处理的宣传教育，增强公众垃圾减量、分类意识，倡导绿色健康的生活方式，鼓励公众参与生活垃圾处理的监督活动", .duty⟩
theorem rule_1710a407b6c0_6 (e : Evidence) :
    review check_1710a407b6c0_6 e = finding check_1710a407b6c0_6.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_6.office check_1710a407b6c0_6.remit = .yes :=
  seen_iff check_1710a407b6c0_6 e
example : tests check_1710a407b6c0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十一条（节选）　州、县人民政府环境卫生主管部门应当通过公平竞争方式选择生活垃圾处置运营单位，依法作出生活垃圾经营性处置许可，并与运营单位签订生活垃圾处置相关运营管理协议。
机构身份与应办事项记录
-/
def check_1710a407b6c0_11 : Rule :=
  ⟨"州、县人民政府环境卫生主管部门", "通过公平竞争方式选择生活垃圾处置运营单位，依法作出生活垃圾经营性处置许可，并与运营单位签订生活垃圾处置相关运营管理协议", .duty⟩
theorem rule_1710a407b6c0_11 (e : Evidence) :
    review check_1710a407b6c0_11 e = finding check_1710a407b6c0_11.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_11.office check_1710a407b6c0_11.remit = .yes :=
  seen_iff check_1710a407b6c0_11 e
example : tests check_1710a407b6c0_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十四条（节选）　县、乡（镇）人民政府及村（居）民委员会应当建立生活垃圾清扫制度，明确清扫区域、标准要求、作业规范。
机构身份与应办事项记录
-/
def check_1710a407b6c0_14 : Rule :=
  ⟨"县、乡（镇）人民政府及村（居）民委员会", "建立生活垃圾清扫制度，明确清扫区域、标准要求、作业规范", .duty⟩
theorem rule_1710a407b6c0_14 (e : Evidence) :
    review check_1710a407b6c0_14 e = finding check_1710a407b6c0_14.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_14.office check_1710a407b6c0_14.remit = .yes :=
  seen_iff check_1710a407b6c0_14 e
example : tests check_1710a407b6c0_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十六条（节选）　县级人民政府应当加强再生资源集散市场和回收网点的规划、建设和管理。
机构身份与应办事项记录
-/
def check_1710a407b6c0_16 : Rule :=
  ⟨"县级人民政府", "加强再生资源集散市场和回收网点的规划、建设和管理", .duty⟩
theorem rule_1710a407b6c0_16 (e : Evidence) :
    review check_1710a407b6c0_16 e = finding check_1710a407b6c0_16.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_16.office check_1710a407b6c0_16.remit = .yes :=
  seen_iff check_1710a407b6c0_16 e
example : tests check_1710a407b6c0_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十条（节选）　乡（镇）人民政府应当指导村（居）民委员会建立日常环境卫生保洁制度，确定专人负责辖区内公共区域的清扫保洁工作。
机构身份与应办事项记录
-/
def check_1710a407b6c0_20 : Rule :=
  ⟨"乡（镇）人民政府", "指导村（居）民委员会建立日常环境卫生保洁制度，确定专人负责辖区内公共区域的清扫保洁工作", .duty⟩
theorem rule_1710a407b6c0_20 (e : Evidence) :
    review check_1710a407b6c0_20 e = finding check_1710a407b6c0_20.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_20.office check_1710a407b6c0_20.remit = .yes :=
  seen_iff check_1710a407b6c0_20 e
example : tests check_1710a407b6c0_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十二条（节选）　州、县人民政府环境卫生主管部门应当根据国家技术标准，制定生活垃圾收集、运输和处置设施运营规范，建立生活垃圾处理运营单位信用体系和失信惩戒机制、黑名单制度，对生活垃圾处理设施运营状况和处理效果的监管开展年度评价，并公开评价结果。
机构身份与应办事项记录
-/
def check_1710a407b6c0_22 : Rule :=
  ⟨"州、县人民政府环境卫生主管部门", "根据国家技术标准，制定生活垃圾收集、运输和处置设施运营规范，建立生活垃圾处理运营单位信用体系和失信惩戒机制、黑名单制度，对生活垃圾处理设施运营状况和处理效果的监管开展年度评价，并公开评价结果", .duty⟩
theorem rule_1710a407b6c0_22 (e : Evidence) :
    review check_1710a407b6c0_22 e = finding check_1710a407b6c0_22.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_22.office check_1710a407b6c0_22.remit = .yes :=
  seen_iff check_1710a407b6c0_22 e
example : tests check_1710a407b6c0_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十四条（节选）　本州各级人民政府应当建立生活垃圾处理信息公开制度，依法向社会公布生活垃圾清扫、分类、收集、运输、处置状况和生活垃圾处理费收支及使用信息。
机构身份与应办事项记录
-/
def check_1710a407b6c0_24 : Rule :=
  ⟨"本州各级人民政府", "建立生活垃圾处理信息公开制度，依法向社会公布生活垃圾清扫、分类、收集、运输、处置状况和生活垃圾处理费收支及使用信息", .duty⟩
theorem rule_1710a407b6c0_24 (e : Evidence) :
    review check_1710a407b6c0_24 e = finding check_1710a407b6c0_24.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_24.office check_1710a407b6c0_24.remit = .yes :=
  seen_iff check_1710a407b6c0_24 e
example : tests check_1710a407b6c0_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二十七条（节选）　州、县人民政府及其相关部门应当支持环境卫生、物业服务、旅游行业、餐饮烹饪、家政服务、商业零售等行业协会制定行业自律规范，开展行业培训，共同参与和推进生活垃圾治理工作。
机构身份与应办事项记录
-/
def check_1710a407b6c0_27 : Rule :=
  ⟨"州、县人民政府及其相关部门", "支持环境卫生、物业服务、旅游行业、餐饮烹饪、家政服务、商业零售等行业协会制定行业自律规范，开展行业培训，共同参与和推进生活垃圾治理工作", .duty⟩
theorem rule_1710a407b6c0_27 (e : Evidence) :
    review check_1710a407b6c0_27 e = finding check_1710a407b6c0_27.role true ↔ e.sameCase = true ∧
    e.identity check_1710a407b6c0_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1710a407b6c0_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1710a407b6c0_27.office check_1710a407b6c0_27.remit = .yes :=
  seen_iff check_1710a407b6c0_27 e
example : tests check_1710a407b6c0_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
