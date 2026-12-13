import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十二条（节选）　县级以上人民政府应当根据本行政区域大气环境承载力、重点大气污染物排放总量控制指标的要求，以及企业事业单位和其他生产经营者排放大气污染物的种类、数量和浓度等因素，合理规划工业园区布局，确定重点产业和能源结构。
机构身份与应办事项记录
-/
def check_693667c12bda_12 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域大气环境承载力、重点大气污染物排放总量控制指标的要求，以及企业事业单位和其他生产经营者排放大气污染物的种类、数量和浓度等因素，合理规划工业园区布局，确定重点产业和能源结构", .duty⟩
theorem rule_693667c12bda_12 (e : Evidence) :
    review check_693667c12bda_12 e = finding check_693667c12bda_12.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_12.office check_693667c12bda_12.remit = .yes :=
  seen_iff check_693667c12bda_12 e
example : tests check_693667c12bda_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十三条（节选）　县级以上人民政府应当化解过剩产能，减少大气污染。
机构身份与应办事项记录
-/
def check_693667c12bda_13 : Rule :=
  ⟨"县级以上人民政府", "化解过剩产能，减少大气污染", .duty⟩
theorem rule_693667c12bda_13 (e : Evidence) :
    review check_693667c12bda_13 e = finding check_693667c12bda_13.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_13.office check_693667c12bda_13.remit = .yes :=
  seen_iff check_693667c12bda_13 e
example : tests check_693667c12bda_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十九条（节选）　县级以上人民政府应当优化城市功能和布局，优先发展公共交通，推广新能源机动车和共享交通工具，加强城市步行和自行车交通系统建设，鼓励、支持、引导公众环保、低碳出行。
机构身份与应办事项记录
-/
def check_693667c12bda_19 : Rule :=
  ⟨"县级以上人民政府", "优化城市功能和布局，优先发展公共交通，推广新能源机动车和共享交通工具，加强城市步行和自行车交通系统建设，鼓励、支持、引导公众环保、低碳出行", .duty⟩
theorem rule_693667c12bda_19 (e : Evidence) :
    review check_693667c12bda_19 e = finding check_693667c12bda_19.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_19.office check_693667c12bda_19.remit = .yes :=
  seen_iff check_693667c12bda_19 e
example : tests check_693667c12bda_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十条（节选）　设区的市和县级人民政府生态环境主管部门应当对加油站油气回收装置安装和使用进行监督管理。
机构身份与应办事项记录
-/
def check_693667c12bda_20 : Rule :=
  ⟨"设区的市和县级人民政府生态环境主管部门", "对加油站油气回收装置安装和使用进行监督管理", .duty⟩
theorem rule_693667c12bda_20 (e : Evidence) :
    review check_693667c12bda_20 e = finding check_693667c12bda_20.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_20.office check_693667c12bda_20.remit = .yes :=
  seen_iff check_693667c12bda_20 e
example : tests check_693667c12bda_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十四条（节选）　易产生扬尘污染的煤矿、非煤矿山等露天工业堆场的生产经营者应当设置规范的防风抑尘网、洒水喷淋等抑尘设施，并对进出矿（场）区道路采取措施防治扬尘污染。
机构身份与应办事项记录
-/
def check_693667c12bda_24 : Rule :=
  ⟨"易产生扬尘污染的煤矿、非煤矿山等露天工业堆场的生产经营者", "设置规范的防风抑尘网、洒水喷淋等抑尘设施，并对进出矿（场）区道路采取措施防治扬尘污染", .duty⟩
theorem rule_693667c12bda_24 (e : Evidence) :
    review check_693667c12bda_24 e = finding check_693667c12bda_24.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_24.office check_693667c12bda_24.remit = .yes :=
  seen_iff check_693667c12bda_24 e
example : tests check_693667c12bda_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十五条（节选）　市容环境卫生主管部门应当推行机械化清扫保洁和清洗作业方式，合理安排作业时间，适时增加作业频次，减少道路扬尘。
机构身份与应办事项记录
-/
def check_693667c12bda_25 : Rule :=
  ⟨"市容环境卫生主管部门", "推行机械化清扫保洁和清洗作业方式，合理安排作业时间，适时增加作业频次，减少道路扬尘", .duty⟩
theorem rule_693667c12bda_25 (e : Evidence) :
    review check_693667c12bda_25 e = finding check_693667c12bda_25.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_25.office check_693667c12bda_25.remit = .yes :=
  seen_iff check_693667c12bda_25 e
example : tests check_693667c12bda_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十六条（节选）　县级以上人民政府市容环境卫生、水利、自然资源等主管部门应当按照规划对城市公共用地、市政河道以及河道沿线、未利用国有土地裸露地面组织实施绿化或者透水铺装。
机构身份与应办事项记录
-/
def check_693667c12bda_26 : Rule :=
  ⟨"县级以上人民政府市容环境卫生、水利、自然资源等主管部门", "按照规划对城市公共用地、市政河道以及河道沿线、未利用国有土地裸露地面组织实施绿化或者透水铺装", .duty⟩
theorem rule_693667c12bda_26 (e : Evidence) :
    review check_693667c12bda_26 e = finding check_693667c12bda_26.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_26.office check_693667c12bda_26.remit = .yes :=
  seen_iff check_693667c12bda_26 e
example : tests check_693667c12bda_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十七条（节选）　各级人民政府应当在农业生产中推广保护性耕作技术，减轻农田扬尘对大气环境的影响。
机构身份与应办事项记录
-/
def check_693667c12bda_27 : Rule :=
  ⟨"各级人民政府", "在农业生产中推广保护性耕作技术，减轻农田扬尘对大气环境的影响", .duty⟩
theorem rule_693667c12bda_27 (e : Evidence) :
    review check_693667c12bda_27 e = finding check_693667c12bda_27.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_27.office check_693667c12bda_27.remit = .yes :=
  seen_iff check_693667c12bda_27 e
example : tests check_693667c12bda_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十九条（节选）　县级以上人民政府应当开展农村厕所无害化改造。
机构身份与应办事项记录
-/
def check_693667c12bda_29 : Rule :=
  ⟨"县级以上人民政府", "开展农村厕所无害化改造", .duty⟩
theorem rule_693667c12bda_29 (e : Evidence) :
    review check_693667c12bda_29 e = finding check_693667c12bda_29.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_29.office check_693667c12bda_29.remit = .yes :=
  seen_iff check_693667c12bda_29 e
example : tests check_693667c12bda_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十条（节选）　县级以上人民政府及其生态环境、农业农村主管部门应当加强对农业面源污染的监督管理，支持秸秆利用新技术、新工艺，推进农业生产废弃物资源的综合利用。
机构身份与应办事项记录
-/
def check_693667c12bda_30 : Rule :=
  ⟨"县级以上人民政府及其生态环境、农业农村主管部门", "加强对农业面源污染的监督管理，支持秸秆利用新技术、新工艺，推进农业生产废弃物资源的综合利用", .duty⟩
theorem rule_693667c12bda_30 (e : Evidence) :
    review check_693667c12bda_30 e = finding check_693667c12bda_30.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_30.office check_693667c12bda_30.remit = .yes :=
  seen_iff check_693667c12bda_30 e
example : tests check_693667c12bda_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十四条（节选）　县级人民政府生态环境、市容环境卫生等主管部门应当加强对公共机构食堂、餐饮服务单位油烟污染监督管理，防止餐饮服务业油烟污染。
机构身份与应办事项记录
-/
def check_693667c12bda_34 : Rule :=
  ⟨"县级人民政府生态环境、市容环境卫生等主管部门", "加强对公共机构食堂、餐饮服务单位油烟污染监督管理，防止餐饮服务业油烟污染", .duty⟩
theorem rule_693667c12bda_34 (e : Evidence) :
    review check_693667c12bda_34 e = finding check_693667c12bda_34.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_34.office check_693667c12bda_34.remit = .yes :=
  seen_iff check_693667c12bda_34 e
example : tests check_693667c12bda_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十九条（节选）　设区的市人民政府应当定期召开联席会议，开展大气污染联合防治，落实大气污染防治目标责任。
机构身份与应办事项记录
-/
def check_693667c12bda_39 : Rule :=
  ⟨"设区的市人民政府", "定期召开联席会议，开展大气污染联合防治，落实大气污染防治目标责任", .duty⟩
theorem rule_693667c12bda_39 (e : Evidence) :
    review check_693667c12bda_39 e = finding check_693667c12bda_39.role true ↔ e.sameCase = true ∧
    e.identity check_693667c12bda_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_693667c12bda_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_693667c12bda_39.office check_693667c12bda_39.remit = .yes :=
  seen_iff check_693667c12bda_39 e
