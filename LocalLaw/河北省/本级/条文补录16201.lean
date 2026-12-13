import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十二条（节选）　省人民政府负责塞罕坝森林草原防火总体工作，加强组织领导，建立省际联防联控协调机制，制定和采取有效防火措施，健全防火责任制和追究制度。
分句明示机构与承办事项
-/
def check_53829ec33b70_12 : Rule :=
  ⟨"省人民政府", "负责塞罕坝森林草原防火总体工作，加强组织领导，建立省际联防联控协调机制，制定和采取有效防火措施，健全防火责任制和追究制度", .responsible⟩
theorem rule_53829ec33b70_12 (e : Evidence) :
    review check_53829ec33b70_12 e = finding check_53829ec33b70_12.role true ↔ e.sameCase = true ∧
    e.identity check_53829ec33b70_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_53829ec33b70_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_53829ec33b70_12.office check_53829ec33b70_12.remit = .yes :=
  seen_iff check_53829ec33b70_12 e
example : tests check_53829ec33b70_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第三条（节选）　检察机关依法办理生态环境和资源保护、食品药品安全、国有土地使用权出让、国有财产保护、英雄烈士保护等领域公益诉讼案件；
分句明示机构与承办事项
-/
def check_8d9f8ee866f8_3 : Rule :=
  ⟨"检察机关", "依法办理生态环境和资源保护、食品药品安全、国有土地使用权出让、国有财产保护、英雄烈士保护等领域公益诉讼案件", .responsible⟩
theorem rule_8d9f8ee866f8_3 (e : Evidence) :
    review check_8d9f8ee866f8_3 e = finding check_8d9f8ee866f8_3.role true ↔ e.sameCase = true ∧
    e.identity check_8d9f8ee866f8_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8d9f8ee866f8_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8d9f8ee866f8_3.office check_8d9f8ee866f8_3.remit = .yes :=
  seen_iff check_8d9f8ee866f8_3 e
example : tests check_8d9f8ee866f8_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第二十六条（节选）　地方铁路运输的旅客票价率和货物、行李运价率实行政府指导价或者政府定价，竞争性领域实行市场调节价。
分句明示机构与承办事项
-/
def check_7f664a7cd69b_26 : Rule :=
  ⟨"地方铁路运输的旅客票价率和货物、行李运价率实行政府", "指导价或者政府定价，竞争性领域实行市场调节价", .responsible⟩
theorem rule_7f664a7cd69b_26 (e : Evidence) :
    review check_7f664a7cd69b_26 e = finding check_7f664a7cd69b_26.role true ↔ e.sameCase = true ∧
    e.identity check_7f664a7cd69b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f664a7cd69b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f664a7cd69b_26.office check_7f664a7cd69b_26.remit = .yes :=
  seen_iff check_7f664a7cd69b_26 e
example : tests check_7f664a7cd69b_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第十八条（节选）　市场监督管理部门负责对学校的特种设备安全、学校集中用餐食品安全、学校及其周边食品经营者的经营活动依法实施监督管理，及时公布日常监督检查结果、违法行为查处等情况，配合学校主管部门对学校采购的学生日常生活用品、食品、药品等产品的质量实施监督，指导、监督学校落实食品药品安全责任。
分句明示机构与承办事项
-/
def check_e731cc5329d4_18 : Rule :=
  ⟨"市场监督管理部门", "负责对学校的特种设备安全、学校集中用餐食品安全、学校及其周边食品经营者的经营活动依法实施监督管理，及时公布日常监督检查结果、违法行为查处等情况，配合学校主管部门对学校采购的学生日常生活用品、食品、药品等产品的质量实施监督，指导、监督学校落实食品药品安全责任", .responsible⟩
theorem rule_e731cc5329d4_18 (e : Evidence) :
    review check_e731cc5329d4_18 e = finding check_e731cc5329d4_18.role true ↔ e.sameCase = true ∧
    e.identity check_e731cc5329d4_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e731cc5329d4_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e731cc5329d4_18.office check_e731cc5329d4_18.remit = .yes :=
  seen_iff check_e731cc5329d4_18 e
