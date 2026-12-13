import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第四十六条（节选）　城乡规划主管部门应当严格依法对城乡规划的实施情况进行监督检查，严格查处违反城乡规划行为，并将监督检查情况和处理结果依法及时公开，供公众查阅和监督。
机构身份与应办事项记录
-/
def check_65f26fa73389_46 : Rule :=
  ⟨"城乡规划主管部门", "严格依法对城乡规划的实施情况进行监督检查，严格查处违反城乡规划行为，并将监督检查情况和处理结果依法及时公开，供公众查阅和监督", .duty⟩
theorem rule_65f26fa73389_46 (e : Evidence) :
    review check_65f26fa73389_46 e = finding check_65f26fa73389_46.role true ↔ e.sameCase = true ∧
    e.identity check_65f26fa73389_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65f26fa73389_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65f26fa73389_46.office check_65f26fa73389_46.remit = .yes :=
  seen_iff check_65f26fa73389_46 e
example : tests check_65f26fa73389_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第八条（节选）　抚顺市志愿服务联合会负责对本市行政区域内的志愿者组织及其所属志愿者进行指导、监督，并组织、协调全市的志愿服务活动。
机构身份与职责记录
-/
def check_50f6d1ab0b4c_8 : Rule :=
  ⟨"抚顺市志愿服务联合会", "对本市行政区域内的志愿者组织及其所属志愿者进行指导、监督，并组织、协调全市的志愿服务活动", .responsible⟩
theorem rule_50f6d1ab0b4c_8 (e : Evidence) :
    review check_50f6d1ab0b4c_8 e = finding check_50f6d1ab0b4c_8.role true ↔ e.sameCase = true ∧
    e.identity check_50f6d1ab0b4c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_50f6d1ab0b4c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_50f6d1ab0b4c_8.office check_50f6d1ab0b4c_8.remit = .yes :=
  seen_iff check_50f6d1ab0b4c_8 e
example : tests check_50f6d1ab0b4c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第十七条（节选）　市、县（区）人民政府和有关部门应当采取多种方式开展“文明有礼学雷锋、全民共创文明城”主题活动，倡导广大市民做文明的践行者、促进者，推动形成学礼仪、懂礼仪、讲礼仪、传礼仪的社会风尚。
机构身份与应办事项记录
-/
def check_87b01219eacf_17 : Rule :=
  ⟨"市、县（区）人民政府和有关部门", "采取多种方式开展“文明有礼学雷锋、全民共创文明城”主题活动，倡导广大市民做文明的践行者、促进者，推动形成学礼仪、懂礼仪、讲礼仪、传礼仪的社会风尚", .duty⟩
theorem rule_87b01219eacf_17 (e : Evidence) :
    review check_87b01219eacf_17 e = finding check_87b01219eacf_17.role true ↔ e.sameCase = true ∧
    e.identity check_87b01219eacf_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_87b01219eacf_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_87b01219eacf_17.office check_87b01219eacf_17.remit = .yes :=
  seen_iff check_87b01219eacf_17 e
example : tests check_87b01219eacf_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第五条（节选）　市、县（区）、乡（镇）人民政府应当根据森林、林木、林地权属，组织相关部门、森林经营单位、森林经营者或者村民委员会等，依据各自职责建立相关护林组织，订立护林公约，组织群众护林，划定护林责任区，配备专职或者兼职护林员，落实管护责任制。
机构身份与应办事项记录
-/
def check_6de4a3562e15_5 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府", "根据森林、林木、林地权属，组织相关部门、森林经营单位、森林经营者或者村民委员会等，依据各自职责建立相关护林组织，订立护林公约，组织群众护林，划定护林责任区，配备专职或者兼职护林员，落实管护责任制", .duty⟩
theorem rule_6de4a3562e15_5 (e : Evidence) :
    review check_6de4a3562e15_5 e = finding check_6de4a3562e15_5.role true ↔ e.sameCase = true ∧
    e.identity check_6de4a3562e15_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6de4a3562e15_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6de4a3562e15_5.office check_6de4a3562e15_5.remit = .yes :=
  seen_iff check_6de4a3562e15_5 e
example : tests check_6de4a3562e15_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