example : tests check_693667c12bda_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责奶产业发展工作的组织实施。
机构身份与职责记录
-/
def check_ebafe9aca48f_6 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "奶产业发展工作的组织实施", .responsible⟩
theorem rule_ebafe9aca48f_6 (e : Evidence) :
    review check_ebafe9aca48f_6 e = finding check_ebafe9aca48f_6.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_6.office check_ebafe9aca48f_6.remit = .yes :=
  seen_iff check_ebafe9aca48f_6 e
example : tests check_ebafe9aca48f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第八条（节选）　县级以上人民政府农业农村等相关部门应当加强对奶产业行业协会的指导。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_8 : Rule :=
  ⟨"县级以上人民政府农业农村等相关部门", "加强对奶产业行业协会的指导", .duty⟩
theorem rule_ebafe9aca48f_8 (e : Evidence) :
    review check_ebafe9aca48f_8 e = finding check_ebafe9aca48f_8.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_8.office check_ebafe9aca48f_8.remit = .yes :=
  seen_iff check_ebafe9aca48f_8 e
example : tests check_ebafe9aca48f_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第十一条（节选）　县级以上人民政府农业农村主管部门应当鼓励和引导奶牛养殖者参与奶牛生产性能测定，推进生产性能测定数据在良种选育和饲养管理过程中的应用。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_11 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "鼓励和引导奶牛养殖者参与奶牛生产性能测定，推进生产性能测定数据在良种选育和饲养管理过程中的应用", .duty⟩
theorem rule_ebafe9aca48f_11 (e : Evidence) :
    review check_ebafe9aca48f_11 e = finding check_ebafe9aca48f_11.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_11.office check_ebafe9aca48f_11.remit = .yes :=
  seen_iff check_ebafe9aca48f_11 e
example : tests check_ebafe9aca48f_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第十六条（节选）　县级以上人民政府农业农村主管部门应当加强病死奶牛无害化处理的监督管理，建立健全病死奶牛无害化处理与保险理赔联动机制。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_16 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "加强病死奶牛无害化处理的监督管理，建立健全病死奶牛无害化处理与保险理赔联动机制", .duty⟩
theorem rule_ebafe9aca48f_16 (e : Evidence) :
    review check_ebafe9aca48f_16 e = finding check_ebafe9aca48f_16.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_16.office check_ebafe9aca48f_16.remit = .yes :=
  seen_iff check_ebafe9aca48f_16 e
example : tests check_ebafe9aca48f_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第十七条（节选）　县级以上人民政府应当加大奶牛养殖粪污无害化处理和资源化利用投入，配置与养殖规模、处理工艺相适应的奶牛养殖粪污消纳用地。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_17 : Rule :=
  ⟨"县级以上人民政府", "加大奶牛养殖粪污无害化处理和资源化利用投入，配置与养殖规模、处理工艺相适应的奶牛养殖粪污消纳用地", .duty⟩
theorem rule_ebafe9aca48f_17 (e : Evidence) :
    review check_ebafe9aca48f_17 e = finding check_ebafe9aca48f_17.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_17.office check_ebafe9aca48f_17.remit = .yes :=
  seen_iff check_ebafe9aca48f_17 e
example : tests check_ebafe9aca48f_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十七条（节选）　复检机构与初检机构不得为同一机构。
机构身份与禁止事项记录
-/
def check_ebafe9aca48f_27 : Rule :=
  ⟨"复检机构与初检机构", "为同一机构", .prohibition⟩
theorem rule_ebafe9aca48f_27 (e : Evidence) :
    review check_ebafe9aca48f_27 e = finding check_ebafe9aca48f_27.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_27.office check_ebafe9aca48f_27.remit = .yes :=
  seen_iff check_ebafe9aca48f_27 e
example : tests check_ebafe9aca48f_27 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十五条（节选）　各级人民政府及有关部门应当加强消费引导，普及乳制品营养知识，倡导科学食用乳制品。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_35 : Rule :=
  ⟨"各级人民政府及有关部门", "加强消费引导，普及乳制品营养知识，倡导科学食用乳制品", .duty⟩
theorem rule_ebafe9aca48f_35 (e : Evidence) :
    review check_ebafe9aca48f_35 e = finding check_ebafe9aca48f_35.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_35.office check_ebafe9aca48f_35.remit = .yes :=
  seen_iff check_ebafe9aca48f_35 e
example : tests check_ebafe9aca48f_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十六条（节选）　县级以上人民政府应当统筹各类饲草资源，因地制宜挖掘饲草生产潜力，优化种植结构，推动建立种养结合、多元发展的生产模式，增强饲草供应量与奶牛养殖规模的适配度，提高饲草供应保障能力。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_36 : Rule :=
  ⟨"县级以上人民政府", "统筹各类饲草资源，因地制宜挖掘饲草生产潜力，优化种植结构，推动建立种养结合、多元发展的生产模式，增强饲草供应量与奶牛养殖规模的适配度，提高饲草供应保障能力", .duty⟩
theorem rule_ebafe9aca48f_36 (e : Evidence) :
    review check_ebafe9aca48f_36 e = finding check_ebafe9aca48f_36.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_36.office check_ebafe9aca48f_36.remit = .yes :=
  seen_iff check_ebafe9aca48f_36 e
example : tests check_ebafe9aca48f_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门应当支持苜蓿、青贮玉米等主要饲草生产全程机械化应用，提高高效种植、低损收获、精细加工等机械化水平，提升优质饲草产品产出率。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_39 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "支持苜蓿、青贮玉米等主要饲草生产全程机械化应用，提高高效种植、低损收获、精细加工等机械化水平，提升优质饲草产品产出率", .duty⟩
theorem rule_ebafe9aca48f_39 (e : Evidence) :
    review check_ebafe9aca48f_39 e = finding check_ebafe9aca48f_39.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_39.office check_ebafe9aca48f_39.remit = .yes :=
  seen_iff check_ebafe9aca48f_39 e
example : tests check_ebafe9aca48f_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十条（节选）　县级以上人民政府及其有关部门应当健全饲草流通、配送体系，鼓励发展专业化饲草收贮配送企业、合作组织等，推动饲草种植、加工、配送服务一体化建设。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "健全饲草流通、配送体系，鼓励发展专业化饲草收贮配送企业、合作组织等，推动饲草种植、加工、配送服务一体化建设", .duty⟩
theorem rule_ebafe9aca48f_40 (e : Evidence) :
    review check_ebafe9aca48f_40 e = finding check_ebafe9aca48f_40.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_40.office check_ebafe9aca48f_40.remit = .yes :=
  seen_iff check_ebafe9aca48f_40 e
example : tests check_ebafe9aca48f_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门应当加大奶产业科技创新投入力度，推进奶产业科技成果转化和应用。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_44 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加大奶产业科技创新投入力度，推进奶产业科技成果转化和应用", .duty⟩
theorem rule_ebafe9aca48f_44 (e : Evidence) :
    review check_ebafe9aca48f_44 e = finding check_ebafe9aca48f_44.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_44.office check_ebafe9aca48f_44.remit = .yes :=
  seen_iff check_ebafe9aca48f_44 e
example : tests check_ebafe9aca48f_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门应当引导、支持奶产业与特色旅游、休闲度假、观光体验等产业融合发展，鼓励创建生态观光牧场、奶产业科技馆等新业态新模式，提升奶产业综合效益。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_46 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "引导、支持奶产业与特色旅游、休闲度假、观光体验等产业融合发展，鼓励创建生态观光牧场、奶产业科技馆等新业态新模式，提升奶产业综合效益", .duty⟩
theorem rule_ebafe9aca48f_46 (e : Evidence) :
    review check_ebafe9aca48f_46 e = finding check_ebafe9aca48f_46.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_46.office check_ebafe9aca48f_46.remit = .yes :=
  seen_iff check_ebafe9aca48f_46 e
example : tests check_ebafe9aca48f_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十七条（节选）　各级人民政府及有关部门应当引导乳制品生产企业、奶牛养殖场、农民专业合作社等经营主体建立健全联农带农机制，通过订单收购、股份合作、奶牛托管、提供就业等方式带动农民共享奶产业增值收益。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_47 : Rule :=
  ⟨"各级人民政府及有关部门", "引导乳制品生产企业、奶牛养殖场、农民专业合作社等经营主体建立健全联农带农机制，通过订单收购、股份合作、奶牛托管、提供就业等方式带动农民共享奶产业增值收益", .duty⟩
theorem rule_ebafe9aca48f_47 (e : Evidence) :
    review check_ebafe9aca48f_47 e = finding check_ebafe9aca48f_47.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_47.office check_ebafe9aca48f_47.remit = .yes :=
  seen_iff check_ebafe9aca48f_47 e
example : tests check_ebafe9aca48f_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十九条（节选）　县级以上人民政府水行政主管部门应当根据本行政区域取用水总量控制指标，统筹饲草生产、奶牛养殖等奶产业发展用水。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_49 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "根据本行政区域取用水总量控制指标，统筹饲草生产、奶牛养殖等奶产业发展用水", .duty⟩
theorem rule_ebafe9aca48f_49 (e : Evidence) :
    review check_ebafe9aca48f_49 e = finding check_ebafe9aca48f_49.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_49.office check_ebafe9aca48f_49.remit = .yes :=
  seen_iff check_ebafe9aca48f_49 e
