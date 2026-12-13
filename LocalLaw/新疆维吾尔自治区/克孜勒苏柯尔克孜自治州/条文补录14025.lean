import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三条（节选）　城市供热工作应当坚持统筹规划、配套建设、协调发展、稳定供应、安全运行、规范服务、全面保障、节能环保的原则。
适用语境与履行义务
-/
def check_787e04958ef7_3 : Rule :=
  ⟨"城市供热工作", "城市供热工作", "", "坚持统筹规划、配套建设、协调发展、稳定供应、安全运行、规范服务、全面保障、节能环保的原则", .duty⟩
theorem rule_787e04958ef7_3 (e : Evidence) :
    review check_787e04958ef7_3 e = outcome check_787e04958ef7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_3.context = .yes ∧ e.party check_787e04958ef7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_3.action = .yes ∧ qualification check_787e04958ef7_3 e = .yes :=
  review_iff check_787e04958ef7_3 e
example : tests check_787e04958ef7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十一条（节选）　州、县（市）人民政府自然资源主管部门在审批建设项目用地时，应当按照城市供热专项规划预留城市供热基础设施建设用地。
适用语境与履行义务
-/
def check_787e04958ef7_11 : Rule :=
  ⟨"州、县（市）人民政府自然资源主管部门在审批建设项目用地时", "州、县（市）人民政府自然资源主管部门在审批建设项目用地时", "", "按照城市供热专项规划预留城市供热基础设施建设用地", .duty⟩
theorem rule_787e04958ef7_11 (e : Evidence) :
    review check_787e04958ef7_11 e = outcome check_787e04958ef7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_11.context = .yes ∧ e.party check_787e04958ef7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_11.action = .yes ∧ qualification check_787e04958ef7_11 e = .yes :=
  review_iff check_787e04958ef7_11 e
example : tests check_787e04958ef7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十二条（节选）　城区内新建、改建、扩建工程，其配套的供热设施应当与主体工程同时设计、同时施工、同时验收。
适用语境与履行义务
-/
def check_787e04958ef7_12 : Rule :=
  ⟨"城区内新建、改建、扩建工程", "其配套的供热设施", "", "与主体工程同时设计、同时施工、同时验收", .duty⟩
theorem rule_787e04958ef7_12 (e : Evidence) :
    review check_787e04958ef7_12 e = outcome check_787e04958ef7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_12.context = .yes ∧ e.party check_787e04958ef7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_12.action = .yes ∧ qualification check_787e04958ef7_12 e = .yes :=
  review_iff check_787e04958ef7_12 e
example : tests check_787e04958ef7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十条（节选）　从事供热经营服务活动的供热企业，应当依法取得特许经营许可证。
限定方式与履行义务
-/
def check_787e04958ef7_20 : Rule :=
  ⟨"从事供热经营服务活动的供热企业", "从事供热经营服务活动的供热企业", "依法", "取得特许经营许可证", .duty⟩
theorem rule_787e04958ef7_20 (e : Evidence) :
    review check_787e04958ef7_20 e = outcome check_787e04958ef7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_20.context = .yes ∧ e.party check_787e04958ef7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_20.action = .yes ∧ qualification check_787e04958ef7_20 e = .yes :=
  review_iff check_787e04958ef7_20 e
example : tests check_787e04958ef7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十四条（节选）　供热企业在供热期应当保证居民室内供暖温度不低于20摄氏度。
适用语境与履行义务
-/
def check_787e04958ef7_24 : Rule :=
  ⟨"供热企业在供热期", "供热企业在供热期", "", "保证居民室内供暖温度不低于20摄氏度", .duty⟩
theorem rule_787e04958ef7_24 (e : Evidence) :
    review check_787e04958ef7_24 e = outcome check_787e04958ef7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_24.context = .yes ∧ e.party check_787e04958ef7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_24.action = .yes ∧ qualification check_787e04958ef7_24 e = .yes :=
  review_iff check_787e04958ef7_24 e