example : tests check_e731cc5329d4_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二十一条（节选）　县级以上人民政府征兵办公室根据需要，按照国家有关规定采取政府购买公共信息与宣传、信息化、后勤服务等方式开展征兵辅助工作。
分句明示机构与承办事项
-/
def check_e6db9c955604_21 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "根据需要，按照国家有关规定采取政府购买公共信息与宣传、信息化、后勤服务等方式开展征兵辅助工作", .responsible⟩
theorem rule_e6db9c955604_21 (e : Evidence) :
    review check_e6db9c955604_21 e = finding check_e6db9c955604_21.role true ↔ e.sameCase = true ∧
    e.identity check_e6db9c955604_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6db9c955604_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6db9c955604_21.office check_e6db9c955604_21.remit = .yes :=
  seen_iff check_e6db9c955604_21 e
example : tests check_e6db9c955604_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二十四条（节选）　县级以上人民政府公安、卫生健康、医疗保障、教育、人力资源社会保障等部门按照职责分工，对应征公民的政治态度和现实表现、既往病史和健康现状、文化程度和专业技能等信息进行初步核查。
分句明示机构与承办事项
-/
def check_e6db9c955604_24 : Rule :=
  ⟨"县级以上人民政府公安、卫生健康、医疗保障、教育、人力资源社会保障等部门", "按照职责分工，对应征公民的政治态度和现实表现、既往病史和健康现状、文化程度和专业技能等信息进行初步核查", .responsible⟩
theorem rule_e6db9c955604_24 (e : Evidence) :
    review check_e6db9c955604_24 e = finding check_e6db9c955604_24.role true ↔ e.sameCase = true ∧
    e.identity check_e6db9c955604_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6db9c955604_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6db9c955604_24.office check_e6db9c955604_24.remit = .yes :=
  seen_iff check_e6db9c955604_24 e
example : tests check_e6db9c955604_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第六条（节选）　县级以上人民政府生态环境主管部门会同公安、交通运输、市场监督管理、商务、住房城乡建设、水行政、工业和信息化、农业农村、城市管理、发展改革等部门，依托政务数据共享平台建立包含基础数据、定期排放检验、监督抽测、超标处罚、维修治理等信息在内的机动车和非道路移动机械排放污染防治信息系统，实现资源整合、信息共享、实时更新。
分句明示机构与承办事项
-/
def check_a72f1bb9e6b2_6 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "会同公安、交通运输、市场监督管理、商务、住房城乡建设、水行政、工业和信息化、农业农村、城市管理、发展改革等部门，依托政务数据共享平台建立包含基础数据、定期排放检验、监督抽测、超标处罚、维修治理等信息在内的机动车和非道路移动机械排放污染防治信息系统，实现资源整合、信息共享、实时更新", .responsible⟩
theorem rule_a72f1bb9e6b2_6 (e : Evidence) :
    review check_a72f1bb9e6b2_6 e = finding check_a72f1bb9e6b2_6.role true ↔ e.sameCase = true ∧
    e.identity check_a72f1bb9e6b2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a72f1bb9e6b2_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a72f1bb9e6b2_6.office check_a72f1bb9e6b2_6.remit = .yes :=
  seen_iff check_a72f1bb9e6b2_6 e
example : tests check_a72f1bb9e6b2_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第八条（节选）　准备结婚的男女双方须持本人身份证明到设区的市人民政府卫生行政部门审定的医疗保健机构进行婚前医学检查。
分句明示机构与承办事项
-/
def check_78aeaaba71f9_8 : Rule :=
  ⟨"准备结婚的男女双方须持本人身份证明到设区的市人民政府卫生行政部门", "审定的医疗保健机构进行婚前医学检查", .responsible⟩
theorem rule_78aeaaba71f9_8 (e : Evidence) :
    review check_78aeaaba71f9_8 e = finding check_78aeaaba71f9_8.role true ↔ e.sameCase = true ∧
    e.identity check_78aeaaba71f9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78aeaaba71f9_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78aeaaba71f9_8.office check_78aeaaba71f9_8.remit = .yes :=
  seen_iff check_78aeaaba71f9_8 e