example : tests check_ebafe9aca48f_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十二条（节选）　县级以上人民政府及其有关部门应当加强奶产业诚信体系建设，依法实行守信激励和失信惩戒制度，及时将相关信用记录纳入信用信息共享平台。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_52 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强奶产业诚信体系建设，依法实行守信激励和失信惩戒制度，及时将相关信用记录纳入信用信息共享平台", .duty⟩
theorem rule_ebafe9aca48f_52 (e : Evidence) :
    review check_ebafe9aca48f_52 e = finding check_ebafe9aca48f_52.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_52.office check_ebafe9aca48f_52.remit = .yes :=
  seen_iff check_ebafe9aca48f_52 e
example : tests check_ebafe9aca48f_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十三条（节选）　县级以上人民政府农业农村、市场监督管理等部门应当加强生鲜乳和乳制品生产加工、储存运输、经营销售等环节的质量安全监督管理，创新监督管理方式，加大监督管理力度，确保生鲜乳和乳制品质量安全。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_53 : Rule :=
  ⟨"县级以上人民政府农业农村、市场监督管理等部门", "加强生鲜乳和乳制品生产加工、储存运输、经营销售等环节的质量安全监督管理，创新监督管理方式，加大监督管理力度，确保生鲜乳和乳制品质量安全", .duty⟩
theorem rule_ebafe9aca48f_53 (e : Evidence) :
    review check_ebafe9aca48f_53 e = finding check_ebafe9aca48f_53.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_53.office check_ebafe9aca48f_53.remit = .yes :=
  seen_iff check_ebafe9aca48f_53 e
example : tests check_ebafe9aca48f_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十四条（节选）　县级以上人民政府市场监督管理部门应当加强对生鲜乳收购、销售过程中压级压价、价格欺诈、价格串通等不正当价格行为的监督检查。
机构身份与应办事项记录
-/
def check_ebafe9aca48f_54 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "加强对生鲜乳收购、销售过程中压级压价、价格欺诈、价格串通等不正当价格行为的监督检查", .duty⟩
theorem rule_ebafe9aca48f_54 (e : Evidence) :
    review check_ebafe9aca48f_54 e = finding check_ebafe9aca48f_54.role true ↔ e.sameCase = true ∧
    e.identity check_ebafe9aca48f_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebafe9aca48f_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebafe9aca48f_54.office check_ebafe9aca48f_54.remit = .yes :=
  seen_iff check_ebafe9aca48f_54 e
example : tests check_ebafe9aca48f_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五条（节选）　县级以上人民政府应当将妇女发展规划纳入本行政区域的国民经济和社会发展计划，并将妇女权益保障工作经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_16696bd43dac_5 : Rule :=
  ⟨"县级以上人民政府", "将妇女发展规划纳入本行政区域的国民经济和社会发展计划，并将妇女权益保障工作经费纳入本级财政预算", .duty⟩
theorem rule_16696bd43dac_5 (e : Evidence) :
    review check_16696bd43dac_5 e = finding check_16696bd43dac_5.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_5.office check_16696bd43dac_5.remit = .yes :=
  seen_iff check_16696bd43dac_5 e
example : tests check_16696bd43dac_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第八条（节选）　工会、共产主义青年团、残疾人联合会等其他有关社会团体应当在各自职责范围内开展妇女权益保障工作。
机构身份与应办事项记录
-/
def check_16696bd43dac_8 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等其他有关社会团体", "在各自职责范围内开展妇女权益保障工作", .duty⟩
theorem rule_16696bd43dac_8 (e : Evidence) :
    review check_16696bd43dac_8 e = finding check_16696bd43dac_8.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_8.office check_16696bd43dac_8.remit = .yes :=
  seen_iff check_16696bd43dac_8 e
example : tests check_16696bd43dac_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十五条（节选）　县级以上人民政府及其组成部门、社会团体、国有企业和事业单位应当配备适当数量的女性领导成员，并有一定数量的女性正职领导。
机构身份与应办事项记录
-/
def check_16696bd43dac_15 : Rule :=
  ⟨"县级以上人民政府及其组成部门、社会团体、国有企业和事业单位", "配备适当数量的女性领导成员，并有一定数量的女性正职领导", .duty⟩
theorem rule_16696bd43dac_15 (e : Evidence) :
    review check_16696bd43dac_15 e = finding check_16696bd43dac_15.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_15.office check_16696bd43dac_15.remit = .yes :=
  seen_iff check_16696bd43dac_15 e
example : tests check_16696bd43dac_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十六条（节选）　各级妇女联合会可以向国家机关、社会团体、企业事业单位推荐女干部和女性管理人员。
机构身份与可选事项记录
-/
def check_16696bd43dac_16 : Rule :=
  ⟨"各级妇女联合会", "向国家机关、社会团体、企业事业单位推荐女干部和女性管理人员", .permission⟩
theorem rule_16696bd43dac_16 (e : Evidence) :
    review check_16696bd43dac_16 e = finding check_16696bd43dac_16.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_16.office check_16696bd43dac_16.remit = .yes :=
  seen_iff check_16696bd43dac_16 e
example : tests check_16696bd43dac_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十七条（节选）　企业事业单位的工会组织应当设立女职工委员会或者女职工委员，并为其履行职责提供必要条件。
机构身份与应办事项记录
-/
def check_16696bd43dac_17 : Rule :=
  ⟨"企业事业单位的工会组织", "设立女职工委员会或者女职工委员，并为其履行职责提供必要条件", .duty⟩
theorem rule_16696bd43dac_17 (e : Evidence) :
    review check_16696bd43dac_17 e = finding check_16696bd43dac_17.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_17.office check_16696bd43dac_17.remit = .yes :=
  seen_iff check_16696bd43dac_17 e
example : tests check_16696bd43dac_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十八条（节选）　村民委员会、居民委员会应当建立妇女议事制度，畅通妇女权益诉求通道，为妇女表达诉求、参与基层民主自治创造条件，提供便利。
机构身份与应办事项记录
-/
def check_16696bd43dac_18 : Rule :=
  ⟨"村民委员会、居民委员会", "建立妇女议事制度，畅通妇女权益诉求通道，为妇女表达诉求、参与基层民主自治创造条件，提供便利", .duty⟩
theorem rule_16696bd43dac_18 (e : Evidence) :
    review check_16696bd43dac_18 e = finding check_16696bd43dac_18.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_18.office check_16696bd43dac_18.remit = .yes :=
  seen_iff check_16696bd43dac_18 e
example : tests check_16696bd43dac_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十九条（节选）　基层人民法院可以提请本级人民代表大会常务委员会任命符合条件的妇女担任人民陪审员。
机构身份与可选事项记录
-/
def check_16696bd43dac_19 : Rule :=
  ⟨"基层人民法院", "提请本级人民代表大会常务委员会任命符合条件的妇女担任人民陪审员", .permission⟩
theorem rule_16696bd43dac_19 (e : Evidence) :
    review check_16696bd43dac_19 e = finding check_16696bd43dac_19.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_19.office check_16696bd43dac_19.remit = .yes :=
  seen_iff check_16696bd43dac_19 e
example : tests check_16696bd43dac_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和其他组织应当保障妇女平等享有接受文化教育、享受基本公共文化服务和开展文化体育活动的权利。
机构身份与应办事项记录
-/
def check_16696bd43dac_20 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和其他组织", "保障妇女平等享有接受文化教育、享受基本公共文化服务和开展文化体育活动的权利", .duty⟩
theorem rule_16696bd43dac_20 (e : Evidence) :
    review check_16696bd43dac_20 e = finding check_16696bd43dac_20.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_20.office check_16696bd43dac_20.remit = .yes :=
  seen_iff check_16696bd43dac_20 e
example : tests check_16696bd43dac_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十一条（节选）　各级人民政府和有关部门、学校应当采取有效措施，加强学龄前女性儿童学前教育，保证生活困难、残疾、留守和流动人口中的适龄女性儿童少年接受并完成义务教育，保障符合入学条件的女性接受高中阶段教育和高等教育。
机构身份与应办事项记录
-/
def check_16696bd43dac_21 : Rule :=
  ⟨"各级人民政府和有关部门、学校", "采取有效措施，加强学龄前女性儿童学前教育，保证生活困难、残疾、留守和流动人口中的适龄女性儿童少年接受并完成义务教育，保障符合入学条件的女性接受高中阶段教育和高等教育", .duty⟩
theorem rule_16696bd43dac_21 (e : Evidence) :
    review check_16696bd43dac_21 e = finding check_16696bd43dac_21.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_21.office check_16696bd43dac_21.remit = .yes :=
  seen_iff check_16696bd43dac_21 e
