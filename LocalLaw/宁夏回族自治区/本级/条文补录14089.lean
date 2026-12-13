import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十二条（节选）　县级以上人民政府应当对用水权进行确权登记，推进用水权市场化交易，加强用水权交易监管，完善用水权制度体系。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_12 : Rule :=
  ⟨"县级以上人民政府", "对用水权进行确权登记，推进用水权市场化交易，加强用水权交易监管，完善用水权制度体系", .duty⟩
theorem rule_6c459d7cdb52_12 (e : Evidence) :
    review check_6c459d7cdb52_12 e = finding check_6c459d7cdb52_12.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_12.office check_6c459d7cdb52_12.remit = .yes :=
  seen_iff check_6c459d7cdb52_12 e
example : tests check_6c459d7cdb52_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十三条（节选）　县级以上人民政府水行政主管部门应当按照生活、农业、工业、服务业、生态等用水类型配置和管理水资源，加强水资源用途管理，提高水资源管理能力和利用效率。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_13 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "按照生活、农业、工业、服务业、生态等用水类型配置和管理水资源，加强水资源用途管理，提高水资源管理能力和利用效率", .duty⟩
theorem rule_6c459d7cdb52_13 (e : Evidence) :
    review check_6c459d7cdb52_13 e = finding check_6c459d7cdb52_13.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_13.office check_6c459d7cdb52_13.remit = .yes :=
  seen_iff check_6c459d7cdb52_13 e
example : tests check_6c459d7cdb52_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十四条（节选）　城市人民政府应当加快海绵城市建设，涵养水资源，修复城市水生态，增强城市蓄水、防涝能力。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_14 : Rule :=
  ⟨"城市人民政府", "加快海绵城市建设，涵养水资源，修复城市水生态，增强城市蓄水、防涝能力", .duty⟩
theorem rule_6c459d7cdb52_14 (e : Evidence) :
    review check_6c459d7cdb52_14 e = finding check_6c459d7cdb52_14.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_14.office check_6c459d7cdb52_14.remit = .yes :=
  seen_iff check_6c459d7cdb52_14 e
example : tests check_6c459d7cdb52_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十二条（节选）　县级以上人民政府应当严格控制农业灌溉面积增长，合理调整农业产业结构，优化农业产业布局，发展高效节水农业，推广节水栽培和灌溉技术，加强农业节水设施和用水计量设施建设，提高农业用水效率。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_22 : Rule :=
  ⟨"县级以上人民政府", "严格控制农业灌溉面积增长，合理调整农业产业结构，优化农业产业布局，发展高效节水农业，推广节水栽培和灌溉技术，加强农业节水设施和用水计量设施建设，提高农业用水效率", .duty⟩
theorem rule_6c459d7cdb52_22 (e : Evidence) :
    review check_6c459d7cdb52_22 e = finding check_6c459d7cdb52_22.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_22.office check_6c459d7cdb52_22.remit = .yes :=
  seen_iff check_6c459d7cdb52_22 e
example : tests check_6c459d7cdb52_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十三条（节选）　工业和服务业企业应当采用先进适用节水技术、工艺和设备，增加循环用水次数，提高水的重复利用率。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_23 : Rule :=
  ⟨"工业和服务业企业", "采用先进适用节水技术、工艺和设备，增加循环用水次数，提高水的重复利用率", .duty⟩
theorem rule_6c459d7cdb52_23 (e : Evidence) :
    review check_6c459d7cdb52_23 e = finding check_6c459d7cdb52_23.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_23.office check_6c459d7cdb52_23.remit = .yes :=
  seen_iff check_6c459d7cdb52_23 e
example : tests check_6c459d7cdb52_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十四条（节选）　各级人民政府及有关部门应当推广节水工艺和节水设备、产品，组织开展节水技术研究和指导，培育和发展节水产业。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_24 : Rule :=
  ⟨"各级人民政府及有关部门", "推广节水工艺和节水设备、产品，组织开展节水技术研究和指导，培育和发展节水产业", .duty⟩
theorem rule_6c459d7cdb52_24 (e : Evidence) :
    review check_6c459d7cdb52_24 e = finding check_6c459d7cdb52_24.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_24.office check_6c459d7cdb52_24.remit = .yes :=
  seen_iff check_6c459d7cdb52_24 e
example : tests check_6c459d7cdb52_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十五条（节选）　供水单位应当加强公共供水设施、设备、管网的维护管理，防止跑、冒、滴、漏等浪费现象。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_25 : Rule :=
  ⟨"供水单位", "加强公共供水设施、设备、管网的维护管理，防止跑、冒、滴、漏等浪费现象", .duty⟩
theorem rule_6c459d7cdb52_25 (e : Evidence) :
    review check_6c459d7cdb52_25 e = finding check_6c459d7cdb52_25.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_25.office check_6c459d7cdb52_25.remit = .yes :=
  seen_iff check_6c459d7cdb52_25 e
example : tests check_6c459d7cdb52_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十九条（节选）　县级以上人民政府应当加强饮用水水源保护区、重要生态保护区、水源涵养区、河湖源头区及河湖岸线的保护，开展污染预防和治理，推进生态脆弱河流和地区水生态修复工程建设，建立生态修复维护管理长效机制。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_29 : Rule :=
  ⟨"县级以上人民政府", "加强饮用水水源保护区、重要生态保护区、水源涵养区、河湖源头区及河湖岸线的保护，开展污染预防和治理，推进生态脆弱河流和地区水生态修复工程建设，建立生态修复维护管理长效机制", .duty⟩
theorem rule_6c459d7cdb52_29 (e : Evidence) :
    review check_6c459d7cdb52_29 e = finding check_6c459d7cdb52_29.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_29.office check_6c459d7cdb52_29.remit = .yes :=
  seen_iff check_6c459d7cdb52_29 e
example : tests check_6c459d7cdb52_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十六条（节选）　县级以上人民政府水行政主管部门应当对水资源工程、取水单位和个人加强监督检查。
机构身份与应办事项记录
-/
def check_6c459d7cdb52_36 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "对水资源工程、取水单位和个人加强监督检查", .duty⟩
theorem rule_6c459d7cdb52_36 (e : Evidence) :
    review check_6c459d7cdb52_36 e = finding check_6c459d7cdb52_36.role true ↔ e.sameCase = true ∧
    e.identity check_6c459d7cdb52_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c459d7cdb52_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c459d7cdb52_36.office check_6c459d7cdb52_36.remit = .yes :=
  seen_iff check_6c459d7cdb52_36 e
example : tests check_6c459d7cdb52_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第四条（节选）　县级以上人民政府相关部门应当按照各自职责，依法做好污染物排放监督管理工作。
机构身份与应办事项记录
-/
def check_bed5e5192b3f_4 : Rule :=
  ⟨"县级以上人民政府相关部门", "按照各自职责，依法做好污染物排放监督管理工作", .duty⟩
theorem rule_bed5e5192b3f_4 (e : Evidence) :
    review check_bed5e5192b3f_4 e = finding check_bed5e5192b3f_4.role true ↔ e.sameCase = true ∧
    e.identity check_bed5e5192b3f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed5e5192b3f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed5e5192b3f_4.office check_bed5e5192b3f_4.remit = .yes :=
  seen_iff check_bed5e5192b3f_4 e
example : tests check_bed5e5192b3f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第五条（节选）　县级以上人民政府应当加大生态环境保护、防治污染的资金投入，制定并组织实施有利于减少污染物排放的政策和激励措施。
机构身份与应办事项记录
-/
def check_bed5e5192b3f_5 : Rule :=
  ⟨"县级以上人民政府", "加大生态环境保护、防治污染的资金投入，制定并组织实施有利于减少污染物排放的政策和激励措施", .duty⟩
theorem rule_bed5e5192b3f_5 (e : Evidence) :
    review check_bed5e5192b3f_5 e = finding check_bed5e5192b3f_5.role true ↔ e.sameCase = true ∧
    e.identity check_bed5e5192b3f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed5e5192b3f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed5e5192b3f_5.office check_bed5e5192b3f_5.remit = .yes :=
  seen_iff check_bed5e5192b3f_5 e
example : tests check_bed5e5192b3f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第八条（节选）　设区的市、县（市）人民政府应当按照上一级人民政府制定的重点污染物排放总量控制指标和分解落实方案，制定本行政区域内的重点污染物排放总量控制指标、年度计划、控制措施，并将重点污染物排放总量控制指标分解落实到企业事业单位和其他生产经营者。
机构身份与应办事项记录
-/
def check_bed5e5192b3f_8 : Rule :=
  ⟨"设区的市、县（市）人民政府", "按照上一级人民政府制定的重点污染物排放总量控制指标和分解落实方案，制定本行政区域内的重点污染物排放总量控制指标、年度计划、控制措施，并将重点污染物排放总量控制指标分解落实到企业事业单位和其他生产经营者", .duty⟩
theorem rule_bed5e5192b3f_8 (e : Evidence) :
    review check_bed5e5192b3f_8 e = finding check_bed5e5192b3f_8.role true ↔ e.sameCase = true ∧
    e.identity check_bed5e5192b3f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed5e5192b3f_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed5e5192b3f_8.office check_bed5e5192b3f_8.remit = .yes :=
  seen_iff check_bed5e5192b3f_8 e
example : tests check_bed5e5192b3f_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第十条（节选）　企业事业单位和其他生产经营者应当向其生产经营场所所在地设区的市人民政府生态环境主管部门（以下称审批部门）申请取得排污许可证。
机构身份与应办事项记录
-/
def check_bed5e5192b3f_10 : Rule :=
  ⟨"企业事业单位和其他生产经营者", "向其生产经营场所所在地设区的市人民政府生态环境主管部门（以下称审批部门）申请取得排污许可证", .duty⟩