example : tests check_787e04958ef7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第七条（节选）　机动车停车场建设应当进行交通影响评价。
适用语境与履行义务
-/
def check_f50eb2e5cae2_7 : Rule :=
  ⟨"机动车停车场建设", "机动车停车场建设", "", "进行交通影响评价", .duty⟩
theorem rule_f50eb2e5cae2_7 (e : Evidence) :
    review check_f50eb2e5cae2_7 e = outcome check_f50eb2e5cae2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50eb2e5cae2_7.context = .yes ∧ e.party check_f50eb2e5cae2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50eb2e5cae2_7.action = .yes ∧ qualification check_f50eb2e5cae2_7 e = .yes :=
  review_iff check_f50eb2e5cae2_7 e
example : tests check_f50eb2e5cae2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第十条（节选）　停车场应当按照有关规定，配建电动汽车充电设施或者预留建设安装条件。
适用语境与履行义务
-/
def check_f50eb2e5cae2_10 : Rule :=
  ⟨"停车场", "停车场", "", "按照有关规定，配建电动汽车充电设施或者预留建设安装条件", .duty⟩
theorem rule_f50eb2e5cae2_10 (e : Evidence) :
    review check_f50eb2e5cae2_10 e = outcome check_f50eb2e5cae2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50eb2e5cae2_10.context = .yes ∧ e.party check_f50eb2e5cae2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50eb2e5cae2_10.action = .yes ∧ qualification check_f50eb2e5cae2_10 e = .yes :=
  review_iff check_f50eb2e5cae2_10 e
example : tests check_f50eb2e5cae2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第十六条（节选）　鼓励燃气用户购买燃气综合保险服务，燃气经营企业不得强制用户购买或指定购买燃气综合保险服务。
适用语境与禁止行为
-/
def check_3751c6989b44_16 : Rule :=
  ⟨"鼓励燃气用户购买燃气综合保险服务", "燃气经营企业", "", "强制用户购买或指定购买燃气综合保险服务", .ban⟩
theorem rule_3751c6989b44_16 (e : Evidence) :
    review check_3751c6989b44_16 e = outcome check_3751c6989b44_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3751c6989b44_16.context = .yes ∧ e.party check_3751c6989b44_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3751c6989b44_16.action = .yes ∧ qualification check_3751c6989b44_16 e = .yes :=
  review_iff check_3751c6989b44_16 e
example : tests check_3751c6989b44_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第四条（节选）　绿色矿山建设应当贯穿于矿山的规划、设计、建设、运营和闭坑全过程。
适用语境与履行义务
-/
def check_fd538ac1607f_4 : Rule :=
  ⟨"绿色矿山建设", "绿色矿山建设", "", "贯穿于矿山的规划、设计、建设、运营和闭坑全过程", .duty⟩
theorem rule_fd538ac1607f_4 (e : Evidence) :
    review check_fd538ac1607f_4 e = outcome check_fd538ac1607f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd538ac1607f_4.context = .yes ∧ e.party check_fd538ac1607f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd538ac1607f_4.action = .yes ∧ qualification check_fd538ac1607f_4 e = .yes :=
  review_iff check_fd538ac1607f_4 e
example : tests check_fd538ac1607f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第十八条（节选）　矿业权人应当执行绿色勘查规范，采用新技术、新方法、新工艺、新设备最大限度避免或者减轻勘查活动对生态环境的扰动、污染和破坏，定期向矿山所在地县级以上自然资源主管部门报送地质勘查成果数据。
适用语境与履行义务
-/
def check_fd538ac1607f_18 : Rule :=
  ⟨"矿业权人", "矿业权人", "", "执行绿色勘查规范，采用新技术、新方法、新工艺、新设备最大限度避免或者减轻勘查活动对生态环境的扰动、污染和破坏，定期向矿山所在地县级以上自然资源主管部门报送地质勘查成果数据", .duty⟩