example : tests check_16696bd43dac_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十三条（节选）　各级人民政府和有关部门应当根据城乡妇女的需要，组织妇女接受文化教育、就业创业指导、职业教育和技能培训，并优先安排符合条件的产后返岗妇女、失业妇女、农村留守妇女、残疾妇女、单亲母亲等参加指导和教育培训。
机构身份与应办事项记录
-/
def check_16696bd43dac_23 : Rule :=
  ⟨"各级人民政府和有关部门", "根据城乡妇女的需要，组织妇女接受文化教育、就业创业指导、职业教育和技能培训，并优先安排符合条件的产后返岗妇女、失业妇女、农村留守妇女、残疾妇女、单亲母亲等参加指导和教育培训", .duty⟩
theorem rule_16696bd43dac_23 (e : Evidence) :
    review check_16696bd43dac_23 e = finding check_16696bd43dac_23.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_23.office check_16696bd43dac_23.remit = .yes :=
  seen_iff check_16696bd43dac_23 e
example : tests check_16696bd43dac_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十四条（节选）　各级人民政府和有关部门应当通过保障专项经费、购买服务等方式加强家庭教育指导工作。
机构身份与应办事项记录
-/
def check_16696bd43dac_24 : Rule :=
  ⟨"各级人民政府和有关部门", "通过保障专项经费、购买服务等方式加强家庭教育指导工作", .duty⟩
theorem rule_16696bd43dac_24 (e : Evidence) :
    review check_16696bd43dac_24 e = finding check_16696bd43dac_24.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_24.office check_16696bd43dac_24.remit = .yes :=
  seen_iff check_16696bd43dac_24 e
example : tests check_16696bd43dac_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十五条（节选）　各级人民政府应当促进和保障妇女充分就业创业。
机构身份与应办事项记录
-/
def check_16696bd43dac_25 : Rule :=
  ⟨"各级人民政府", "促进和保障妇女充分就业创业", .duty⟩
theorem rule_16696bd43dac_25 (e : Evidence) :
    review check_16696bd43dac_25 e = finding check_16696bd43dac_25.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_25.office check_16696bd43dac_25.remit = .yes :=
  seen_iff check_16696bd43dac_25 e
example : tests check_16696bd43dac_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十八条（节选）　女职工比例较高的用人单位应当根据女职工的需要，建立女职工卫生室、孕妇休息室、哺乳室等设施，为经期、孕期、哺乳期的女职工提供便利。
机构身份与应办事项记录
-/
def check_16696bd43dac_28 : Rule :=
  ⟨"女职工比例较高的用人单位", "根据女职工的需要，建立女职工卫生室、孕妇休息室、哺乳室等设施，为经期、孕期、哺乳期的女职工提供便利", .duty⟩
theorem rule_16696bd43dac_28 (e : Evidence) :
    review check_16696bd43dac_28 e = finding check_16696bd43dac_28.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_28.office check_16696bd43dac_28.remit = .yes :=
  seen_iff check_16696bd43dac_28 e
example : tests check_16696bd43dac_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第二十九条（节选）　各级人民政府和有关部门应当按照规定为经济困难的妇女提供住院分娩救助，逐步实行免费住院分娩。
机构身份与应办事项记录
-/
def check_16696bd43dac_29 : Rule :=
  ⟨"各级人民政府和有关部门", "按照规定为经济困难的妇女提供住院分娩救助，逐步实行免费住院分娩", .duty⟩
theorem rule_16696bd43dac_29 (e : Evidence) :
    review check_16696bd43dac_29 e = finding check_16696bd43dac_29.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_29.office check_16696bd43dac_29.remit = .yes :=
  seen_iff check_16696bd43dac_29 e
example : tests check_16696bd43dac_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十条（节选）　国家机关、社会团体、企业事业单位应当每年组织女职工进行妇科保健检查。
机构身份与应办事项记录
-/
def check_16696bd43dac_30 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", "每年组织女职工进行妇科保健检查", .duty⟩
theorem rule_16696bd43dac_30 (e : Evidence) :
    review check_16696bd43dac_30 e = finding check_16696bd43dac_30.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_30.office check_16696bd43dac_30.remit = .yes :=
  seen_iff check_16696bd43dac_30 e
example : tests check_16696bd43dac_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十二条（节选）　各级人民政府和有关部门应当确保经济困难的单亲母亲、失独母亲、残疾妇女、失能和独居的老年妇女、农村留守妇女等特殊妇女群体享有相应的权益保障，并为其提供必要的生活救助和关爱服务。
机构身份与应办事项记录
-/
def check_16696bd43dac_32 : Rule :=
  ⟨"各级人民政府和有关部门", "确保经济困难的单亲母亲、失独母亲、残疾妇女、失能和独居的老年妇女、农村留守妇女等特殊妇女群体享有相应的权益保障，并为其提供必要的生活救助和关爱服务", .duty⟩
theorem rule_16696bd43dac_32 (e : Evidence) :
    review check_16696bd43dac_32 e = finding check_16696bd43dac_32.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_32.office check_16696bd43dac_32.remit = .yes :=
  seen_iff check_16696bd43dac_32 e
example : tests check_16696bd43dac_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十七条（节选）　确权部门应当依法登记、确认妇女的财产权益。
机构身份与应办事项记录
-/
def check_16696bd43dac_37 : Rule :=
  ⟨"确权部门", "依法登记、确认妇女的财产权益", .duty⟩
theorem rule_16696bd43dac_37 (e : Evidence) :
    review check_16696bd43dac_37 e = finding check_16696bd43dac_37.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_37.office check_16696bd43dac_37.remit = .yes :=
  seen_iff check_16696bd43dac_37 e
example : tests check_16696bd43dac_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和其他组织应当依法保障妇女的人格尊严和人身权利不受侵害。
机构身份与应办事项记录
-/
def check_16696bd43dac_40 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和其他组织", "依法保障妇女的人格尊严和人身权利不受侵害", .duty⟩
theorem rule_16696bd43dac_40 (e : Evidence) :
    review check_16696bd43dac_40 e = finding check_16696bd43dac_40.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_40.office check_16696bd43dac_40.remit = .yes :=
  seen_iff check_16696bd43dac_40 e
example : tests check_16696bd43dac_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十三条（节选）　用人单位应当采取有效措施，预防和制止工作人员或者其他人员利用职权、从属关系和其他便利条件对妇女实施性骚扰。
机构身份与应办事项记录
-/
def check_16696bd43dac_43 : Rule :=
  ⟨"用人单位", "采取有效措施，预防和制止工作人员或者其他人员利用职权、从属关系和其他便利条件对妇女实施性骚扰", .duty⟩
theorem rule_16696bd43dac_43 (e : Evidence) :
    review check_16696bd43dac_43 e = finding check_16696bd43dac_43.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_43.office check_16696bd43dac_43.remit = .yes :=
  seen_iff check_16696bd43dac_43 e
example : tests check_16696bd43dac_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十八条（节选）　各级人民政府应当倡导文明进步的婚姻家庭新风尚，采取有效措施遏制高额彩礼。
机构身份与应办事项记录
-/
def check_16696bd43dac_48 : Rule :=
  ⟨"各级人民政府", "倡导文明进步的婚姻家庭新风尚，采取有效措施遏制高额彩礼", .duty⟩
theorem rule_16696bd43dac_48 (e : Evidence) :
    review check_16696bd43dac_48 e = finding check_16696bd43dac_48.role true ↔ e.sameCase = true ∧
    e.identity check_16696bd43dac_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16696bd43dac_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16696bd43dac_48.office check_16696bd43dac_48.remit = .yes :=
  seen_iff check_16696bd43dac_48 e
example : tests check_16696bd43dac_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十一条（节选）　生产经营单位应当建立安全风险分级管控制度，结合本单位类型和特点，全方位、全过程辨识生产工艺、设备设施、作业环境、人员行为和管理体系等方面存在的安全风险，开展安全风险评估，确定安全风险等级。
机构身份与应办事项记录
-/
def check_8f7023be3ad0_31 : Rule :=
  ⟨"生产经营单位", "建立安全风险分级管控制度，结合本单位类型和特点，全方位、全过程辨识生产工艺、设备设施、作业环境、人员行为和管理体系等方面存在的安全风险，开展安全风险评估，确定安全风险等级", .duty⟩
theorem rule_8f7023be3ad0_31 (e : Evidence) :
    review check_8f7023be3ad0_31 e = finding check_8f7023be3ad0_31.role true ↔ e.sameCase = true ∧
    e.identity check_8f7023be3ad0_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8f7023be3ad0_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8f7023be3ad0_31.office check_8f7023be3ad0_31.remit = .yes :=
  seen_iff check_8f7023be3ad0_31 e