theorem rule_bed5e5192b3f_10 (e : Evidence) :
    review check_bed5e5192b3f_10 e = finding check_bed5e5192b3f_10.role true ↔ e.sameCase = true ∧
    e.identity check_bed5e5192b3f_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed5e5192b3f_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed5e5192b3f_10.office check_bed5e5192b3f_10.remit = .yes :=
  seen_iff check_bed5e5192b3f_10 e
example : tests check_bed5e5192b3f_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第十三条（节选）　审批部门应当通过全国排污许可证管理信息平台生成统一的排污许可证编号。
机构身份与应办事项记录
-/
def check_bed5e5192b3f_13 : Rule :=
  ⟨"审批部门", "通过全国排污许可证管理信息平台生成统一的排污许可证编号", .duty⟩
theorem rule_bed5e5192b3f_13 (e : Evidence) :
    review check_bed5e5192b3f_13 e = finding check_bed5e5192b3f_13.role true ↔ e.sameCase = true ∧
    e.identity check_bed5e5192b3f_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed5e5192b3f_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed5e5192b3f_13.office check_bed5e5192b3f_13.remit = .yes :=
  seen_iff check_bed5e5192b3f_13 e
example : tests check_bed5e5192b3f_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十三条（节选）　县级以上人民政府应当将重点污染物排放总量控制指标纳入生态环境保护目标责任制和考核评价体系。
机构身份与应办事项记录
-/
def check_bed5e5192b3f_23 : Rule :=
  ⟨"县级以上人民政府", "将重点污染物排放总量控制指标纳入生态环境保护目标责任制和考核评价体系", .duty⟩
theorem rule_bed5e5192b3f_23 (e : Evidence) :
    review check_bed5e5192b3f_23 e = finding check_bed5e5192b3f_23.role true ↔ e.sameCase = true ∧
    e.identity check_bed5e5192b3f_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed5e5192b3f_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed5e5192b3f_23.office check_bed5e5192b3f_23.remit = .yes :=
  seen_iff check_bed5e5192b3f_23 e
example : tests check_bed5e5192b3f_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第四条（节选）　县级以上人民政府应当建立河湖管理保护资金保障机制，将河湖管理保护经费纳入财政预算。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_4 : Rule :=
  ⟨"县级以上人民政府", "建立河湖管理保护资金保障机制，将河湖管理保护经费纳入财政预算", .duty⟩
theorem rule_2bc87f90eaa3_4 (e : Evidence) :
    review check_2bc87f90eaa3_4 e = finding check_2bc87f90eaa3_4.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_4.office check_2bc87f90eaa3_4.remit = .yes :=
  seen_iff check_2bc87f90eaa3_4 e
example : tests check_2bc87f90eaa3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第五条（节选）　各级人民政府负责本行政区域河湖管理保护工作。
机构身份与职责记录
-/
def check_2bc87f90eaa3_5 : Rule :=
  ⟨"各级人民政府", "本行政区域河湖管理保护工作", .responsible⟩
theorem rule_2bc87f90eaa3_5 (e : Evidence) :
    review check_2bc87f90eaa3_5 e = finding check_2bc87f90eaa3_5.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_5.office check_2bc87f90eaa3_5.remit = .yes :=
  seen_iff check_2bc87f90eaa3_5 e
example : tests check_2bc87f90eaa3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第六条（节选）　各级人民政府应当加强河湖管理保护的宣传教育，引导全社会树立爱水、惜水、护水意识和保护生态环境理念，自觉遵守河湖管理保护的法律法规。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_6 : Rule :=
  ⟨"各级人民政府", "加强河湖管理保护的宣传教育，引导全社会树立爱水、惜水、护水意识和保护生态环境理念，自觉遵守河湖管理保护的法律法规", .duty⟩
theorem rule_2bc87f90eaa3_6 (e : Evidence) :
    review check_2bc87f90eaa3_6 e = finding check_2bc87f90eaa3_6.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_6.office check_2bc87f90eaa3_6.remit = .yes :=
  seen_iff check_2bc87f90eaa3_6 e
example : tests check_2bc87f90eaa3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十二条（节选）　河湖所在地人民政府水行政主管部门应当按照管理权限对河湖取水、用水和排水实行全过程管理，控制取水总量，维持河湖生态用水和合理水位。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_12 : Rule :=
  ⟨"河湖所在地人民政府水行政主管部门", "按照管理权限对河湖取水、用水和排水实行全过程管理，控制取水总量，维持河湖生态用水和合理水位", .duty⟩
theorem rule_2bc87f90eaa3_12 (e : Evidence) :
    review check_2bc87f90eaa3_12 e = finding check_2bc87f90eaa3_12.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_12.office check_2bc87f90eaa3_12.remit = .yes :=
  seen_iff check_2bc87f90eaa3_12 e
example : tests check_2bc87f90eaa3_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十四条（节选）　设区的市、县（市、区）人民政府应当依据土地利用总体规划和自治区有关规定，合理划分湖泊保护区、保留区、控制利用区、可开发利用区，并明确分区管理保护要求，严格控制开发利用强度。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_14 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "依据土地利用总体规划和自治区有关规定，合理划分湖泊保护区、保留区、控制利用区、可开发利用区，并明确分区管理保护要求，严格控制开发利用强度", .duty⟩
theorem rule_2bc87f90eaa3_14 (e : Evidence) :
    review check_2bc87f90eaa3_14 e = finding check_2bc87f90eaa3_14.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_14.office check_2bc87f90eaa3_14.remit = .yes :=
  seen_iff check_2bc87f90eaa3_14 e
example : tests check_2bc87f90eaa3_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十五条（节选）　县级以上人民政府应当统筹水上、岸上污染治理，严格管控入河湖排污口设置。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_15 : Rule :=
  ⟨"县级以上人民政府", "统筹水上、岸上污染治理，严格管控入河湖排污口设置", .duty⟩
theorem rule_2bc87f90eaa3_15 (e : Evidence) :
    review check_2bc87f90eaa3_15 e = finding check_2bc87f90eaa3_15.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_15.office check_2bc87f90eaa3_15.remit = .yes :=
  seen_iff check_2bc87f90eaa3_15 e
example : tests check_2bc87f90eaa3_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十六条（节选）　县级以上人民政府应当根据河湖生态环境功能需要，开展河湖生态修复和保护，退耕还林还草、退田还湖还湿、退渔还湖，恢复河湖水系自然连通。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_16 : Rule :=
  ⟨"县级以上人民政府", "根据河湖生态环境功能需要，开展河湖生态修复和保护，退耕还林还草、退田还湖还湿、退渔还湖，恢复河湖水系自然连通", .duty⟩
theorem rule_2bc87f90eaa3_16 (e : Evidence) :
    review check_2bc87f90eaa3_16 e = finding check_2bc87f90eaa3_16.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_16.office check_2bc87f90eaa3_16.remit = .yes :=
  seen_iff check_2bc87f90eaa3_16 e
example : tests check_2bc87f90eaa3_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二十一条（节选）　设区的市、县（市、区）人民政府确定的河湖管理保护监管机构应当履行河湖日常监管巡查职责，定期向本级人民政府报告动态监管情况。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_21 : Rule :=
  ⟨"设区的市、县（市、区）人民政府确定的河湖管理保护监管机构", "履行河湖日常监管巡查职责，定期向本级人民政府报告动态监管情况", .duty⟩
theorem rule_2bc87f90eaa3_21 (e : Evidence) :
    review check_2bc87f90eaa3_21 e = finding check_2bc87f90eaa3_21.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_21.office check_2bc87f90eaa3_21.remit = .yes :=
  seen_iff check_2bc87f90eaa3_21 e
example : tests check_2bc87f90eaa3_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二十二条（节选）　上级人民政府应当对下级人民政府履行河湖管理保护职责的情况进行督导检查，对目标任务完成情况进行考核奖惩。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_22 : Rule :=
  ⟨"上级人民政府", "对下级人民政府履行河湖管理保护职责的情况进行督导检查，对目标任务完成情况进行考核奖惩", .duty⟩
theorem rule_2bc87f90eaa3_22 (e : Evidence) :
    review check_2bc87f90eaa3_22 e = finding check_2bc87f90eaa3_22.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_22.office check_2bc87f90eaa3_22.remit = .yes :=
  seen_iff check_2bc87f90eaa3_22 e
example : tests check_2bc87f90eaa3_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二十三条（节选）　县级以上人民政府应当加强河湖保护信息化建设，鼓励开展河湖保护研究，推广应用河湖保护先进技术和设施设备，提高河湖保护精细化、智能化水平。
机构身份与应办事项记录
-/
def check_2bc87f90eaa3_23 : Rule :=
  ⟨"县级以上人民政府", "加强河湖保护信息化建设，鼓励开展河湖保护研究，推广应用河湖保护先进技术和设施设备，提高河湖保护精细化、智能化水平", .duty⟩
theorem rule_2bc87f90eaa3_23 (e : Evidence) :
    review check_2bc87f90eaa3_23 e = finding check_2bc87f90eaa3_23.role true ↔ e.sameCase = true ∧
    e.identity check_2bc87f90eaa3_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bc87f90eaa3_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bc87f90eaa3_23.office check_2bc87f90eaa3_23.remit = .yes :=
  seen_iff check_2bc87f90eaa3_23 e