example : tests check_78aeaaba71f9_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第十八条（节选）　医疗保健机构根据检查结果提出医学意见。
分句明示机构与承办事项
-/
def check_78aeaaba71f9_18 : Rule :=
  ⟨"医疗保健机构", "根据检查结果提出医学意见", .responsible⟩
theorem rule_78aeaaba71f9_18 (e : Evidence) :
    review check_78aeaaba71f9_18 e = finding check_78aeaaba71f9_18.role true ↔ e.sameCase = true ∧
    e.identity check_78aeaaba71f9_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78aeaaba71f9_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78aeaaba71f9_18.office check_78aeaaba71f9_18.remit = .yes :=
  seen_iff check_78aeaaba71f9_18 e
example : tests check_78aeaaba71f9_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十九条（节选）　省人民政府根据需要制定低空经济相关发展规划，完善支持政策措施，鼓励低空经济领域技术创新，促进低空经济发展。
分句明示机构与承办事项
-/
def check_31b9e74b77e8_29 : Rule :=
  ⟨"省人民政府", "根据需要制定低空经济相关发展规划，完善支持政策措施，鼓励低空经济领域技术创新，促进低空经济发展", .responsible⟩
theorem rule_31b9e74b77e8_29 (e : Evidence) :
    review check_31b9e74b77e8_29 e = finding check_31b9e74b77e8_29.role true ↔ e.sameCase = true ∧
    e.identity check_31b9e74b77e8_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31b9e74b77e8_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31b9e74b77e8_29.office check_31b9e74b77e8_29.remit = .yes :=
  seen_iff check_31b9e74b77e8_29 e
example : tests check_31b9e74b77e8_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十条（节选）　规模较大的开发区、工业园区、仓储物流区的管理单位根据需要建立专职消防队，纳入全省消防救援体系。
分句明示机构与承办事项
-/
def check_7f6d626aee9b_50 : Rule :=
  ⟨"规模较大的开发区、工业园区、仓储物流区的管理单位", "根据需要建立专职消防队，纳入全省消防救援体系", .responsible⟩
theorem rule_7f6d626aee9b_50 (e : Evidence) :
    review check_7f6d626aee9b_50 e = finding check_7f6d626aee9b_50.role true ↔ e.sameCase = true ∧
    e.identity check_7f6d626aee9b_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f6d626aee9b_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f6d626aee9b_50.office check_7f6d626aee9b_50.remit = .yes :=
  seen_iff check_7f6d626aee9b_50 e
example : tests check_7f6d626aee9b_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第五条（节选）　生态环境主管部门对本行政区域内的港口污染防治工作实施统一监督管理。
分句明示机构与承办事项
-/
def check_abfd3a490c9c_5 : Rule :=
  ⟨"生态环境主管部门", "对本行政区域内的港口污染防治工作实施统一监督管理", .responsible⟩
theorem rule_abfd3a490c9c_5 (e : Evidence) :
    review check_abfd3a490c9c_5 e = finding check_abfd3a490c9c_5.role true ↔ e.sameCase = true ∧
    e.identity check_abfd3a490c9c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abfd3a490c9c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abfd3a490c9c_5.office check_abfd3a490c9c_5.remit = .yes :=
  seen_iff check_abfd3a490c9c_5 e
example : tests check_abfd3a490c9c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第五条（节选）　县级以上人民政府领导本行政区域内的献血工作，保障献血工作经费，将献血工作纳入本级医疗卫生服务体系规划，建立献血工作目标责任制，健全献血工作协调机制，组织有关部门按照职责分工共同做好献血工作。
分句明示机构与承办事项
-/
def check_f605177db084_5 : Rule :=
  ⟨"县级以上人民政府", "领导本行政区域内的献血工作，保障献血工作经费，将献血工作纳入本级医疗卫生服务体系规划，建立献血工作目标责任制，健全献血工作协调机制，组织有关部门按照职责分工共同做好献血工作", .responsible⟩