example : tests check_8f7023be3ad0_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十二条（节选）　县级以上人民政府应当建立健全安全风险评估与论证机制，按照安全风险管控要求科学合理确定企业选址和基础设施建设、居民生活区空间布局。
机构身份与应办事项记录
-/
def check_8f7023be3ad0_42 : Rule :=
  ⟨"县级以上人民政府", "建立健全安全风险评估与论证机制，按照安全风险管控要求科学合理确定企业选址和基础设施建设、居民生活区空间布局", .duty⟩
theorem rule_8f7023be3ad0_42 (e : Evidence) :
    review check_8f7023be3ad0_42 e = finding check_8f7023be3ad0_42.role true ↔ e.sameCase = true ∧
    e.identity check_8f7023be3ad0_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8f7023be3ad0_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8f7023be3ad0_42.office check_8f7023be3ad0_42.remit = .yes :=
  seen_iff check_8f7023be3ad0_42 e
example : tests check_8f7023be3ad0_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十八条（节选）　有关部门和机构应当对存在失信行为的生产经营单位及其有关从业人员采取加大执法检查频次、暂停项目审批、上调有关保险费率、行业或者职业禁入等联合惩戒措施，并向社会公示。
机构身份与应办事项记录
-/
def check_8f7023be3ad0_48 : Rule :=
  ⟨"有关部门和机构", "对存在失信行为的生产经营单位及其有关从业人员采取加大执法检查频次、暂停项目审批、上调有关保险费率、行业或者职业禁入等联合惩戒措施，并向社会公示", .duty⟩
theorem rule_8f7023be3ad0_48 (e : Evidence) :
    review check_8f7023be3ad0_48 e = finding check_8f7023be3ad0_48.role true ↔ e.sameCase = true ∧
    e.identity check_8f7023be3ad0_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8f7023be3ad0_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8f7023be3ad0_48.office check_8f7023be3ad0_48.remit = .yes :=
  seen_iff check_8f7023be3ad0_48 e
example : tests check_8f7023be3ad0_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第九条（节选）　各级人民政府应当加强宗教工作，完善县（市、区）、乡（镇、街道）、村（居）民委员会三级宗教工作网络和乡（镇、街道）、村（居）民委员会两级宗教治理责任制，保障工作力量和必要的工作条件。
机构身份与应办事项记录
-/
def check_cb084507879e_9 : Rule :=
  ⟨"各级人民政府", "加强宗教工作，完善县（市、区）、乡（镇、街道）、村（居）民委员会三级宗教工作网络和乡（镇、街道）、村（居）民委员会两级宗教治理责任制，保障工作力量和必要的工作条件", .duty⟩
theorem rule_cb084507879e_9 (e : Evidence) :
    review check_cb084507879e_9 e = finding check_cb084507879e_9.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_9.office check_cb084507879e_9.remit = .yes :=
  seen_iff check_cb084507879e_9 e
example : tests check_cb084507879e_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十三条（节选）　县级人民政府宗教事务部门应当按照自治区规定的标准，对宗教活动场所统一编号，统一制作标识牌，指导宗教活动场所在规定位置统一悬挂，将相关信息录入宗教信息管理平台，实行动态管理，保证信息的及时、准确、完整。
机构身份与应办事项记录
-/
def check_cb084507879e_23 : Rule :=
  ⟨"县级人民政府宗教事务部门", "按照自治区规定的标准，对宗教活动场所统一编号，统一制作标识牌，指导宗教活动场所在规定位置统一悬挂，将相关信息录入宗教信息管理平台，实行动态管理，保证信息的及时、准确、完整", .duty⟩
theorem rule_cb084507879e_23 (e : Evidence) :
    review check_cb084507879e_23 e = finding check_cb084507879e_23.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_23.office check_cb084507879e_23.remit = .yes :=
  seen_iff check_cb084507879e_23 e
example : tests check_cb084507879e_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十七条（节选）　县级以上人民政府应当加强对宗教活动场所新建、改建、扩建及异地重建的管理，分类有序推进宗教活动场所布局合理。
机构身份与应办事项记录
-/
def check_cb084507879e_27 : Rule :=
  ⟨"县级以上人民政府", "加强对宗教活动场所新建、改建、扩建及异地重建的管理，分类有序推进宗教活动场所布局合理", .duty⟩
theorem rule_cb084507879e_27 (e : Evidence) :
    review check_cb084507879e_27 e = finding check_cb084507879e_27.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_27.office check_cb084507879e_27.remit = .yes :=
  seen_iff check_cb084507879e_27 e
example : tests check_cb084507879e_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十四条（节选）　县级人民政府宗教事务部门应当牵头协调开展非法朝觐活动综合治理工作，做好政策法规宣传和教育引导，依法制止非法朝觐活动。
机构身份与应办事项记录
-/
def check_cb084507879e_44 : Rule :=
  ⟨"县级人民政府宗教事务部门", "牵头协调开展非法朝觐活动综合治理工作，做好政策法规宣传和教育引导，依法制止非法朝觐活动", .duty⟩
theorem rule_cb084507879e_44 (e : Evidence) :
    review check_cb084507879e_44 e = finding check_cb084507879e_44.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_44.office check_cb084507879e_44.remit = .yes :=
  seen_iff check_cb084507879e_44 e
example : tests check_cb084507879e_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第四十八条（节选）　获得互联网宗教信息服务行政许可的组织应当遵守互联网信息管理的法律法规和国家有关规定，贯彻党的宗教工作理论和方针政策，弘扬社会主义核心价值观，坚持我国宗教独立自主自办的原则，坚持我国宗教中国化方向，坚持正确的舆论导向，坚决抵制不良风气和低俗内容，维护国家利益和公共利益，维护宗教和顺、社会和谐、民族和睦。
机构身份与应办事项记录
-/
def check_cb084507879e_48 : Rule :=
  ⟨"获得互联网宗教信息服务行政许可的组织", "遵守互联网信息管理的法律法规和国家有关规定，贯彻党的宗教工作理论和方针政策，弘扬社会主义核心价值观，坚持我国宗教独立自主自办的原则，坚持我国宗教中国化方向，坚持正确的舆论导向，坚决抵制不良风气和低俗内容，维护国家利益和公共利益，维护宗教和顺、社会和谐、民族和睦", .duty⟩
theorem rule_cb084507879e_48 (e : Evidence) :
    review check_cb084507879e_48 e = finding check_cb084507879e_48.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_48.office check_cb084507879e_48.remit = .yes :=
  seen_iff check_cb084507879e_48 e
example : tests check_cb084507879e_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十五条（节选）　政府有关部门可以组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计。
机构身份与可选事项记录
-/
def check_cb084507879e_55 : Rule :=
  ⟨"政府有关部门", "组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计", .permission⟩
theorem rule_cb084507879e_55 (e : Evidence) :
    review check_cb084507879e_55 e = finding check_cb084507879e_55.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_55.office check_cb084507879e_55.remit = .yes :=
  seen_iff check_cb084507879e_55 e
example : tests check_cb084507879e_55 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十二条（节选）　各级人民政府应当支持宗教团体依法依章程开展工作，建立健全内部管理制度，加强自身建设，开展学习交流，履行好法律、法规、规章规定的职能。
机构身份与应办事项记录
-/
def check_cb084507879e_62 : Rule :=
  ⟨"各级人民政府", "支持宗教团体依法依章程开展工作，建立健全内部管理制度，加强自身建设，开展学习交流，履行好法律、法规、规章规定的职能", .duty⟩
theorem rule_cb084507879e_62 (e : Evidence) :
    review check_cb084507879e_62 e = finding check_cb084507879e_62.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_62.office check_cb084507879e_62.remit = .yes :=
  seen_iff check_cb084507879e_62 e
example : tests check_cb084507879e_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十四条（节选）　宗教事务部门可以对举报非法宗教活动的人员进行奖励。
机构身份与可选事项记录
-/
def check_cb084507879e_64 : Rule :=
  ⟨"宗教事务部门", "对举报非法宗教活动的人员进行奖励", .permission⟩
theorem rule_cb084507879e_64 (e : Evidence) :
    review check_cb084507879e_64 e = finding check_cb084507879e_64.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_64.office check_cb084507879e_64.remit = .yes :=
  seen_iff check_cb084507879e_64 e
example : tests check_cb084507879e_64 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十五条（节选）　县级以上人民政府应当推进宗教事务联合执法、综合执法。
机构身份与应办事项记录
-/
def check_cb084507879e_65 : Rule :=
  ⟨"县级以上人民政府", "推进宗教事务联合执法、综合执法", .duty⟩
theorem rule_cb084507879e_65 (e : Evidence) :
    review check_cb084507879e_65 e = finding check_cb084507879e_65.role true ↔ e.sameCase = true ∧
    e.identity check_cb084507879e_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb084507879e_65.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb084507879e_65.office check_cb084507879e_65.remit = .yes :=
  seen_iff check_cb084507879e_65 e
example : tests check_cb084507879e_65 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第七条（节选）　任命机关应当及时作出接受其辞职的决定。
机构身份与应办事项记录
-/
def check_da67b11b6fa3_7 : Rule :=
  ⟨"任命机关", "及时作出接受其辞职的决定", .duty⟩