example : tests check_2bc87f90eaa3_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第六条（节选）　县级以上人民政府司法行政部门应当设立法律援助机构，配备与工作任务相适应的工作人员。
机构身份与应办事项记录
-/
def check_35eb53f3edd1_6 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "设立法律援助机构，配备与工作任务相适应的工作人员", .duty⟩
theorem rule_35eb53f3edd1_6 (e : Evidence) :
    review check_35eb53f3edd1_6 e = finding check_35eb53f3edd1_6.role true ↔ e.sameCase = true ∧
    e.identity check_35eb53f3edd1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35eb53f3edd1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35eb53f3edd1_6.office check_35eb53f3edd1_6.remit = .yes :=
  seen_iff check_35eb53f3edd1_6 e
example : tests check_35eb53f3edd1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体和其他组织应当支持、配合法律援助机构和法律援助人员开展法律援助。
机构身份与应办事项记录
-/
def check_35eb53f3edd1_7 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织", "支持、配合法律援助机构和法律援助人员开展法律援助", .duty⟩
theorem rule_35eb53f3edd1_7 (e : Evidence) :
    review check_35eb53f3edd1_7 e = finding check_35eb53f3edd1_7.role true ↔ e.sameCase = true ∧
    e.identity check_35eb53f3edd1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35eb53f3edd1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35eb53f3edd1_7.office check_35eb53f3edd1_7.remit = .yes :=
  seen_iff check_35eb53f3edd1_7 e
example : tests check_35eb53f3edd1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第十九条（节选）　法律援助机构应当将法律援助的事项、条件、程序、期限以及申请材料目录和申请示范文本等在办公场所公示。
机构身份与应办事项记录
-/
def check_35eb53f3edd1_19 : Rule :=
  ⟨"法律援助机构", "将法律援助的事项、条件、程序、期限以及申请材料目录和申请示范文本等在办公场所公示", .duty⟩
theorem rule_35eb53f3edd1_19 (e : Evidence) :
    review check_35eb53f3edd1_19 e = finding check_35eb53f3edd1_19.role true ↔ e.sameCase = true ∧
    e.identity check_35eb53f3edd1_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35eb53f3edd1_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35eb53f3edd1_19.office check_35eb53f3edd1_19.remit = .yes :=
  seen_iff check_35eb53f3edd1_19 e
example : tests check_35eb53f3edd1_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十一条（节选）　法律援助机构应当设立法律服务热线电话、网上受理等工作平台，建立法律援助案件异地协作机制，为受援人提供便捷法律服务。
机构身份与应办事项记录
-/
def check_35eb53f3edd1_21 : Rule :=
  ⟨"法律援助机构", "设立法律服务热线电话、网上受理等工作平台，建立法律援助案件异地协作机制，为受援人提供便捷法律服务", .duty⟩
theorem rule_35eb53f3edd1_21 (e : Evidence) :
    review check_35eb53f3edd1_21 e = finding check_35eb53f3edd1_21.role true ↔ e.sameCase = true ∧
    e.identity check_35eb53f3edd1_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35eb53f3edd1_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35eb53f3edd1_21.office check_35eb53f3edd1_21.remit = .yes :=
  seen_iff check_35eb53f3edd1_21 e
example : tests check_35eb53f3edd1_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十七条（节选）　公证机构、司法鉴定机构应当对受援人减收或者免收公证费、鉴定费。
机构身份与应办事项记录
-/
def check_35eb53f3edd1_27 : Rule :=
  ⟨"公证机构、司法鉴定机构", "对受援人减收或者免收公证费、鉴定费", .duty⟩
theorem rule_35eb53f3edd1_27 (e : Evidence) :
    review check_35eb53f3edd1_27 e = finding check_35eb53f3edd1_27.role true ↔ e.sameCase = true ∧
    e.identity check_35eb53f3edd1_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35eb53f3edd1_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35eb53f3edd1_27.office check_35eb53f3edd1_27.remit = .yes :=
  seen_iff check_35eb53f3edd1_27 e
example : tests check_35eb53f3edd1_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三十条（节选）　司法行政部门应当加强对法律援助服务的监督，建立服务质量考核机制。
机构身份与应办事项记录
-/
def check_35eb53f3edd1_30 : Rule :=
  ⟨"司法行政部门", "加强对法律援助服务的监督，建立服务质量考核机制", .duty⟩
theorem rule_35eb53f3edd1_30 (e : Evidence) :
    review check_35eb53f3edd1_30 e = finding check_35eb53f3edd1_30.role true ↔ e.sameCase = true ∧
    e.identity check_35eb53f3edd1_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35eb53f3edd1_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35eb53f3edd1_30.office check_35eb53f3edd1_30.remit = .yes :=
  seen_iff check_35eb53f3edd1_30 e
example : tests check_35eb53f3edd1_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第六条（节选）　县级以上人民政府负责本行政区域内法治宣传教育工作的统一规划，并组织实施。
机构身份与职责记录
-/
def check_66198c7e8493_6 : Rule :=
  ⟨"县级以上人民政府", "本行政区域内法治宣传教育工作的统一规划，并组织实施", .responsible⟩
theorem rule_66198c7e8493_6 (e : Evidence) :
    review check_66198c7e8493_6 e = finding check_66198c7e8493_6.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_6.office check_66198c7e8493_6.remit = .yes :=
  seen_iff check_66198c7e8493_6 e
example : tests check_66198c7e8493_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十一条（节选）　居民委员会、村民委员会应当采取多种形式，开展经常性的法治宣传教育工作。
机构身份与应办事项记录
-/
def check_66198c7e8493_21 : Rule :=
  ⟨"居民委员会、村民委员会", "采取多种形式，开展经常性的法治宣传教育工作", .duty⟩
theorem rule_66198c7e8493_21 (e : Evidence) :
    review check_66198c7e8493_21 e = finding check_66198c7e8493_21.role true ↔ e.sameCase = true ∧
    e.identity check_66198c7e8493_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66198c7e8493_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66198c7e8493_21.office check_66198c7e8493_21.remit = .yes :=
  seen_iff check_66198c7e8493_21 e
example : tests check_66198c7e8493_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十三条（节选）　县级以上人民政府应当采取有效措施加强测量标志的保护工作。
机构身份与应办事项记录
-/
def check_2ddb56b6a1aa_33 : Rule :=
  ⟨"县级以上人民政府", "采取有效措施加强测量标志的保护工作", .duty⟩
theorem rule_2ddb56b6a1aa_33 (e : Evidence) :
    review check_2ddb56b6a1aa_33 e = finding check_2ddb56b6a1aa_33.role true ↔ e.sameCase = true ∧
    e.identity check_2ddb56b6a1aa_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ddb56b6a1aa_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ddb56b6a1aa_33.office check_2ddb56b6a1aa_33.remit = .yes :=
  seen_iff check_2ddb56b6a1aa_33 e
example : tests check_2ddb56b6a1aa_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十一条（节选）　民族事务工作部门应当自受理申请之日起二十日内，向符合条件的申请人核发《清真食品准营证》。
机构身份与应办事项记录
-/
def check_90ce0cc03161_11 : Rule :=
  ⟨"民族事务工作部门", "自受理申请之日起二十日内，向符合条件的申请人核发《清真食品准营证》", .duty⟩
theorem rule_90ce0cc03161_11 (e : Evidence) :
    review check_90ce0cc03161_11 e = finding check_90ce0cc03161_11.role true ↔ e.sameCase = true ∧
    e.identity check_90ce0cc03161_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_90ce0cc03161_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_90ce0cc03161_11.office check_90ce0cc03161_11.remit = .yes :=
  seen_iff check_90ce0cc03161_11 e
example : tests check_90ce0cc03161_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十五条（节选）　民族事务、市场监督管理部门应当及时互相通报生产、经营清真食品的企业和个体工商户申领《清真食品准营证》和营业执照及违反本条例行为的情况。
机构身份与应办事项记录
-/
def check_90ce0cc03161_25 : Rule :=
  ⟨"民族事务、市场监督管理部门", "及时互相通报生产、经营清真食品的企业和个体工商户申领《清真食品准营证》和营业执照及违反本条例行为的情况", .duty⟩
theorem rule_90ce0cc03161_25 (e : Evidence) :
    review check_90ce0cc03161_25 e = finding check_90ce0cc03161_25.role true ↔ e.sameCase = true ∧
    e.identity check_90ce0cc03161_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_90ce0cc03161_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_90ce0cc03161_25.office check_90ce0cc03161_25.remit = .yes :=
  seen_iff check_90ce0cc03161_25 e
example : tests check_90ce0cc03161_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十六条（节选）　民族事务、市场监督管理部门应当依照本条例规定的职责，对生产、经营清真食品的活动进行监督检查，及时查处违反本条例的行为。
机构身份与应办事项记录
-/
def check_90ce0cc03161_26 : Rule :=
  ⟨"民族事务、市场监督管理部门", "依照本条例规定的职责，对生产、经营清真食品的活动进行监督检查，及时查处违反本条例的行为", .duty⟩
theorem rule_90ce0cc03161_26 (e : Evidence) :
    review check_90ce0cc03161_26 e = finding check_90ce0cc03161_26.role true ↔ e.sameCase = true ∧
    e.identity check_90ce0cc03161_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_90ce0cc03161_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_90ce0cc03161_26.office check_90ce0cc03161_26.remit = .yes :=
  seen_iff check_90ce0cc03161_26 e
example : tests check_90ce0cc03161_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十九条（节选）　民族事务、市场监督管理部门应当指导商场、超市、市场开办者，合理安排清真食品生产、经营专区、专柜、集市贸易经营场地的清真食品摊点。
机构身份与应办事项记录
-/
def check_90ce0cc03161_29 : Rule :=
  ⟨"民族事务、市场监督管理部门", "指导商场、超市、市场开办者，合理安排清真食品生产、经营专区、专柜、集市贸易经营场地的清真食品摊点", .duty⟩