theorem rule_fd538ac1607f_18 (e : Evidence) :
    review check_fd538ac1607f_18 e = outcome check_fd538ac1607f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd538ac1607f_18.context = .yes ∧ e.party check_fd538ac1607f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd538ac1607f_18.action = .yes ∧ qualification check_fd538ac1607f_18 e = .yes :=
  review_iff check_fd538ac1607f_18 e
example : tests check_fd538ac1607f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第十九条（节选）　新建矿山应当符合国家、自治区最低开采规模标准。
适用语境与履行义务
-/
def check_fd538ac1607f_19 : Rule :=
  ⟨"新建矿山", "新建矿山", "", "符合国家、自治区最低开采规模标准", .duty⟩
theorem rule_fd538ac1607f_19 (e : Evidence) :
    review check_fd538ac1607f_19 e = outcome check_fd538ac1607f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd538ac1607f_19.context = .yes ∧ e.party check_fd538ac1607f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd538ac1607f_19.action = .yes ∧ qualification check_fd538ac1607f_19 e = .yes :=
  review_iff check_fd538ac1607f_19 e
example : tests check_fd538ac1607f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第十四条（节选）　自治州、县（市）人民政府应当定期组织开展摸底排查工作，全面掌握本行政区内拖欠中小企业款项和农民工工资情况。
适用语境与履行义务
-/
def check_dc6cc4a09377_14 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "定期组织开展摸底排查工作，全面掌握本行政区内拖欠中小企业款项和农民工工资情况", .duty⟩
theorem rule_dc6cc4a09377_14 (e : Evidence) :
    review check_dc6cc4a09377_14 e = outcome check_dc6cc4a09377_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc6cc4a09377_14.context = .yes ∧ e.party check_dc6cc4a09377_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc6cc4a09377_14.action = .yes ∧ qualification check_dc6cc4a09377_14 e = .yes :=
  review_iff check_dc6cc4a09377_14 e
example : tests check_dc6cc4a09377_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第四条（节选）　自治州和阿图什市人民政府应当加强对阿图什无花果产业发展的组织领导，将阿图什无花果产业发展纳入国民经济和社会发展规划，制定阿图什无花果产业高质量发展专项规划，建立协调机制，研究解决阿图什无花果产业发展中的基础设施建设、资金投入、品牌建设等重大问题。
适用语境与履行义务
-/
def check_db9752601df9_4 : Rule :=
  ⟨"自治州和阿图什市人民政府", "自治州和阿图什市人民政府", "", "加强对阿图什无花果产业发展的组织领导，将阿图什无花果产业发展纳入国民经济和社会发展规划，制定阿图什无花果产业高质量发展专项规划，建立协调机制，研究解决阿图什无花果产业发展中的基础设施建设、资金投入、品牌建设等重大问题", .duty⟩
theorem rule_db9752601df9_4 (e : Evidence) :
    review check_db9752601df9_4 e = outcome check_db9752601df9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_db9752601df9_4.context = .yes ∧ e.party check_db9752601df9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db9752601df9_4.action = .yes ∧ qualification check_db9752601df9_4 e = .yes :=
  review_iff check_db9752601df9_4 e
example : tests check_db9752601df9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第六条（节选）　自治州人民政府标准化主管部门应当会同有关部门依法完善阿图什无花果种植、质量、加工等标准化体系建设，指导和监督生产经营者按照标准开展生产经营。
适用语境与履行义务
-/
def check_db9752601df9_6 : Rule :=
  ⟨"自治州人民政府标准化主管部门", "自治州人民政府标准化主管部门", "", "会同有关部门依法完善阿图什无花果种植、质量、加工等标准化体系建设，指导和监督生产经营者按照标准开展生产经营", .duty⟩