theorem rule_da67b11b6fa3_7 (e : Evidence) :
    review check_da67b11b6fa3_7 e = finding check_da67b11b6fa3_7.role true ↔ e.sameCase = true ∧
    e.identity check_da67b11b6fa3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da67b11b6fa3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da67b11b6fa3_7.office check_da67b11b6fa3_7.remit = .yes :=
  seen_iff check_da67b11b6fa3_7 e
example : tests check_da67b11b6fa3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十九条（节选）　选举委员会应当根据各选区选民分布状况，按照方便选民投票的原则设立投票站，进行选举。
机构身份与应办事项记录
-/
def check_da67b11b6fa3_39 : Rule :=
  ⟨"选举委员会", "根据各选区选民分布状况，按照方便选民投票的原则设立投票站，进行选举", .duty⟩
theorem rule_da67b11b6fa3_39 (e : Evidence) :
    review check_da67b11b6fa3_39 e = finding check_da67b11b6fa3_39.role true ↔ e.sameCase = true ∧
    e.identity check_da67b11b6fa3_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da67b11b6fa3_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da67b11b6fa3_39.office check_da67b11b6fa3_39.remit = .yes :=
  seen_iff check_da67b11b6fa3_39 e
example : tests check_da67b11b6fa3_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第五条（节选）　县级以上地方人民政府农业农村主管部门负责本行政区域内农产品质量安全的监督管理工作。
机构身份与职责记录
-/
def check_06422e514f3a_5 : Rule :=
  ⟨"县级以上地方人民政府农业农村主管部门", "本行政区域内农产品质量安全的监督管理工作", .responsible⟩
theorem rule_06422e514f3a_5 (e : Evidence) :
    review check_06422e514f3a_5 e = finding check_06422e514f3a_5.role true ↔ e.sameCase = true ∧
    e.identity check_06422e514f3a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06422e514f3a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06422e514f3a_5.office check_06422e514f3a_5.remit = .yes :=
  seen_iff check_06422e514f3a_5 e
example : tests check_06422e514f3a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第六条（节选）　各级人民政府应当引导和支持农产品生产者、经营者依法成立或者加入农民专业合作社和农产品行业协会，并为其生产经营活动提供指导和帮助，监督其执行农产品质量安全标准。
机构身份与应办事项记录
-/
def check_06422e514f3a_6 : Rule :=
  ⟨"各级人民政府", "引导和支持农产品生产者、经营者依法成立或者加入农民专业合作社和农产品行业协会，并为其生产经营活动提供指导和帮助，监督其执行农产品质量安全标准", .duty⟩
theorem rule_06422e514f3a_6 (e : Evidence) :
    review check_06422e514f3a_6 e = finding check_06422e514f3a_6.role true ↔ e.sameCase = true ∧
    e.identity check_06422e514f3a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06422e514f3a_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06422e514f3a_6.office check_06422e514f3a_6.remit = .yes :=
  seen_iff check_06422e514f3a_6 e
example : tests check_06422e514f3a_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十四条（节选）　接到报告的农业农村和生态环境主管部门应当立即到达现场调查处理，同时报告本级人民政府。
机构身份与应办事项记录
-/
def check_06422e514f3a_14 : Rule :=
  ⟨"接到报告的农业农村和生态环境主管部门", "立即到达现场调查处理，同时报告本级人民政府", .duty⟩
theorem rule_06422e514f3a_14 (e : Evidence) :
    review check_06422e514f3a_14 e = finding check_06422e514f3a_14.role true ↔ e.sameCase = true ∧
    e.identity check_06422e514f3a_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06422e514f3a_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06422e514f3a_14.office check_06422e514f3a_14.remit = .yes :=
  seen_iff check_06422e514f3a_14 e
example : tests check_06422e514f3a_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十七条（节选）　农产品生产企业、农民专业合作社应当保证其销售的农产品符合农产品质量安全标准，并开具承诺达标合格证。
机构身份与应办事项记录
-/
def check_06422e514f3a_27 : Rule :=
  ⟨"农产品生产企业、农民专业合作社", "保证其销售的农产品符合农产品质量安全标准，并开具承诺达标合格证", .duty⟩
theorem rule_06422e514f3a_27 (e : Evidence) :
    review check_06422e514f3a_27 e = finding check_06422e514f3a_27.role true ↔ e.sameCase = true ∧
    e.identity check_06422e514f3a_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06422e514f3a_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06422e514f3a_27.office check_06422e514f3a_27.remit = .yes :=
  seen_iff check_06422e514f3a_27 e
example : tests check_06422e514f3a_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十五条（节选）　县级以上人民政府农业农村主管部门负责农产品从种植养殖环节到进入批发、零售市场或者生产加工企业前的质量安全监督管理。
机构身份与职责记录
-/
def check_06422e514f3a_35 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "农产品从种植养殖环节到进入批发、零售市场或者生产加工企业前的质量安全监督管理", .responsible⟩
theorem rule_06422e514f3a_35 (e : Evidence) :
    review check_06422e514f3a_35 e = finding check_06422e514f3a_35.role true ↔ e.sameCase = true ∧
    e.identity check_06422e514f3a_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06422e514f3a_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06422e514f3a_35.office check_06422e514f3a_35.remit = .yes :=
  seen_iff check_06422e514f3a_35 e
example : tests check_06422e514f3a_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第四十条（节选）　县级以上人民政府农业农村主管部门和市场监督管理部门应当对农产品、农业投入品生产者和销售者违法行为进行记录。
机构身份与应办事项记录
-/
def check_06422e514f3a_40 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门和市场监督管理部门", "对农产品、农业投入品生产者和销售者违法行为进行记录", .duty⟩
theorem rule_06422e514f3a_40 (e : Evidence) :
    review check_06422e514f3a_40 e = finding check_06422e514f3a_40.role true ↔ e.sameCase = true ∧
    e.identity check_06422e514f3a_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06422e514f3a_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06422e514f3a_40.office check_06422e514f3a_40.remit = .yes :=
  seen_iff check_06422e514f3a_40 e
example : tests check_06422e514f3a_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四条（节选）　县级以上人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_4 : Rule :=
  ⟨"县级以上人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", .duty⟩
theorem rule_b4591d5a5cb1_4 (e : Evidence) :
    review check_b4591d5a5cb1_4 e = finding check_b4591d5a5cb1_4.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_4.office check_b4591d5a5cb1_4.remit = .yes :=
  seen_iff check_b4591d5a5cb1_4 e
example : tests check_b4591d5a5cb1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五条（节选）　常务委员会应当运用代表之家、代表联络站、基层联系点等方式，扩大人民代表大会代表和人民群众对监督工作的参与。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_5 : Rule :=
  ⟨"常务委员会", "运用代表之家、代表联络站、基层联系点等方式，扩大人民代表大会代表和人民群众对监督工作的参与", .duty⟩
theorem rule_b4591d5a5cb1_5 (e : Evidence) :
    review check_b4591d5a5cb1_5 e = finding check_b4591d5a5cb1_5.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_5.office check_b4591d5a5cb1_5.remit = .yes :=
  seen_iff check_b4591d5a5cb1_5 e
example : tests check_b4591d5a5cb1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十一条（节选）　常务委员会应当围绕建设黄河流域生态保护和高质量发展先行区、铸牢中华民族共同体意识示范区，根据本行政区域的实际，选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地确定年度监督议题。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_11 : Rule :=
  ⟨"常务委员会", "围绕建设黄河流域生态保护和高质量发展先行区、铸牢中华民族共同体意识示范区，根据本行政区域的实际，选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地确定年度监督议题", .duty⟩
theorem rule_b4591d5a5cb1_11 (e : Evidence) :
    review check_b4591d5a5cb1_11 e = finding check_b4591d5a5cb1_11.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_11.office check_b4591d5a5cb1_11.remit = .yes :=
  seen_iff check_b4591d5a5cb1_11 e
example : tests check_b4591d5a5cb1_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十二条（节选）　人民政府、监察委员会、人民法院和人民检察院可以向本级人民代表大会常务委员会要求报告专项工作或者提出对有关法律法规以及相关的法律制度实施情况进行执法检查的建议。
机构身份与可选事项记录
-/
def check_b4591d5a5cb1_12 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院", "向本级人民代表大会常务委员会要求报告专项工作或者提出对有关法律法规以及相关的法律制度实施情况进行执法检查的建议", .permission⟩
theorem rule_b4591d5a5cb1_12 (e : Evidence) :
    review check_b4591d5a5cb1_12 e = finding check_b4591d5a5cb1_12.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_12.office check_b4591d5a5cb1_12.remit = .yes :=
  seen_iff check_b4591d5a5cb1_12 e
example : tests check_b4591d5a5cb1_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十四条（节选）　主任会议可以根据工作需要对监督工作计划作出适当调整。
机构身份与可选事项记录
-/
def check_b4591d5a5cb1_14 : Rule :=
  ⟨"主任会议", "根据工作需要对监督工作计划作出适当调整", .permission⟩