theorem rule_90ce0cc03161_29 (e : Evidence) :
    review check_90ce0cc03161_29 e = finding check_90ce0cc03161_29.role true ↔ e.sameCase = true ∧
    e.identity check_90ce0cc03161_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_90ce0cc03161_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_90ce0cc03161_29.office check_90ce0cc03161_29.remit = .yes :=
  seen_iff check_90ce0cc03161_29 e
example : tests check_90ce0cc03161_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第五条（节选）　县级以上人民政府林业草原主管部门负责本行政区域内湿地资源及其开发利用的监督管理、湿地生态保护修复等工作。
机构身份与职责记录
-/
def check_d54ad78be947_5 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "本行政区域内湿地资源及其开发利用的监督管理、湿地生态保护修复等工作", .responsible⟩
theorem rule_d54ad78be947_5 (e : Evidence) :
    review check_d54ad78be947_5 e = finding check_d54ad78be947_5.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_5.office check_d54ad78be947_5.remit = .yes :=
  seen_iff check_d54ad78be947_5 e
example : tests check_d54ad78be947_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第七条（节选）　县级以上人民政府应当建立湿地保护目标责任制，将湿地面积总量管控目标等指标纳入生态文明考核内容。
机构身份与应办事项记录
-/
def check_d54ad78be947_7 : Rule :=
  ⟨"县级以上人民政府", "建立湿地保护目标责任制，将湿地面积总量管控目标等指标纳入生态文明考核内容", .duty⟩
theorem rule_d54ad78be947_7 (e : Evidence) :
    review check_d54ad78be947_7 e = finding check_d54ad78be947_7.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_7.office check_d54ad78be947_7.remit = .yes :=
  seen_iff check_d54ad78be947_7 e
example : tests check_d54ad78be947_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第九条（节选）　县级以上人民政府及其林业草原主管部门应当鼓励和支持公民、法人以及其他组织，以志愿服务、捐赠等形式参与湿地保护，推广应用湿地保护先进技术。
机构身份与应办事项记录
-/
def check_d54ad78be947_9 : Rule :=
  ⟨"县级以上人民政府及其林业草原主管部门", "鼓励和支持公民、法人以及其他组织，以志愿服务、捐赠等形式参与湿地保护，推广应用湿地保护先进技术", .duty⟩
theorem rule_d54ad78be947_9 (e : Evidence) :
    review check_d54ad78be947_9 e = finding check_d54ad78be947_9.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_9.office check_d54ad78be947_9.remit = .yes :=
  seen_iff check_d54ad78be947_9 e
example : tests check_d54ad78be947_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十二条（节选）　县级以上人民政府林业草原主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划和生态环境保护规划编制本行政区域内的湿地保护规划，报本级人民政府批准后组织实施。
机构身份与应办事项记录
-/
def check_d54ad78be947_12 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "会同有关部门，依据国民经济和社会发展规划、国土空间规划和生态环境保护规划编制本行政区域内的湿地保护规划，报本级人民政府批准后组织实施", .duty⟩
theorem rule_d54ad78be947_12 (e : Evidence) :
    review check_d54ad78be947_12 e = finding check_d54ad78be947_12.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_12.office check_d54ad78be947_12.remit = .yes :=
  seen_iff check_d54ad78be947_12 e
example : tests check_d54ad78be947_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十五条（节选）　县级以上人民政府林业草原主管部门应当建立湿地资源管理档案，对湿地资源保护、管理进行分析和评价，定期发布湿地资源状况公报。
机构身份与应办事项记录
-/
def check_d54ad78be947_15 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "建立湿地资源管理档案，对湿地资源保护、管理进行分析和评价，定期发布湿地资源状况公报", .duty⟩
theorem rule_d54ad78be947_15 (e : Evidence) :
    review check_d54ad78be947_15 e = finding check_d54ad78be947_15.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_15.office check_d54ad78be947_15.remit = .yes :=
  seen_iff check_d54ad78be947_15 e
example : tests check_d54ad78be947_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十二条（节选）　县级以上人民政府应当加强湿地修复工作，坚持自然恢复为主、自然恢复和人工修复相结合的原则，恢复湿地面积，提高湿地生态系统质量。
机构身份与应办事项记录
-/
def check_d54ad78be947_22 : Rule :=
  ⟨"县级以上人民政府", "加强湿地修复工作，坚持自然恢复为主、自然恢复和人工修复相结合的原则，恢复湿地面积，提高湿地生态系统质量", .duty⟩
theorem rule_d54ad78be947_22 (e : Evidence) :
    review check_d54ad78be947_22 e = finding check_d54ad78be947_22.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_22.office check_d54ad78be947_22.remit = .yes :=
  seen_iff check_d54ad78be947_22 e
example : tests check_d54ad78be947_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十三条（节选）　县级以上人民政府应当科学论证，依法对具备恢复条件的原有湿地、退化湿地、盐碱化湿地等，因地制宜采取措施恢复湿地生态功能。
机构身份与应办事项记录
-/
def check_d54ad78be947_23 : Rule :=
  ⟨"县级以上人民政府", "科学论证，依法对具备恢复条件的原有湿地、退化湿地、盐碱化湿地等，因地制宜采取措施恢复湿地生态功能", .duty⟩
theorem rule_d54ad78be947_23 (e : Evidence) :
    review check_d54ad78be947_23 e = finding check_d54ad78be947_23.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_23.office check_d54ad78be947_23.remit = .yes :=
  seen_iff check_d54ad78be947_23 e
example : tests check_d54ad78be947_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十四条（节选）　县级以上人民政府应当采取措施保护湿地水资源。
机构身份与应办事项记录
-/
def check_d54ad78be947_24 : Rule :=
  ⟨"县级以上人民政府", "采取措施保护湿地水资源", .duty⟩
theorem rule_d54ad78be947_24 (e : Evidence) :
    review check_d54ad78be947_24 e = finding check_d54ad78be947_24.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_24.office check_d54ad78be947_24.remit = .yes :=
  seen_iff check_d54ad78be947_24 e
example : tests check_d54ad78be947_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十六条（节选）　县级以上人民政府林业草原主管部门应当会同有关部门开展湿地保护执法活动，对破坏湿地的违法行为依法予以处理。
机构身份与应办事项记录
-/
def check_d54ad78be947_26 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "会同有关部门开展湿地保护执法活动，对破坏湿地的违法行为依法予以处理", .duty⟩
theorem rule_d54ad78be947_26 (e : Evidence) :
    review check_d54ad78be947_26 e = finding check_d54ad78be947_26.role true ↔ e.sameCase = true ∧
    e.identity check_d54ad78be947_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d54ad78be947_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d54ad78be947_26.office check_d54ad78be947_26.remit = .yes :=
  seen_iff check_d54ad78be947_26 e
example : tests check_d54ad78be947_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四条（节选）　县级以上人民政府应当加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，明确相关管理部门职责分工，建立燃气工作监督管理和协调机制，研究解决燃气工作中的重大问题，对有关部门和下级人民政府履行燃气管理职责进行监督检查。
机构身份与应办事项记录
-/
def check_31dd8a21a374_4 : Rule :=
  ⟨"县级以上人民政府", "加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，明确相关管理部门职责分工，建立燃气工作监督管理和协调机制，研究解决燃气工作中的重大问题，对有关部门和下级人民政府履行燃气管理职责进行监督检查", .duty⟩
theorem rule_31dd8a21a374_4 (e : Evidence) :
    review check_31dd8a21a374_4 e = finding check_31dd8a21a374_4.role true ↔ e.sameCase = true ∧
    e.identity check_31dd8a21a374_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31dd8a21a374_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31dd8a21a374_4.office check_31dd8a21a374_4.remit = .yes :=
  seen_iff check_31dd8a21a374_4 e
example : tests check_31dd8a21a374_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第八条（节选）　各级人民政府及有关部门应当加强燃气法律、法规和安全知识的宣传，将燃气安全知识纳入学校安全教育内容，提高全民燃气安全意识。
机构身份与应办事项记录
-/
def check_31dd8a21a374_8 : Rule :=
  ⟨"各级人民政府及有关部门", "加强燃气法律、法规和安全知识的宣传，将燃气安全知识纳入学校安全教育内容，提高全民燃气安全意识", .duty⟩
theorem rule_31dd8a21a374_8 (e : Evidence) :
    review check_31dd8a21a374_8 e = finding check_31dd8a21a374_8.role true ↔ e.sameCase = true ∧
    e.identity check_31dd8a21a374_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31dd8a21a374_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31dd8a21a374_8.office check_31dd8a21a374_8.remit = .yes :=
  seen_iff check_31dd8a21a374_8 e
example : tests check_31dd8a21a374_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十条（节选）　县级以上人民政府应当统筹城乡燃气发展，加大对城乡燃气设施建设的投入，鼓励社会资金投资建设城乡燃气设施，推动管道燃气向有条件的农村地区延伸。
机构身份与应办事项记录
-/
def check_31dd8a21a374_10 : Rule :=
  ⟨"县级以上人民政府", "统筹城乡燃气发展，加大对城乡燃气设施建设的投入，鼓励社会资金投资建设城乡燃气设施，推动管道燃气向有条件的农村地区延伸", .duty⟩
theorem rule_31dd8a21a374_10 (e : Evidence) :
    review check_31dd8a21a374_10 e = finding check_31dd8a21a374_10.role true ↔ e.sameCase = true ∧
    e.identity check_31dd8a21a374_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31dd8a21a374_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31dd8a21a374_10.office check_31dd8a21a374_10.remit = .yes :=
  seen_iff check_31dd8a21a374_10 e