theorem rule_f605177db084_5 (e : Evidence) :
    review check_f605177db084_5 e = finding check_f605177db084_5.role true ↔ e.sameCase = true ∧
    e.identity check_f605177db084_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f605177db084_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f605177db084_5.office check_f605177db084_5.remit = .yes :=
  seen_iff check_f605177db084_5 e
example : tests check_f605177db084_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第六条（节选）　发展改革、教育、科学技术、公安、司法行政、财政、人力资源社会保障、自然资源、住房城乡建设、交通运输、文化和旅游、广播电视、林业和草原等部门按照各自职责做好献血相关工作。
分句明示机构与承办事项
-/
def check_f605177db084_6 : Rule :=
  ⟨"发展改革、教育、科学技术、公安、司法行政、财政、人力资源社会保障、自然资源、住房城乡建设、交通运输、文化和旅游、广播电视、林业和草原等部门", "按照各自职责做好献血相关工作", .responsible⟩
theorem rule_f605177db084_6 (e : Evidence) :
    review check_f605177db084_6 e = finding check_f605177db084_6.role true ↔ e.sameCase = true ∧
    e.identity check_f605177db084_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f605177db084_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f605177db084_6.office check_f605177db084_6.remit = .yes :=
  seen_iff check_f605177db084_6 e
example : tests check_f605177db084_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第四条（节选）　各级人民政府领导查禁赌博的工作，督促和检查本条例的实施。
分句明示机构与承办事项
-/
def check_993d59fb52a0_4 : Rule :=
  ⟨"各级人民政府", "领导查禁赌博的工作，督促和检查本条例的实施", .responsible⟩
theorem rule_993d59fb52a0_4 (e : Evidence) :
    review check_993d59fb52a0_4 e = finding check_993d59fb52a0_4.role true ↔ e.sameCase = true ∧
    e.identity check_993d59fb52a0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_993d59fb52a0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_993d59fb52a0_4.office check_993d59fb52a0_4.remit = .yes :=
  seen_iff check_993d59fb52a0_4 e
example : tests check_993d59fb52a0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第四条（节选）　县级以上人民代表大会审查本级总预算草案及本级总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_7de628630cf4_4 : Rule :=
  ⟨"县级以上人民代表大会", "审查本级总预算草案及本级总预算执行情况的报告", .responsible⟩
theorem rule_7de628630cf4_4 (e : Evidence) :
    review check_7de628630cf4_4 e = finding check_7de628630cf4_4.role true ↔ e.sameCase = true ∧
    e.identity check_7de628630cf4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7de628630cf4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7de628630cf4_4.office check_7de628630cf4_4.remit = .yes :=
  seen_iff check_7de628630cf4_4 e
example : tests check_7de628630cf4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第五条（节选）　县级以上人民代表大会常务委员会预算工作机构（以下简称人大常委会预算工作机构）协助本级人大财政经济委员会承担本级人民代表大会及其常务委员会审查预算草案初步方案及上一年预算执行情况、预算调整初步方案、决算草案和监督预算执行、政府债务、审计工作及审计查出问题整改等方面的具体工作；
分句明示机构与承办事项
-/
def check_7de628630cf4_5 : Rule :=
  ⟨"县级以上人民代表大会常务委员会预算工作机构（以下简称人大常委会预算工作机构）协助本级人大财政经济委员会", "承担本级人民代表大会及其常务委员会审查预算草案初步方案及上一年预算执行情况、预算调整初步方案、决算草案和监督预算执行、政府债务、审计工作及审计查出问题整改等方面的具体工作", .responsible⟩
theorem rule_7de628630cf4_5 (e : Evidence) :
    review check_7de628630cf4_5 e = finding check_7de628630cf4_5.role true ↔ e.sameCase = true ∧
    e.identity check_7de628630cf4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7de628630cf4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7de628630cf4_5.office check_7de628630cf4_5.remit = .yes :=
  seen_iff check_7de628630cf4_5 e
example : tests check_7de628630cf4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