theorem rule_b4591d5a5cb1_14 (e : Evidence) :
    review check_b4591d5a5cb1_14 e = finding check_b4591d5a5cb1_14.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_14.office check_b4591d5a5cb1_14.remit = .yes :=
  seen_iff check_b4591d5a5cb1_14 e
example : tests check_b4591d5a5cb1_14 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十五条（节选）　主任会议可以决定将调查研究报告印发常务委员会会议或者提请常务委员会审议。
机构身份与可选事项记录
-/
def check_b4591d5a5cb1_15 : Rule :=
  ⟨"主任会议", "决定将调查研究报告印发常务委员会会议或者提请常务委员会审议", .permission⟩
theorem rule_b4591d5a5cb1_15 (e : Evidence) :
    review check_b4591d5a5cb1_15 e = finding check_b4591d5a5cb1_15.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_15.office check_b4591d5a5cb1_15.remit = .yes :=
  seen_iff check_b4591d5a5cb1_15 e
example : tests check_b4591d5a5cb1_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十一条（节选）　常务委员会可以安排参加视察或者专题调查研究的代表列席常务委员会会议，听取专项工作报告，提出意见。
机构身份与可选事项记录
-/
def check_b4591d5a5cb1_21 : Rule :=
  ⟨"常务委员会", "安排参加视察或者专题调查研究的代表列席常务委员会会议，听取专项工作报告，提出意见", .permission⟩
theorem rule_b4591d5a5cb1_21 (e : Evidence) :
    review check_b4591d5a5cb1_21 e = finding check_b4591d5a5cb1_21.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_21.office check_b4591d5a5cb1_21.remit = .yes :=
  seen_iff check_b4591d5a5cb1_21 e
example : tests check_b4591d5a5cb1_21 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十条（节选）　常务委员会应当对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_30 : Rule :=
  ⟨"常务委员会", "对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度", .duty⟩
theorem rule_b4591d5a5cb1_30 (e : Evidence) :
    review check_b4591d5a5cb1_30 e = finding check_b4591d5a5cb1_30.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_30.office check_b4591d5a5cb1_30.remit = .yes :=
  seen_iff check_b4591d5a5cb1_30 e
example : tests check_b4591d5a5cb1_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十一条（节选）　常务委员会应当对政府债务进行监督，建立健全政府债务管理情况报告制度。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_31 : Rule :=
  ⟨"常务委员会", "对政府债务进行监督，建立健全政府债务管理情况报告制度", .duty⟩
theorem rule_b4591d5a5cb1_31 (e : Evidence) :
    review check_b4591d5a5cb1_31 e = finding check_b4591d5a5cb1_31.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_31.office check_b4591d5a5cb1_31.remit = .yes :=
  seen_iff check_b4591d5a5cb1_31 e
example : tests check_b4591d5a5cb1_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十二条（节选）　常务委员会应当对金融工作进行监督，建立健全金融工作情况报告制度。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_32 : Rule :=
  ⟨"常务委员会", "对金融工作进行监督，建立健全金融工作情况报告制度", .duty⟩
theorem rule_b4591d5a5cb1_32 (e : Evidence) :
    review check_b4591d5a5cb1_32 e = finding check_b4591d5a5cb1_32.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_32.office check_b4591d5a5cb1_32.remit = .yes :=
  seen_iff check_b4591d5a5cb1_32 e
example : tests check_b4591d5a5cb1_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十三条（节选）　县级以上人民政府应当支持本级人民代表大会常务委员会开展联网监督。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_33 : Rule :=
  ⟨"县级以上人民政府", "支持本级人民代表大会常务委员会开展联网监督", .duty⟩
theorem rule_b4591d5a5cb1_33 (e : Evidence) :
    review check_b4591d5a5cb1_33 e = finding check_b4591d5a5cb1_33.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_33.office check_b4591d5a5cb1_33.remit = .yes :=
  seen_iff check_b4591d5a5cb1_33 e
example : tests check_b4591d5a5cb1_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十五条（节选）　设区的市人民代表大会常务委员会应当将检查情况书面报送自治区人民代表大会常务委员会。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_35 : Rule :=
  ⟨"设区的市人民代表大会常务委员会", "将检查情况书面报送自治区人民代表大会常务委员会", .duty⟩
theorem rule_b4591d5a5cb1_35 (e : Evidence) :
    review check_b4591d5a5cb1_35 e = finding check_b4591d5a5cb1_35.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_35.office check_b4591d5a5cb1_35.remit = .yes :=
  seen_iff check_b4591d5a5cb1_35 e
example : tests check_b4591d5a5cb1_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十二条（节选）　常务委员会应当每年听取和审议备案审查工作情况报告。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_42 : Rule :=
  ⟨"常务委员会", "每年听取和审议备案审查工作情况报告", .duty⟩
theorem rule_b4591d5a5cb1_42 (e : Evidence) :
    review check_b4591d5a5cb1_42 e = finding check_b4591d5a5cb1_42.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_42.office check_b4591d5a5cb1_42.remit = .yes :=
  seen_iff check_b4591d5a5cb1_42 e
example : tests check_b4591d5a5cb1_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十四条（节选）　常务委员会办事机构应当及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员。
机构身份与应办事项记录
-/
def check_b4591d5a5cb1_44 : Rule :=
  ⟨"常务委员会办事机构", "及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员", .duty⟩
theorem rule_b4591d5a5cb1_44 (e : Evidence) :
    review check_b4591d5a5cb1_44 e = finding check_b4591d5a5cb1_44.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_44.office check_b4591d5a5cb1_44.remit = .yes :=
  seen_iff check_b4591d5a5cb1_44 e
example : tests check_b4591d5a5cb1_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十五条（节选）　主任会议可以决定由受质询机关在常务委员会会议或者有关专门委员会会议上口头答复，或者由受质询机关书面答复。
机构身份与可选事项记录
-/
def check_b4591d5a5cb1_45 : Rule :=
  ⟨"主任会议", "决定由受质询机关在常务委员会会议或者有关专门委员会会议上口头答复，或者由受质询机关书面答复", .permission⟩
theorem rule_b4591d5a5cb1_45 (e : Evidence) :
    review check_b4591d5a5cb1_45 e = finding check_b4591d5a5cb1_45.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_45.office check_b4591d5a5cb1_45.remit = .yes :=
  seen_iff check_b4591d5a5cb1_45 e
example : tests check_b4591d5a5cb1_45 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五十二条（节选）　主任会议可以决定将执行决议情况的报告提请常务委员会会议审议。
机构身份与可选事项记录
-/
def check_b4591d5a5cb1_52 : Rule :=
  ⟨"主任会议", "决定将执行决议情况的报告提请常务委员会会议审议", .permission⟩
theorem rule_b4591d5a5cb1_52 (e : Evidence) :
    review check_b4591d5a5cb1_52 e = finding check_b4591d5a5cb1_52.role true ↔ e.sameCase = true ∧
    e.identity check_b4591d5a5cb1_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4591d5a5cb1_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4591d5a5cb1_52.office check_b4591d5a5cb1_52.remit = .yes :=
  seen_iff check_b4591d5a5cb1_52 e
example : tests check_b4591d5a5cb1_52 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第四条（节选）　县级以上基层群众自治指导监督部门负责指导和监督城市基层群众自治工作。
机构身份与职责记录
-/
def check_db5c74670888_4 : Rule :=
  ⟨"县级以上基层群众自治指导监督部门", "指导和监督城市基层群众自治工作", .responsible⟩
theorem rule_db5c74670888_4 (e : Evidence) :
    review check_db5c74670888_4 e = finding check_db5c74670888_4.role true ↔ e.sameCase = true ∧
    e.identity check_db5c74670888_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db5c74670888_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db5c74670888_4.office check_db5c74670888_4.remit = .yes :=
  seen_iff check_db5c74670888_4 e
example : tests check_db5c74670888_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第十九条（节选）　居民委员会应当建立社区民主协商机制，根据协商议题内容和工作需要，合理确定协商形式和参与主体，规范协商程序，健全协商成果采纳、落实、反馈、公示、评价等制度。
机构身份与应办事项记录
-/
def check_db5c74670888_19 : Rule :=
  ⟨"居民委员会", "建立社区民主协商机制，根据协商议题内容和工作需要，合理确定协商形式和参与主体，规范协商程序，健全协商成果采纳、落实、反馈、公示、评价等制度", .duty⟩
theorem rule_db5c74670888_19 (e : Evidence) :
    review check_db5c74670888_19 e = finding check_db5c74670888_19.role true ↔ e.sameCase = true ∧
    e.identity check_db5c74670888_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db5c74670888_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db5c74670888_19.office check_db5c74670888_19.remit = .yes :=
  seen_iff check_db5c74670888_19 e