example : tests check_31dd8a21a374_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十七条（节选）　燃气经营企业应当向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气。
机构身份与应办事项记录
-/
def check_31dd8a21a374_17 : Rule :=
  ⟨"燃气经营企业", "向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气", .duty⟩
theorem rule_31dd8a21a374_17 (e : Evidence) :
    review check_31dd8a21a374_17 e = finding check_31dd8a21a374_17.role true ↔ e.sameCase = true ∧
    e.identity check_31dd8a21a374_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31dd8a21a374_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31dd8a21a374_17.office check_31dd8a21a374_17.remit = .yes :=
  seen_iff check_31dd8a21a374_17 e
example : tests check_31dd8a21a374_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十六条（节选）　燃气经营企业应当与具备安全用气条件的燃气用户签订供用气合同，告知燃气用户安全用气规则，明确双方权利义务。
机构身份与应办事项记录
-/
def check_31dd8a21a374_26 : Rule :=
  ⟨"燃气经营企业", "与具备安全用气条件的燃气用户签订供用气合同，告知燃气用户安全用气规则，明确双方权利义务", .duty⟩
theorem rule_31dd8a21a374_26 (e : Evidence) :
    review check_31dd8a21a374_26 e = finding check_31dd8a21a374_26.role true ↔ e.sameCase = true ∧
    e.identity check_31dd8a21a374_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31dd8a21a374_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31dd8a21a374_26.office check_31dd8a21a374_26.remit = .yes :=
  seen_iff check_31dd8a21a374_26 e
example : tests check_31dd8a21a374_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十八条（节选）　燃气经营企业应当对经营服务进行全过程信息管理，汇集燃气经营服务数据并实时上传。
机构身份与应办事项记录
-/
def check_31dd8a21a374_48 : Rule :=
  ⟨"燃气经营企业", "对经营服务进行全过程信息管理，汇集燃气经营服务数据并实时上传", .duty⟩
theorem rule_31dd8a21a374_48 (e : Evidence) :
    review check_31dd8a21a374_48 e = finding check_31dd8a21a374_48.role true ↔ e.sameCase = true ∧
    e.identity check_31dd8a21a374_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31dd8a21a374_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31dd8a21a374_48.office check_31dd8a21a374_48.remit = .yes :=
  seen_iff check_31dd8a21a374_48 e
example : tests check_31dd8a21a374_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十九条（节选）　县级以上人民政府燃气管理部门应当建立健全燃气经营企业信用评价体系，开展信用信息采集、评价、确定、发布和应用等工作，对燃气经营企业实行守信激励、失信惩戒。
机构身份与应办事项记录
-/
def check_31dd8a21a374_49 : Rule :=
  ⟨"县级以上人民政府燃气管理部门", "建立健全燃气经营企业信用评价体系，开展信用信息采集、评价、确定、发布和应用等工作，对燃气经营企业实行守信激励、失信惩戒", .duty⟩
theorem rule_31dd8a21a374_49 (e : Evidence) :
    review check_31dd8a21a374_49 e = finding check_31dd8a21a374_49.role true ↔ e.sameCase = true ∧
    e.identity check_31dd8a21a374_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31dd8a21a374_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31dd8a21a374_49.office check_31dd8a21a374_49.remit = .yes :=
  seen_iff check_31dd8a21a374_49 e
example : tests check_31dd8a21a374_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第七条（节选）　机关、团体、企事业单位和其他组织应当做好本单位的爱国卫生工作，完善卫生设施，落实爱国卫生责任制,开展经常性的爱国卫生工作。
机构身份与应办事项记录
-/
def check_7927c0488fde_7 : Rule :=
  ⟨"机关、团体、企事业单位和其他组织", "做好本单位的爱国卫生工作，完善卫生设施，落实爱国卫生责任制,开展经常性的爱国卫生工作", .duty⟩
theorem rule_7927c0488fde_7 (e : Evidence) :
    review check_7927c0488fde_7 e = finding check_7927c0488fde_7.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_7.office check_7927c0488fde_7.remit = .yes :=
  seen_iff check_7927c0488fde_7 e
example : tests check_7927c0488fde_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第九条（节选）　各级人民政府及有关部门可以通过表彰奖励、信用激励、购买服务等方式加强爱国卫生工作，鼓励和支持志愿服务组织和志愿者参与爱国卫生活动。
机构身份与可选事项记录
-/
def check_7927c0488fde_9 : Rule :=
  ⟨"各级人民政府及有关部门", "通过表彰奖励、信用激励、购买服务等方式加强爱国卫生工作，鼓励和支持志愿服务组织和志愿者参与爱国卫生活动", .permission⟩
theorem rule_7927c0488fde_9 (e : Evidence) :
    review check_7927c0488fde_9 e = finding check_7927c0488fde_9.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_9.office check_7927c0488fde_9.remit = .yes :=
  seen_iff check_7927c0488fde_9 e
example : tests check_7927c0488fde_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十条（节选）　各级人民政府及有关部门应当集中开展爱国卫生月、爱国卫生日活动，组织相关单位和个人参与环境卫生整治等活动，开展爱国卫生主题宣传，普及爱国卫生知识。
机构身份与应办事项记录
-/
def check_7927c0488fde_10 : Rule :=
  ⟨"各级人民政府及有关部门", "集中开展爱国卫生月、爱国卫生日活动，组织相关单位和个人参与环境卫生整治等活动，开展爱国卫生主题宣传，普及爱国卫生知识", .duty⟩
theorem rule_7927c0488fde_10 (e : Evidence) :
    review check_7927c0488fde_10 e = finding check_7927c0488fde_10.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_10.office check_7927c0488fde_10.remit = .yes :=
  seen_iff check_7927c0488fde_10 e
example : tests check_7927c0488fde_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十四条（节选）　各级人民政府应当开展城乡环境卫生整治，统筹治理城市老旧小区、街巷、城乡结合部、农村庄点等重点区域的环境卫生。
机构身份与应办事项记录
-/
def check_7927c0488fde_14 : Rule :=
  ⟨"各级人民政府", "开展城乡环境卫生整治，统筹治理城市老旧小区、街巷、城乡结合部、农村庄点等重点区域的环境卫生", .duty⟩
theorem rule_7927c0488fde_14 (e : Evidence) :
    review check_7927c0488fde_14 e = finding check_7927c0488fde_14.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_14.office check_7927c0488fde_14.remit = .yes :=
  seen_iff check_7927c0488fde_14 e
example : tests check_7927c0488fde_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十七条（节选）　农贸市场开办者或者经营者应当遵守市场环境卫生规定，合理设置市场功能分区，配置符合国家标准的公共卫生设施，确保市场环境卫生干净、整洁。
机构身份与应办事项记录
-/
def check_7927c0488fde_17 : Rule :=
  ⟨"农贸市场开办者或者经营者", "遵守市场环境卫生规定，合理设置市场功能分区，配置符合国家标准的公共卫生设施，确保市场环境卫生干净、整洁", .duty⟩
theorem rule_7927c0488fde_17 (e : Evidence) :
    review check_7927c0488fde_17 e = finding check_7927c0488fde_17.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_17.office check_7927c0488fde_17.remit = .yes :=
  seen_iff check_7927c0488fde_17 e
example : tests check_7927c0488fde_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十八条（节选）　施工单位应当在施工工地设置硬质围挡，并采取防尘覆盖、洒水抑尘、分段作业等防尘降噪措施，及时清运建筑土方、工程渣土和建筑垃圾。
机构身份与应办事项记录
-/
def check_7927c0488fde_18 : Rule :=
  ⟨"施工单位", "在施工工地设置硬质围挡，并采取防尘覆盖、洒水抑尘、分段作业等防尘降噪措施，及时清运建筑土方、工程渣土和建筑垃圾", .duty⟩
theorem rule_7927c0488fde_18 (e : Evidence) :
    review check_7927c0488fde_18 e = finding check_7927c0488fde_18.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_18.office check_7927c0488fde_18.remit = .yes :=
  seen_iff check_7927c0488fde_18 e
example : tests check_7927c0488fde_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十条（节选）　各级人民政府应当组织开展健康促进与教育活动，普及健康科学知识，向公众提供科学、准确的健康信息，提高全民健康素养。
机构身份与应办事项记录
-/
def check_7927c0488fde_30 : Rule :=
  ⟨"各级人民政府", "组织开展健康促进与教育活动，普及健康科学知识，向公众提供科学、准确的健康信息，提高全民健康素养", .duty⟩
theorem rule_7927c0488fde_30 (e : Evidence) :
    review check_7927c0488fde_30 e = finding check_7927c0488fde_30.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_30.office check_7927c0488fde_30.remit = .yes :=
  seen_iff check_7927c0488fde_30 e
example : tests check_7927c0488fde_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十二条（节选）　机关、团体、企事业单位和其他组织应当加强职工健康管理，组织职工参加健身活动。
机构身份与应办事项记录
-/
def check_7927c0488fde_32 : Rule :=
  ⟨"机关、团体、企事业单位和其他组织", "加强职工健康管理，组织职工参加健身活动", .duty⟩
theorem rule_7927c0488fde_32 (e : Evidence) :
    review check_7927c0488fde_32 e = finding check_7927c0488fde_32.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_32.office check_7927c0488fde_32.remit = .yes :=
  seen_iff check_7927c0488fde_32 e
example : tests check_7927c0488fde_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十五条（节选）　各级人民政府应当加强公共场所控制吸烟工作，组织多种形式的控烟宣传教育活动，减少吸烟对公民健康的危害。
机构身份与应办事项记录
-/
def check_7927c0488fde_35 : Rule :=
  ⟨"各级人民政府", "加强公共场所控制吸烟工作，组织多种形式的控烟宣传教育活动，减少吸烟对公民健康的危害", .duty⟩
