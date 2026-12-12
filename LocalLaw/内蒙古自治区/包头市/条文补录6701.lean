import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_3cb1c0258161_60 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_3cb1c0258161_60 (e : Evidence) :
    review check_3cb1c0258161_60 e = .matched ↔ backed check_3cb1c0258161_60 e :=
  matched_iff check_3cb1c0258161_60 e
example : tests check_3cb1c0258161_60 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第二十条（节选）　行政区域界位、城镇街巷、住宅区、楼、院、自然村、主要道路和桥梁、纪念地、文物古迹、风景名胜、站、场和重要自然地理实体等地方应当设置地名标志。
同一记录办理事项核对
-/
def check_be39493878b4_20 : Rule :=
  ⟨"行政区域界位、城镇街巷、住宅区、楼、院、自然村、主要道路和桥梁、纪念地、文物古迹、风景名胜、站、场和重要自然地理实体等地方应当", false, .actSetUp, "地名标志"⟩
theorem rule_be39493878b4_20 (e : Evidence) :
    review check_be39493878b4_20 e = .matched ↔ backed check_be39493878b4_20 e :=
  matched_iff check_be39493878b4_20 e
example : tests check_be39493878b4_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第四十二条（节选）　有关单位和个人应当接受城市公共交通主管部门及其工作人员依法实施的监督检查，
同一记录办理事项核对
-/
def check_843d252c2bb0_42 : Rule :=
  ⟨"有关单位和个人应当", false, .actUndergo, "城市公共交通主管部门及其工作人员依法实施的监督检查"⟩
theorem rule_843d252c2bb0_42 (e : Evidence) :
    review check_843d252c2bb0_42 e = .matched ↔ backed check_843d252c2bb0_42 e :=
  matched_iff check_843d252c2bb0_42 e
example : tests check_843d252c2bb0_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十五条（节选）　在城市道路空间新建、改建、扩建相关设施时，凡是技术规范允许的，应当设置在地下。
同一记录办理事项核对
-/
def check_2adbdcce9b70_35 : Rule :=
  ⟨"在城市道路空间新建、改建、扩建相关设施时，凡是技术规范允许的，应当", false, .actSetUp, "在地下"⟩
theorem rule_2adbdcce9b70_35 (e : Evidence) :
    review check_2adbdcce9b70_35 e = .matched ↔ backed check_2adbdcce9b70_35 e :=
  matched_iff check_2adbdcce9b70_35 e
example : tests check_2adbdcce9b70_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四十五条（节选）　架设大型广告的，建设单位还应当出具相应的风载、荷载试验报告。
同一记录办理事项核对
-/
def check_2adbdcce9b70_45 : Rule :=
  ⟨"架设大型广告的，建设单位还应当", false, .actProvide, "相应的风载、荷载试验报告"⟩
theorem rule_2adbdcce9b70_45 (e : Evidence) :
    review check_2adbdcce9b70_45 e = .matched ↔ backed check_2adbdcce9b70_45 e :=
  matched_iff check_2adbdcce9b70_45 e
example : tests check_2adbdcce9b70_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第十六条（节选）　市、旗县区人民政府应当组织气象主管机构和有关部门，
同一记录办理事项核对
-/
def check_fbcaefad7311_16 : Rule :=
  ⟨"市、旗县区人民政府应当", false, .actOrganize, "气象主管机构和有关部门"⟩
theorem rule_fbcaefad7311_16 (e : Evidence) :
    review check_fbcaefad7311_16 e = .matched ↔ backed check_fbcaefad7311_16 e :=
  matched_iff check_fbcaefad7311_16 e
example : tests check_fbcaefad7311_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十条（节选）　市、旗县区人民政府，有关部门应当健全完善农村、牧区气象灾害防御设施，
同一记录办理事项核对
-/
def check_fbcaefad7311_20 : Rule :=
  ⟨"市、旗县区人民政府，有关部门应当", false, .actStrengthen, "完善农村、牧区气象灾害防御设施"⟩
theorem rule_fbcaefad7311_20 (e : Evidence) :
    review check_fbcaefad7311_20 e = .matched ↔ backed check_fbcaefad7311_20 e :=
  matched_iff check_fbcaefad7311_20 e
example : tests check_fbcaefad7311_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十条（节选）　河道整治项目应当编制工程建设方案，
同一记录办理事项核对
-/
def check_882f73f9d970_10 : Rule :=
  ⟨"河道整治项目应当", false, .actPrepare, "工程建设方案"⟩
theorem rule_882f73f9d970_10 (e : Evidence) :
    review check_882f73f9d970_10 e = .matched ↔ backed check_882f73f9d970_10 e :=
  matched_iff check_882f73f9d970_10 e
example : tests check_882f73f9d970_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第十九条（节选）　报纸、广播电视、网络等媒体应当设置健康教育栏目，
同一记录办理事项核对
-/
def check_a9f5e7c9cad1_19 : Rule :=
  ⟨"报纸、广播电视、网络等媒体应当", false, .actSetUp, "健康教育栏目"⟩
theorem rule_a9f5e7c9cad1_19 (e : Evidence) :
    review check_a9f5e7c9cad1_19 e = .matched ↔ backed check_a9f5e7c9cad1_19 e :=
  matched_iff check_a9f5e7c9cad1_19 e
example : tests check_a9f5e7c9cad1_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第九条（节选）　苏木乡镇人民政府、街道办事处应当建立禁牧、休牧区域管护制度，
同一记录办理事项核对
-/
def check_c10702ffd8f8_9 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处应当", false, .actBuild, "禁牧、休牧区域管护制度"⟩
theorem rule_c10702ffd8f8_9 (e : Evidence) :
    review check_c10702ffd8f8_9 e = .matched ↔ backed check_c10702ffd8f8_9 e :=
  matched_iff check_c10702ffd8f8_9 e
example : tests check_c10702ffd8f8_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第三条（节选）　市和长城所在地旗县区人民政府制定国民经济和社会发展规划、土地利用总体规划、城乡规划和相关专项规划，应当落实国家、自治区长城保护总体规划规定的保护措施。
同一记录办理事项核对
-/
def check_ba4ec63e8bdc_3 : Rule :=
  ⟨"市和长城所在地旗县区人民政府制定国民经济和社会发展规划、土地利用总体规划、城乡规划和相关专项规划，应当", false, .actImplement, "国家、自治区长城保护总体规划规定的保护措施"⟩
theorem rule_ba4ec63e8bdc_3 (e : Evidence) :
    review check_ba4ec63e8bdc_3 e = .matched ↔ backed check_ba4ec63e8bdc_3 e :=
  matched_iff check_ba4ec63e8bdc_3 e
example : tests check_ba4ec63e8bdc_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二十二条（节选）　辟为参观游览区的长城段落，其利用者应当接受文物主管部门的监督、检查、指导，
同一记录办理事项核对
-/
def check_ba4ec63e8bdc_22 : Rule :=
  ⟨"辟为参观游览区的长城段落，其利用者应当", false, .actUndergo, "文物主管部门的监督、检查、指导"⟩
theorem rule_ba4ec63e8bdc_22 (e : Evidence) :
    review check_ba4ec63e8bdc_22 e = .matched ↔ backed check_ba4ec63e8bdc_22 e :=
  matched_iff check_ba4ec63e8bdc_22 e
example : tests check_ba4ec63e8bdc_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