example : tests check_db5c74670888_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二十五条（节选）　县级以上人民政府应当对社区信息化建设进行统筹规划和实施，推进智慧社区建设，提高社区治理数字化智能化水平。
机构身份与应办事项记录
-/
def check_db5c74670888_25 : Rule :=
  ⟨"县级以上人民政府", "对社区信息化建设进行统筹规划和实施，推进智慧社区建设，提高社区治理数字化智能化水平", .duty⟩
theorem rule_db5c74670888_25 (e : Evidence) :
    review check_db5c74670888_25 e = finding check_db5c74670888_25.role true ↔ e.sameCase = true ∧
    e.identity check_db5c74670888_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db5c74670888_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db5c74670888_25.office check_db5c74670888_25.remit = .yes :=
  seen_iff check_db5c74670888_25 e
example : tests check_db5c74670888_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第六条（节选）　用人单位应当依法及时建立工会组织。
机构身份与应办事项记录
-/
def check_14a8966173ab_6 : Rule :=
  ⟨"用人单位", "依法及时建立工会组织", .duty⟩
theorem rule_14a8966173ab_6 (e : Evidence) :
    review check_14a8966173ab_6 e = finding check_14a8966173ab_6.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_6.office check_14a8966173ab_6.remit = .yes :=
  seen_iff check_14a8966173ab_6 e
example : tests check_14a8966173ab_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十条（节选）　其他企业可以设专职或者兼职工会主席、副主席，配备工会专职或者兼职工作人员。
机构身份与可选事项记录
-/
def check_14a8966173ab_10 : Rule :=
  ⟨"其他企业", "设专职或者兼职工会主席、副主席，配备工会专职或者兼职工作人员", .permission⟩
theorem rule_14a8966173ab_10 (e : Evidence) :
    review check_14a8966173ab_10 e = finding check_14a8966173ab_10.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_10.office check_14a8966173ab_10.remit = .yes :=
  seen_iff check_14a8966173ab_10 e
example : tests check_14a8966173ab_10 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十九条（节选）　产业工会组织可以代表职工与企业组织、企业代表进行平等协商，签订行业集体合同。
机构身份与可选事项记录
-/
def check_14a8966173ab_19 : Rule :=
  ⟨"产业工会组织", "代表职工与企业组织、企业代表进行平等协商，签订行业集体合同", .permission⟩
theorem rule_14a8966173ab_19 (e : Evidence) :
    review check_14a8966173ab_19 e = finding check_14a8966173ab_19.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_19.office check_14a8966173ab_19.remit = .yes :=
  seen_iff check_14a8966173ab_19 e
example : tests check_14a8966173ab_19 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十三条（节选）　上级工会应当及时会同劳动行政部门、有关主管部门了解情况，共同协商处理，尽快恢复生产、工作秩序。
机构身份与应办事项记录
-/
def check_14a8966173ab_23 : Rule :=
  ⟨"上级工会", "及时会同劳动行政部门、有关主管部门了解情况，共同协商处理，尽快恢复生产、工作秩序", .duty⟩
theorem rule_14a8966173ab_23 (e : Evidence) :
    review check_14a8966173ab_23 e = finding check_14a8966173ab_23.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_23.office check_14a8966173ab_23.remit = .yes :=
  seen_iff check_14a8966173ab_23 e
example : tests check_14a8966173ab_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十五条（节选）　县级以上地方总工会和有条件的基层工会可以设立法律咨询服务机构，为工会组织和职工提供有关法律、法规、政策方面的咨询服务，帮助职工依法维护权益。
机构身份与可选事项记录
-/
def check_14a8966173ab_25 : Rule :=
  ⟨"县级以上地方总工会和有条件的基层工会", "设立法律咨询服务机构，为工会组织和职工提供有关法律、法规、政策方面的咨询服务，帮助职工依法维护权益", .permission⟩
theorem rule_14a8966173ab_25 (e : Evidence) :
    review check_14a8966173ab_25 e = finding check_14a8966173ab_25.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_25.office check_14a8966173ab_25.remit = .yes :=
  seen_iff check_14a8966173ab_25 e
example : tests check_14a8966173ab_25 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十条（节选）　县级以上人民政府与本级工会、政府所属部门与同级产业工会应当建立联席会议制度，通报有关工会工作的重要部署，协调解决工会反映的意见和要求。
机构身份与应办事项记录
-/
def check_14a8966173ab_30 : Rule :=
  ⟨"县级以上人民政府与本级工会、政府所属部门与同级产业工会", "建立联席会议制度，通报有关工会工作的重要部署，协调解决工会反映的意见和要求", .duty⟩
theorem rule_14a8966173ab_30 (e : Evidence) :
    review check_14a8966173ab_30 e = finding check_14a8966173ab_30.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_30.office check_14a8966173ab_30.remit = .yes :=
  seen_iff check_14a8966173ab_30 e
example : tests check_14a8966173ab_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十一条（节选）　县级以上人民政府劳动行政部门应当会同本级工会和企业方面的代表，建立劳动关系三方协商机制。
机构身份与应办事项记录
-/
def check_14a8966173ab_31 : Rule :=
  ⟨"县级以上人民政府劳动行政部门", "会同本级工会和企业方面的代表，建立劳动关系三方协商机制", .duty⟩
theorem rule_14a8966173ab_31 (e : Evidence) :
    review check_14a8966173ab_31 e = finding check_14a8966173ab_31.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_31.office check_14a8966173ab_31.remit = .yes :=
  seen_iff check_14a8966173ab_31 e
example : tests check_14a8966173ab_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十二条（节选）　集体企业的工会委员会应当支持和组织职工参加民主管理和民主监督，维护职工选举和罢免管理人员、决定经营管理的重大问题的权力。
机构身份与应办事项记录
-/
def check_14a8966173ab_32 : Rule :=
  ⟨"集体企业的工会委员会", "支持和组织职工参加民主管理和民主监督，维护职工选举和罢免管理人员、决定经营管理的重大问题的权力", .duty⟩
theorem rule_14a8966173ab_32 (e : Evidence) :
    review check_14a8966173ab_32 e = finding check_14a8966173ab_32.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_32.office check_14a8966173ab_32.remit = .yes :=
  seen_iff check_14a8966173ab_32 e
example : tests check_14a8966173ab_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三十七条（节选）　财政拨款的机关、事业单位应当将工会经费列入单位年度经费预算。
机构身份与应办事项记录
-/
def check_14a8966173ab_37 : Rule :=
  ⟨"财政拨款的机关、事业单位", "将工会经费列入单位年度经费预算", .duty⟩
theorem rule_14a8966173ab_37 (e : Evidence) :
    review check_14a8966173ab_37 e = finding check_14a8966173ab_37.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_37.office check_14a8966173ab_37.remit = .yes :=
  seen_iff check_14a8966173ab_37 e
example : tests check_14a8966173ab_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四十条（节选）　各级工会组织应当建立经费审查委员会。
机构身份与应办事项记录
-/
def check_14a8966173ab_40 : Rule :=
  ⟨"各级工会组织", "建立经费审查委员会", .duty⟩
theorem rule_14a8966173ab_40 (e : Evidence) :
    review check_14a8966173ab_40 e = finding check_14a8966173ab_40.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_40.office check_14a8966173ab_40.remit = .yes :=
  seen_iff check_14a8966173ab_40 e
example : tests check_14a8966173ab_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四十一条（节选）　县级以上地方总工会、产业工会及其具有社会团体法人资格的基层工会可以依法兴办为职工服务的企业、事业单位，其财产受法律保护。
机构身份与可选事项记录
-/
def check_14a8966173ab_41 : Rule :=
  ⟨"县级以上地方总工会、产业工会及其具有社会团体法人资格的基层工会", "依法兴办为职工服务的企业、事业单位，其财产受法律保护", .permission⟩
theorem rule_14a8966173ab_41 (e : Evidence) :
    review check_14a8966173ab_41 e = finding check_14a8966173ab_41.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_41.office check_14a8966173ab_41.remit = .yes :=
  seen_iff check_14a8966173ab_41 e
example : tests check_14a8966173ab_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四十二条（节选）　县级以上人民政府和用人单位应当为本级工会和本单位工会办公、开展活动提供必要的设施、活动场所以及其他物质条件。
机构身份与应办事项记录
-/
def check_14a8966173ab_42 : Rule :=
  ⟨"县级以上人民政府和用人单位", "为本级工会和本单位工会办公、开展活动提供必要的设施、活动场所以及其他物质条件", .duty⟩
theorem rule_14a8966173ab_42 (e : Evidence) :
    review check_14a8966173ab_42 e = finding check_14a8966173ab_42.role true ↔ e.sameCase = true ∧
    e.identity check_14a8966173ab_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14a8966173ab_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14a8966173ab_42.office check_14a8966173ab_42.remit = .yes :=
  seen_iff check_14a8966173ab_42 e
example : tests check_14a8966173ab_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