theorem rule_7927c0488fde_35 (e : Evidence) :
    review check_7927c0488fde_35 e = finding check_7927c0488fde_35.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_35.office check_7927c0488fde_35.remit = .yes :=
  seen_iff check_7927c0488fde_35 e
example : tests check_7927c0488fde_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处应当定期组织检查辖区内的爱国卫生工作。
机构身份与应办事项记录
-/
def check_7927c0488fde_39 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "定期组织检查辖区内的爱国卫生工作", .duty⟩
theorem rule_7927c0488fde_39 (e : Evidence) :
    review check_7927c0488fde_39 e = finding check_7927c0488fde_39.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_39.office check_7927c0488fde_39.remit = .yes :=
  seen_iff check_7927c0488fde_39 e
example : tests check_7927c0488fde_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十二条（节选）　县级以上人民政府应当加强爱国卫生信息化建设，充分利用大数据、人工智能等新技术开展环境卫生整治、流行病学调查等工作。
机构身份与应办事项记录
-/
def check_7927c0488fde_42 : Rule :=
  ⟨"县级以上人民政府", "加强爱国卫生信息化建设，充分利用大数据、人工智能等新技术开展环境卫生整治、流行病学调查等工作", .duty⟩
theorem rule_7927c0488fde_42 (e : Evidence) :
    review check_7927c0488fde_42 e = finding check_7927c0488fde_42.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_42.office check_7927c0488fde_42.remit = .yes :=
  seen_iff check_7927c0488fde_42 e
example : tests check_7927c0488fde_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十四条（节选）　新闻单位应当加强舆论监督，引导公民养成文明健康绿色环保的生活方式。
机构身份与应办事项记录
-/
def check_7927c0488fde_44 : Rule :=
  ⟨"新闻单位", "加强舆论监督，引导公民养成文明健康绿色环保的生活方式", .duty⟩
theorem rule_7927c0488fde_44 (e : Evidence) :
    review check_7927c0488fde_44 e = finding check_7927c0488fde_44.role true ↔ e.sameCase = true ∧
    e.identity check_7927c0488fde_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7927c0488fde_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7927c0488fde_44.office check_7927c0488fde_44.remit = .yes :=
  seen_iff check_7927c0488fde_44 e
example : tests check_7927c0488fde_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第八条（节选）　建设单位可以邀请前期物业服务企业对共用配套设施建设、设备运行管理等事项，提出与物业管理相关的建议。
机构身份与可选事项记录
-/
def check_165598f092ac_8 : Rule :=
  ⟨"建设单位", "邀请前期物业服务企业对共用配套设施建设、设备运行管理等事项，提出与物业管理相关的建议", .permission⟩
theorem rule_165598f092ac_8 (e : Evidence) :
    review check_165598f092ac_8 e = finding check_165598f092ac_8.role true ↔ e.sameCase = true ∧
    e.identity check_165598f092ac_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_165598f092ac_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_165598f092ac_8.office check_165598f092ac_8.remit = .yes :=
  seen_iff check_165598f092ac_8 e
example : tests check_165598f092ac_8 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十五条（节选）　建设单位应当自首次业主大会会议筹备组成立之日起七日内，向筹备组提供业主名册、业主专有和共有部分面积、建筑总面积等资料，并承担召开首次业主大会会议所需费用。
机构身份与应办事项记录
-/
def check_165598f092ac_15 : Rule :=
  ⟨"建设单位", "自首次业主大会会议筹备组成立之日起七日内，向筹备组提供业主名册、业主专有和共有部分面积、建筑总面积等资料，并承担召开首次业主大会会议所需费用", .duty⟩
theorem rule_165598f092ac_15 (e : Evidence) :
    review check_165598f092ac_15 e = finding check_165598f092ac_15.role true ↔ e.sameCase = true ∧
    e.identity check_165598f092ac_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_165598f092ac_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_165598f092ac_15.office check_165598f092ac_15.remit = .yes :=
  seen_iff check_165598f092ac_15 e
example : tests check_165598f092ac_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第十八条（节选）　业主委员会应当定期向业主公布办公经费的收支情况。
机构身份与应办事项记录
-/
def check_165598f092ac_18 : Rule :=
  ⟨"业主委员会", "定期向业主公布办公经费的收支情况", .duty⟩
theorem rule_165598f092ac_18 (e : Evidence) :
    review check_165598f092ac_18 e = finding check_165598f092ac_18.role true ↔ e.sameCase = true ∧
    e.identity check_165598f092ac_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_165598f092ac_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_165598f092ac_18.office check_165598f092ac_18.remit = .yes :=
  seen_iff check_165598f092ac_18 e
example : tests check_165598f092ac_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十六条（节选）　物业服务企业应当按照国家和自治区有关物业服务规范和标准，以及物业服务合同中约定的服务标准提供服务。
机构身份与应办事项记录
-/
def check_165598f092ac_26 : Rule :=
  ⟨"物业服务企业", "按照国家和自治区有关物业服务规范和标准，以及物业服务合同中约定的服务标准提供服务", .duty⟩
theorem rule_165598f092ac_26 (e : Evidence) :
    review check_165598f092ac_26 e = finding check_165598f092ac_26.role true ↔ e.sameCase = true ∧
    e.identity check_165598f092ac_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_165598f092ac_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_165598f092ac_26.office check_165598f092ac_26.remit = .yes :=
  seen_iff check_165598f092ac_26 e
example : tests check_165598f092ac_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十五条（节选）　建设单位应当按照国家规定和房屋买卖合同约定的保修期限、范围等承担建筑物以及附属设施设备保修责任。
机构身份与应办事项记录
-/
def check_165598f092ac_35 : Rule :=
  ⟨"建设单位", "按照国家规定和房屋买卖合同约定的保修期限、范围等承担建筑物以及附属设施设备保修责任", .duty⟩
theorem rule_165598f092ac_35 (e : Evidence) :
    review check_165598f092ac_35 e = finding check_165598f092ac_35.role true ↔ e.sameCase = true ∧
    e.identity check_165598f092ac_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_165598f092ac_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_165598f092ac_35.office check_165598f092ac_35.remit = .yes :=
  seen_iff check_165598f092ac_35 e
example : tests check_165598f092ac_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十条（节选）　供水、供电、供气、供热、通信、有线电视等专业经营单位应当向物业管理区域内的最终用户收取费用，并依法承担物业管理区域内相关管线和设施设备维修、养护的责任。
机构身份与应办事项记录
-/
def check_165598f092ac_40 : Rule :=
  ⟨"供水、供电、供气、供热、通信、有线电视等专业经营单位", "向物业管理区域内的最终用户收取费用，并依法承担物业管理区域内相关管线和设施设备维修、养护的责任", .duty⟩
theorem rule_165598f092ac_40 (e : Evidence) :
    review check_165598f092ac_40 e = finding check_165598f092ac_40.role true ↔ e.sameCase = true ∧
    e.identity check_165598f092ac_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_165598f092ac_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_165598f092ac_40.office check_165598f092ac_40.remit = .yes :=
  seen_iff check_165598f092ac_40 e
example : tests check_165598f092ac_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十七条（节选）　房地产行政主管部门应当采取各种形式，开展物业管理法律、法规、规章以及相关政策的宣传、培训，引导业主、物业服务企业依法行使权利、履行义务。
机构身份与应办事项记录
-/
def check_165598f092ac_47 : Rule :=
  ⟨"房地产行政主管部门", "采取各种形式，开展物业管理法律、法规、规章以及相关政策的宣传、培训，引导业主、物业服务企业依法行使权利、履行义务", .duty⟩
theorem rule_165598f092ac_47 (e : Evidence) :
    review check_165598f092ac_47 e = finding check_165598f092ac_47.role true ↔ e.sameCase = true ∧
    e.identity check_165598f092ac_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_165598f092ac_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_165598f092ac_47.office check_165598f092ac_47.remit = .yes :=
  seen_iff check_165598f092ac_47 e
example : tests check_165598f092ac_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十八条（节选）　价格行政主管部门应当加强对物业服务企业收费项目、标准执行情况的监督，定期发布物业服务成本信息，及时查处违反规定收取物业费的行为，并适时调整物业收费标准。
机构身份与应办事项记录
-/
def check_165598f092ac_48 : Rule :=
  ⟨"价格行政主管部门", "加强对物业服务企业收费项目、标准执行情况的监督，定期发布物业服务成本信息，及时查处违反规定收取物业费的行为，并适时调整物业收费标准", .duty⟩
theorem rule_165598f092ac_48 (e : Evidence) :
    review check_165598f092ac_48 e = finding check_165598f092ac_48.role true ↔ e.sameCase = true ∧
    e.identity check_165598f092ac_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_165598f092ac_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_165598f092ac_48.office check_165598f092ac_48.remit = .yes :=
  seen_iff check_165598f092ac_48 e
example : tests check_165598f092ac_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第五条（节选）　县级以上人民政府负责本行政区域内生态保护红线的划定、保护和管理工作。
机构身份与职责记录
-/
def check_b3316b2921b1_5 : Rule :=
  ⟨"县级以上人民政府", "本行政区域内生态保护红线的划定、保护和管理工作", .responsible⟩
theorem rule_b3316b2921b1_5 (e : Evidence) :
    review check_b3316b2921b1_5 e = finding check_b3316b2921b1_5.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_5.office check_b3316b2921b1_5.remit = .yes :=
  seen_iff check_b3316b2921b1_5 e