theorem rule_db9752601df9_6 (e : Evidence) :
    review check_db9752601df9_6 e = outcome check_db9752601df9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_db9752601df9_6.context = .yes ∧ e.party check_db9752601df9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db9752601df9_6.action = .yes ∧ qualification check_db9752601df9_6 e = .yes :=
  review_iff check_db9752601df9_6 e
example : tests check_db9752601df9_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第十四条（节选）　自治州和有关县（市）人民政府应当加强产业科技创新，推动阿图什无花果数字化产业发展和科技成果转化应用，建立科技服务体系，鼓励和引导生产经营主体与科研机构、高等院校加强合作，共建科研平台，开展阿图什无花果品种繁育、生产经营技术创新、产品精深加工、新型机具装备等的研发应用。
适用语境与履行义务
-/
def check_db9752601df9_14 : Rule :=
  ⟨"自治州和有关县（市）人民政府", "自治州和有关县（市）人民政府", "", "加强产业科技创新，推动阿图什无花果数字化产业发展和科技成果转化应用，建立科技服务体系，鼓励和引导生产经营主体与科研机构、高等院校加强合作，共建科研平台，开展阿图什无花果品种繁育、生产经营技术创新、产品精深加工、新型机具装备等的研发应用", .duty⟩
theorem rule_db9752601df9_14 (e : Evidence) :
    review check_db9752601df9_14 e = outcome check_db9752601df9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_db9752601df9_14.context = .yes ∧ e.party check_db9752601df9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db9752601df9_14.action = .yes ∧ qualification check_db9752601df9_14 e = .yes :=
  review_iff check_db9752601df9_14 e
example : tests check_db9752601df9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第十五条（节选）　自治州和阿图什市人民政府应当优化营商环境，吸引社会资本投入，鼓励集体经济组织发展无花果产业，培育无花果产业龙头企业，推动龙头企业与中小企业、农民专业合作社、家庭农场、种植户建立无花果产业联合体，提升联农带农水平，促进阿图什无花果和乡村振兴产业融合发展。
适用语境与履行义务
-/
def check_db9752601df9_15 : Rule :=
  ⟨"自治州和阿图什市人民政府", "自治州和阿图什市人民政府", "", "优化营商环境，吸引社会资本投入，鼓励集体经济组织发展无花果产业，培育无花果产业龙头企业，推动龙头企业与中小企业、农民专业合作社、家庭农场、种植户建立无花果产业联合体，提升联农带农水平，促进阿图什无花果和乡村振兴产业融合发展", .duty⟩
theorem rule_db9752601df9_15 (e : Evidence) :
    review check_db9752601df9_15 e = outcome check_db9752601df9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_db9752601df9_15.context = .yes ∧ e.party check_db9752601df9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db9752601df9_15.action = .yes ∧ qualification check_db9752601df9_15 e = .yes :=
  review_iff check_db9752601df9_15 e
example : tests check_db9752601df9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第十六条（节选）　自治州和阿图什市人民政府及其有关部门应当加强阿图什无花果古树名木认定保护，挖掘整理体现阿图什无花果传统文化，具有历史、民族、文学、艺术、科学价值的非物质文化，采取传承、传播等方式予以保护。
适用语境与履行义务
-/
def check_db9752601df9_16 : Rule :=
  ⟨"自治州和阿图什市人民政府及其有关部门", "自治州和阿图什市人民政府及其有关部门", "", "加强阿图什无花果古树名木认定保护，挖掘整理体现阿图什无花果传统文化，具有历史、民族、文学、艺术、科学价值的非物质文化，采取传承、传播等方式予以保护", .duty⟩
theorem rule_db9752601df9_16 (e : Evidence) :
    review check_db9752601df9_16 e = outcome check_db9752601df9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_db9752601df9_16.context = .yes ∧ e.party check_db9752601df9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db9752601df9_16.action = .yes ∧ qualification check_db9752601df9_16 e = .yes :=
  review_iff check_db9752601df9_16 e
example : tests check_db9752601df9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