example : tests check_b3316b2921b1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第六条（节选）　县级以上人民政府应当建立生态保护红线工作协调机制，组织、协调、督促有关部门履行生态保护红线工作职责，及时研究解决生态保护红线工作中的重大事项，并将生态保护红线工作经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_b3316b2921b1_6 : Rule :=
  ⟨"县级以上人民政府", "建立生态保护红线工作协调机制，组织、协调、督促有关部门履行生态保护红线工作职责，及时研究解决生态保护红线工作中的重大事项，并将生态保护红线工作经费纳入本级财政预算", .duty⟩
theorem rule_b3316b2921b1_6 (e : Evidence) :
    review check_b3316b2921b1_6 e = finding check_b3316b2921b1_6.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_6.office check_b3316b2921b1_6.remit = .yes :=
  seen_iff check_b3316b2921b1_6 e
example : tests check_b3316b2921b1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第七条（节选）　县级以上人民政府应当加强生态保护红线的宣传教育，健全公众参与机制。
机构身份与应办事项记录
-/
def check_b3316b2921b1_7 : Rule :=
  ⟨"县级以上人民政府", "加强生态保护红线的宣传教育，健全公众参与机制", .duty⟩
theorem rule_b3316b2921b1_7 (e : Evidence) :
    review check_b3316b2921b1_7 e = finding check_b3316b2921b1_7.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_7.office check_b3316b2921b1_7.remit = .yes :=
  seen_iff check_b3316b2921b1_7 e
example : tests check_b3316b2921b1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十二条（节选）　县级以上人民政府应当按照划定的生态保护红线组织实施勘界定标，明确生态保护红线地域边界、生态系统类型和主要生态功能，并设立统一、规范的生态保护红线标识标牌，加强日常管理和维护。
机构身份与应办事项记录
-/
def check_b3316b2921b1_12 : Rule :=
  ⟨"县级以上人民政府", "按照划定的生态保护红线组织实施勘界定标，明确生态保护红线地域边界、生态系统类型和主要生态功能，并设立统一、规范的生态保护红线标识标牌，加强日常管理和维护", .duty⟩
theorem rule_b3316b2921b1_12 (e : Evidence) :
    review check_b3316b2921b1_12 e = finding check_b3316b2921b1_12.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_12.office check_b3316b2921b1_12.remit = .yes :=
  seen_iff check_b3316b2921b1_12 e
example : tests check_b3316b2921b1_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十三条（节选）　县级以上人民政府自然资源主管部门应当对生态保护红线内的自然资源进行统一确权登记，明确用地性质与土地权属。
机构身份与应办事项记录
-/
def check_b3316b2921b1_13 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "对生态保护红线内的自然资源进行统一确权登记，明确用地性质与土地权属", .duty⟩
theorem rule_b3316b2921b1_13 (e : Evidence) :
    review check_b3316b2921b1_13 e = finding check_b3316b2921b1_13.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_13.office check_b3316b2921b1_13.remit = .yes :=
  seen_iff check_b3316b2921b1_13 e
example : tests check_b3316b2921b1_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十四条（节选）　县级以上人民政府应当将生态保护红线作为编制国土空间规划的核心内容，对不符合生态保护红线管控要求的规划及时进行调整。
机构身份与应办事项记录
-/
def check_b3316b2921b1_14 : Rule :=
  ⟨"县级以上人民政府", "将生态保护红线作为编制国土空间规划的核心内容，对不符合生态保护红线管控要求的规划及时进行调整", .duty⟩
theorem rule_b3316b2921b1_14 (e : Evidence) :
    review check_b3316b2921b1_14 e = finding check_b3316b2921b1_14.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_14.office check_b3316b2921b1_14.remit = .yes :=
  seen_iff check_b3316b2921b1_14 e
example : tests check_b3316b2921b1_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十八条（节选）　县级以上人民政府应当依据国土空间规划和生态保护修复专项规划，制定和实施生态保护与修复方案，明确总体要求、目标任务、资金保障和工程措施等内容。
机构身份与应办事项记录
-/
def check_b3316b2921b1_18 : Rule :=
  ⟨"县级以上人民政府", "依据国土空间规划和生态保护修复专项规划，制定和实施生态保护与修复方案，明确总体要求、目标任务、资金保障和工程措施等内容", .duty⟩
theorem rule_b3316b2921b1_18 (e : Evidence) :
    review check_b3316b2921b1_18 e = finding check_b3316b2921b1_18.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_18.office check_b3316b2921b1_18.remit = .yes :=
  seen_iff check_b3316b2921b1_18 e
example : tests check_b3316b2921b1_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十五条（节选）　县级以上人民政府应当依法公开本行政区域内生态保护红线的地域边界、调整情况、管控要求、保护状况和评价考核等信息，保障公众知情权、参与权和监督权。
机构身份与应办事项记录
-/
def check_b3316b2921b1_25 : Rule :=
  ⟨"县级以上人民政府", "依法公开本行政区域内生态保护红线的地域边界、调整情况、管控要求、保护状况和评价考核等信息，保障公众知情权、参与权和监督权", .duty⟩
theorem rule_b3316b2921b1_25 (e : Evidence) :
    review check_b3316b2921b1_25 e = finding check_b3316b2921b1_25.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_25.office check_b3316b2921b1_25.remit = .yes :=
  seen_iff check_b3316b2921b1_25 e
example : tests check_b3316b2921b1_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十六条（节选）　县级以上人民政府应当加强生态环境的监督管理，完善生态环境监管网格，开展日常巡查，推进生态保护红线联合执法，依法查处破坏、侵占生态保护红线的行为。
机构身份与应办事项记录
-/
def check_b3316b2921b1_26 : Rule :=
  ⟨"县级以上人民政府", "加强生态环境的监督管理，完善生态环境监管网格，开展日常巡查，推进生态保护红线联合执法，依法查处破坏、侵占生态保护红线的行为", .duty⟩
theorem rule_b3316b2921b1_26 (e : Evidence) :
    review check_b3316b2921b1_26 e = finding check_b3316b2921b1_26.role true ↔ e.sameCase = true ∧
    e.identity check_b3316b2921b1_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3316b2921b1_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3316b2921b1_26.office check_b3316b2921b1_26.remit = .yes :=
  seen_iff check_b3316b2921b1_26 e
example : tests check_b3316b2921b1_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四条（节选）　各级人民政府应当对本行政区域的生态环境质量负责，持续改善生态环境质量。
机构身份与应办事项记录
-/
def check_9caedf8acae3_4 : Rule :=
  ⟨"各级人民政府", "对本行政区域的生态环境质量负责，持续改善生态环境质量", .duty⟩
theorem rule_9caedf8acae3_4 (e : Evidence) :
    review check_9caedf8acae3_4 e = finding check_9caedf8acae3_4.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_4.office check_9caedf8acae3_4.remit = .yes :=
  seen_iff check_9caedf8acae3_4 e
example : tests check_9caedf8acae3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第七条（节选）　各级人民政府应当组织开展全民生态环境保护宣传教育，提高全社会生态环境保护意识，鼓励公民和社会组织参与生态环境保护事业，推动全社会加快形成绿色生产方式和生活方式。
机构身份与应办事项记录
-/
def check_9caedf8acae3_7 : Rule :=
  ⟨"各级人民政府", "组织开展全民生态环境保护宣传教育，提高全社会生态环境保护意识，鼓励公民和社会组织参与生态环境保护事业，推动全社会加快形成绿色生产方式和生活方式", .duty⟩
theorem rule_9caedf8acae3_7 (e : Evidence) :
    review check_9caedf8acae3_7 e = finding check_9caedf8acae3_7.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_7.office check_9caedf8acae3_7.remit = .yes :=
  seen_iff check_9caedf8acae3_7 e
example : tests check_9caedf8acae3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第十三条（节选）　生态环境主管部门应当会同有关部门编制城市环境功能区划，报人民政府批准后实施。
机构身份与应办事项记录
-/
def check_9caedf8acae3_13 : Rule :=
  ⟨"生态环境主管部门", "会同有关部门编制城市环境功能区划，报人民政府批准后实施", .duty⟩
theorem rule_9caedf8acae3_13 (e : Evidence) :
    review check_9caedf8acae3_13 e = finding check_9caedf8acae3_13.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_13.office check_9caedf8acae3_13.remit = .yes :=
  seen_iff check_9caedf8acae3_13 e
example : tests check_9caedf8acae3_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第十七条（节选）　企业事业单位和其他生产经营者应当依法向其生产经营场所所在地设区的市人民政府生态环境主管部门申请取得排污许可证。
机构身份与应办事项记录
-/
def check_9caedf8acae3_17 : Rule :=
  ⟨"企业事业单位和其他生产经营者", "依法向其生产经营场所所在地设区的市人民政府生态环境主管部门申请取得排污许可证", .duty⟩
theorem rule_9caedf8acae3_17 (e : Evidence) :
    review check_9caedf8acae3_17 e = finding check_9caedf8acae3_17.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_17.office check_9caedf8acae3_17.remit = .yes :=
  seen_iff check_9caedf8acae3_17 e
example : tests check_9caedf8acae3_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第二十六条（节选）　县级以上人民政府应当严守生态保护红线，强化国家公园、自然保护区、自然公园等各类自然保护地的建设和管理，维护其生态功能，采取措施防止生态环境破坏和荒漠化、沙化。
机构身份与应办事项记录
-/
def check_9caedf8acae3_26 : Rule :=
  ⟨"县级以上人民政府", "严守生态保护红线，强化国家公园、自然保护区、自然公园等各类自然保护地的建设和管理，维护其生态功能，采取措施防止生态环境破坏和荒漠化、沙化", .duty⟩
theorem rule_9caedf8acae3_26 (e : Evidence) :
    review check_9caedf8acae3_26 e = finding check_9caedf8acae3_26.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_26.office check_9caedf8acae3_26.remit = .yes :=
  seen_iff check_9caedf8acae3_26 e
example : tests check_9caedf8acae3_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十八条（节选）　县级人民政府应当统筹建设农村生活垃圾收集、运输、处置设施，建立和完善农村生活垃圾污染防治体系。
机构身份与应办事项记录
-/
def check_9caedf8acae3_38 : Rule :=
  ⟨"县级人民政府", "统筹建设农村生活垃圾收集、运输、处置设施，建立和完善农村生活垃圾污染防治体系", .duty⟩
theorem rule_9caedf8acae3_38 (e : Evidence) :
    review check_9caedf8acae3_38 e = finding check_9caedf8acae3_38.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_38.office check_9caedf8acae3_38.remit = .yes :=
  seen_iff check_9caedf8acae3_38 e
example : tests check_9caedf8acae3_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十九条（节选）　村民委员会应当将生产生活环境保护纳入村规民约，保护农村生态环境，并监督实施。
机构身份与应办事项记录
-/
def check_9caedf8acae3_39 : Rule :=
  ⟨"村民委员会", "将生产生活环境保护纳入村规民约，保护农村生态环境，并监督实施", .duty⟩
theorem rule_9caedf8acae3_39 (e : Evidence) :
    review check_9caedf8acae3_39 e = finding check_9caedf8acae3_39.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_39.office check_9caedf8acae3_39.remit = .yes :=
  seen_iff check_9caedf8acae3_39 e
example : tests check_9caedf8acae3_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十五条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当依法公开环境信息。
机构身份与应办事项记录
-/
def check_9caedf8acae3_45 : Rule :=
  ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "依法公开环境信息", .duty⟩
theorem rule_9caedf8acae3_45 (e : Evidence) :
    review check_9caedf8acae3_45 e = finding check_9caedf8acae3_45.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_45.office check_9caedf8acae3_45.remit = .yes :=
  seen_iff check_9caedf8acae3_45 e
example : tests check_9caedf8acae3_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十七条（节选）　生态环境主管部门应当会同有关部门依法建立健全生态环境信用评价制度，将企业事业单位和其他生产经营者的生态环境信用信息纳入自治区信用信息共享平台，记入社会诚信档案，并依法向社会公开。
机构身份与应办事项记录
-/
def check_9caedf8acae3_47 : Rule :=
  ⟨"生态环境主管部门", "会同有关部门依法建立健全生态环境信用评价制度，将企业事业单位和其他生产经营者的生态环境信用信息纳入自治区信用信息共享平台，记入社会诚信档案，并依法向社会公开", .duty⟩
theorem rule_9caedf8acae3_47 (e : Evidence) :
    review check_9caedf8acae3_47 e = finding check_9caedf8acae3_47.role true ↔ e.sameCase = true ∧
    e.identity check_9caedf8acae3_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9caedf8acae3_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9caedf8acae3_47.office check_9caedf8acae3_47.remit = .yes :=
  seen_iff check_9caedf8acae3_47 e
example : tests check_9caedf8acae3_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第七条（节选）　县级以上人民政府应当加强本行政区域内的生态环境教育工作，督促、指导有关部门在各自职责范围内做好生态环境教育相关工作。
机构身份与应办事项记录
-/
def check_7edd445f21b1_7 : Rule :=
  ⟨"县级以上人民政府", "加强本行政区域内的生态环境教育工作，督促、指导有关部门在各自职责范围内做好生态环境教育相关工作", .duty⟩
theorem rule_7edd445f21b1_7 (e : Evidence) :
    review check_7edd445f21b1_7 e = finding check_7edd445f21b1_7.role true ↔ e.sameCase = true ∧
    e.identity check_7edd445f21b1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edd445f21b1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edd445f21b1_7.office check_7edd445f21b1_7.remit = .yes :=
  seen_iff check_7edd445f21b1_7 e
example : tests check_7edd445f21b1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第九条（节选）　工会、共青团、妇联、科协等群团组织应当结合各自工作，开展多种形式的生态环境教育活动。
机构身份与应办事项记录
-/
def check_7edd445f21b1_9 : Rule :=
  ⟨"工会、共青团、妇联、科协等群团组织", "结合各自工作，开展多种形式的生态环境教育活动", .duty⟩
theorem rule_7edd445f21b1_9 (e : Evidence) :
    review check_7edd445f21b1_9 e = finding check_7edd445f21b1_9.role true ↔ e.sameCase = true ∧
    e.identity check_7edd445f21b1_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edd445f21b1_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edd445f21b1_9.office check_7edd445f21b1_9.remit = .yes :=
  seen_iff check_7edd445f21b1_9 e
example : tests check_7edd445f21b1_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十五条（节选）　生态环境、教育、科技等部门应当创造条件，为学校开展生态环境教育提供信息、项目、资金等方面的支持。
机构身份与应办事项记录
-/
def check_7edd445f21b1_15 : Rule :=
  ⟨"生态环境、教育、科技等部门", "创造条件，为学校开展生态环境教育提供信息、项目、资金等方面的支持", .duty⟩
theorem rule_7edd445f21b1_15 (e : Evidence) :
    review check_7edd445f21b1_15 e = finding check_7edd445f21b1_15.role true ↔ e.sameCase = true ∧
    e.identity check_7edd445f21b1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edd445f21b1_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edd445f21b1_15.office check_7edd445f21b1_15.remit = .yes :=
  seen_iff check_7edd445f21b1_15 e
example : tests check_7edd445f21b1_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第十七条（节选）　国家机关、企业事业单位、群团组织和其他组织应当将生态环境教育工作纳入年度工作计划，开展多种形式的生态环境教育活动。
机构身份与应办事项记录
-/
def check_7edd445f21b1_17 : Rule :=
  ⟨"国家机关、企业事业单位、群团组织和其他组织", "将生态环境教育工作纳入年度工作计划，开展多种形式的生态环境教育活动", .duty⟩
theorem rule_7edd445f21b1_17 (e : Evidence) :
    review check_7edd445f21b1_17 e = finding check_7edd445f21b1_17.role true ↔ e.sameCase = true ∧
    e.identity check_7edd445f21b1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edd445f21b1_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edd445f21b1_17.office check_7edd445f21b1_17.remit = .yes :=
  seen_iff check_7edd445f21b1_17 e
example : tests check_7edd445f21b1_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二十条（节选）　企业和其他组织应当将生态环境教育纳入员工教育、培训计划，并结合实际做好管理人员、生态环境保护设施运行管理人员和其他员工的经常性生态环境教育。
机构身份与应办事项记录
-/
def check_7edd445f21b1_20 : Rule :=
  ⟨"企业和其他组织", "将生态环境教育纳入员工教育、培训计划，并结合实际做好管理人员、生态环境保护设施运行管理人员和其他员工的经常性生态环境教育", .duty⟩
theorem rule_7edd445f21b1_20 (e : Evidence) :
    review check_7edd445f21b1_20 e = finding check_7edd445f21b1_20.role true ↔ e.sameCase = true ∧
    e.identity check_7edd445f21b1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edd445f21b1_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edd445f21b1_20.office check_7edd445f21b1_20.remit = .yes :=
  seen_iff check_7edd445f21b1_20 e
example : tests check_7edd445f21b1_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二十四条（节选）　乡镇人民政府、村（居）民委员会应当利用社区、集市、文化馆（站）等公共场所，开展经常性的生态环境教育活动。
机构身份与应办事项记录
-/
def check_7edd445f21b1_24 : Rule :=
  ⟨"乡镇人民政府、村（居）民委员会", "利用社区、集市、文化馆（站）等公共场所，开展经常性的生态环境教育活动", .duty⟩
theorem rule_7edd445f21b1_24 (e : Evidence) :
    review check_7edd445f21b1_24 e = finding check_7edd445f21b1_24.role true ↔ e.sameCase = true ∧
    e.identity check_7edd445f21b1_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edd445f21b1_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edd445f21b1_24.office check_7edd445f21b1_24.remit = .yes :=
  seen_iff check_7edd445f21b1_24 e
example : tests check_7edd445f21b1_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二十七条（节选）　县级以上人民政府应当将生态环境教育经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_7edd445f21b1_27 : Rule :=
  ⟨"县级以上人民政府", "将生态环境教育经费列入本级财政预算", .duty⟩
theorem rule_7edd445f21b1_27 (e : Evidence) :
    review check_7edd445f21b1_27 e = finding check_7edd445f21b1_27.role true ↔ e.sameCase = true ∧
    e.identity check_7edd445f21b1_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edd445f21b1_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edd445f21b1_27.office check_7edd445f21b1_27.remit = .yes :=
  seen_iff check_7edd445f21b1_27 e
example : tests check_7edd445f21b1_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二十九条（节选）　生态环境主管部门应当为国家机关、企业事业单位、群团组织和其他组织开展生态环境教育活动提供政策、信息以及其他方面的支持和服务。
机构身份与应办事项记录
-/
def check_7edd445f21b1_29 : Rule :=
  ⟨"生态环境主管部门", "为国家机关、企业事业单位、群团组织和其他组织开展生态环境教育活动提供政策、信息以及其他方面的支持和服务", .duty⟩
theorem rule_7edd445f21b1_29 (e : Evidence) :
    review check_7edd445f21b1_29 e = finding check_7edd445f21b1_29.role true ↔ e.sameCase = true ∧
    e.identity check_7edd445f21b1_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edd445f21b1_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edd445f21b1_29.office check_7edd445f21b1_29.remit = .yes :=
  seen_iff check_7edd445f21b1_29 e
example : tests check_7edd445f21b1_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
