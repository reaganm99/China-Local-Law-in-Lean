import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第六十二条（节选）　自贸试验区应当建立全面风险防范工作机制，
首项明确行为的履行义务
-/
def check_9698b9dfea35_62 : Rule :=
  ⟨"自贸试验区", "本分句依上下文确定的适用主体", "", "建立全面风险防范工作机制", .duty⟩
theorem rule_9698b9dfea35_62 (e : Evidence) :
    review check_9698b9dfea35_62 e = outcome check_9698b9dfea35_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_9698b9dfea35_62.context = .yes ∧ e.party check_9698b9dfea35_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9698b9dfea35_62.action = .yes ∧ qualification check_9698b9dfea35_62 e = .yes :=
  review_iff check_9698b9dfea35_62 e
example : tests check_9698b9dfea35_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第十一条（节选）　县级以上人民政府应当组织农业农村、生态环境、自然资源、林业、水利等部门，
首项明确行为的履行义务
-/
def check_a962fe5dc407_11 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "组织农业农村、生态环境、自然资源、林业、水利等部门", .duty⟩
theorem rule_a962fe5dc407_11 (e : Evidence) :
    review check_a962fe5dc407_11 e = outcome check_a962fe5dc407_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a962fe5dc407_11.context = .yes ∧ e.party check_a962fe5dc407_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a962fe5dc407_11.action = .yes ∧ qualification check_a962fe5dc407_11 e = .yes :=
  review_iff check_a962fe5dc407_11 e
example : tests check_a962fe5dc407_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第二十五条（节选）　监督检查部门工作人员在监督检查不正当竞争行为时，应当出示检查证件，
首项明确行为的履行义务
-/
def check_9dac0ab1fb2e_25 : Rule :=
  ⟨"监督检查部门工作人员在监督检查不正当竞争行为时，", "本分句依上下文确定的适用主体", "", "出示检查证件", .duty⟩
theorem rule_9dac0ab1fb2e_25 (e : Evidence) :
    review check_9dac0ab1fb2e_25 e = outcome check_9dac0ab1fb2e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dac0ab1fb2e_25.context = .yes ∧ e.party check_9dac0ab1fb2e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dac0ab1fb2e_25.action = .yes ∧ qualification check_9dac0ab1fb2e_25 e = .yes :=
  review_iff check_9dac0ab1fb2e_25 e
example : tests check_9dac0ab1fb2e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第四十三条（节选）　本省选出的全国人民代表大会代表、省和设区的市的人民代表大会代表辞职，可以向原选举单位的人民代表大会常务委员会书面提出，
首项明确行为的选择办理
-/
def check_18ed021294cb_43 : Rule :=
  ⟨"本省选出的全国人民代表大会代表、省和设区的市的人民代表大会代表辞职，", "本分句依上下文确定的适用主体", "", "向原选举单位的人民代表大会常务委员会书面提出", .choice⟩
theorem rule_18ed021294cb_43 (e : Evidence) :
    review check_18ed021294cb_43 e = outcome check_18ed021294cb_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_18ed021294cb_43.context = .yes ∧ e.party check_18ed021294cb_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18ed021294cb_43.action = .yes ∧ qualification check_18ed021294cb_43 e = .yes :=
  review_iff check_18ed021294cb_43 e
example : tests check_18ed021294cb_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第四十条（节选）　水政监督检查人员执行公务时，有关单位或者个人应当给予配合，
首项明确行为的履行义务
-/
def check_d947b7882b46_40 : Rule :=
  ⟨"水政监督检查人员执行公务时", "有关单位或者个人", "", "给予配合", .duty⟩
theorem rule_d947b7882b46_40 (e : Evidence) :
    review check_d947b7882b46_40 e = outcome check_d947b7882b46_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d947b7882b46_40.context = .yes ∧ e.party check_d947b7882b46_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d947b7882b46_40.action = .yes ∧ qualification check_d947b7882b46_40 e = .yes :=
  review_iff check_d947b7882b46_40 e
example : tests check_d947b7882b46_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十四条（节选）　新建、改建、扩建文化、体育场（馆）、学校、商业街区、居住区以及其他重大建设项目，城市规划行政主管部门在审批时应当征求公安机关交通管理等部门的意见，
首项明确行为的履行义务
-/
def check_aef7a980b8d3_24 : Rule :=
  ⟨"新建、改建、扩建文化、体育场（馆）、学校、商业街区、居住区以及其他重大建设项目，城市规划行政主管部门在审批时", "本分句依上下文确定的适用主体", "", "征求公安机关交通管理等部门的意见", .duty⟩
theorem rule_aef7a980b8d3_24 (e : Evidence) :
    review check_aef7a980b8d3_24 e = outcome check_aef7a980b8d3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_24.context = .yes ∧ e.party check_aef7a980b8d3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_24.action = .yes ∧ qualification check_aef7a980b8d3_24 e = .yes :=
  review_iff check_aef7a980b8d3_24 e
example : tests check_aef7a980b8d3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第二十一条（节选）　省外调入的，调入单位和个人应当报告县级人民政府林业行政主管部门所属的林检机构，
首项明确行为的履行义务
-/
def check_60c97001bf12_21 : Rule :=
  ⟨"省外调入的", "调入单位和个人", "", "报告县级人民政府林业行政主管部门所属的林检机构", .duty⟩
theorem rule_60c97001bf12_21 (e : Evidence) :
    review check_60c97001bf12_21 e = outcome check_60c97001bf12_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_60c97001bf12_21.context = .yes ∧ e.party check_60c97001bf12_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60c97001bf12_21.action = .yes ∧ qualification check_60c97001bf12_21 e = .yes :=
  review_iff check_60c97001bf12_21 e
example : tests check_60c97001bf12_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第二十七条（节选）　向社会公开主要表现地在本省行政区域范围内的地图，应当报省人民政府自然资源主管部门审核，
首项明确行为的履行义务
-/
def check_90df118e1e40_27 : Rule :=
  ⟨"向社会公开主要表现地在本省行政区域范围内的地图，", "本分句依上下文确定的适用主体", "", "报省人民政府自然资源主管部门审核", .duty⟩
theorem rule_90df118e1e40_27 (e : Evidence) :
    review check_90df118e1e40_27 e = outcome check_90df118e1e40_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_90df118e1e40_27.context = .yes ∧ e.party check_90df118e1e40_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90df118e1e40_27.action = .yes ∧ qualification check_90df118e1e40_27 e = .yes :=
  review_iff check_90df118e1e40_27 e
example : tests check_90df118e1e40_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第二十三条（节选）　从事家庭生产加工、农家乐、民宿等经营活动的，应当落实消防安全措施，
首项明确行为的履行义务
-/
def check_797aea3f5e44_23 : Rule :=
  ⟨"从事家庭生产加工、农家乐、民宿等经营活动的，", "本分句依上下文确定的适用主体", "", "落实消防安全措施", .duty⟩
theorem rule_797aea3f5e44_23 (e : Evidence) :
    review check_797aea3f5e44_23 e = outcome check_797aea3f5e44_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_797aea3f5e44_23.context = .yes ∧ e.party check_797aea3f5e44_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_797aea3f5e44_23.action = .yes ∧ qualification check_797aea3f5e44_23 e = .yes :=
  review_iff check_797aea3f5e44_23 e
example : tests check_797aea3f5e44_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第十一条（节选）　经营特种行业的个体工商户，应当履行相应的治安责任，
首项明确行为的履行义务
-/
def check_87282fd196db_11 : Rule :=
  ⟨"经营特种行业的个体工商户，", "本分句依上下文确定的适用主体", "", "履行相应的治安责任", .duty⟩
theorem rule_87282fd196db_11 (e : Evidence) :
    review check_87282fd196db_11 e = outcome check_87282fd196db_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_87282fd196db_11.context = .yes ∧ e.party check_87282fd196db_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87282fd196db_11.action = .yes ∧ qualification check_87282fd196db_11 e = .yes :=
  review_iff check_87282fd196db_11 e
example : tests check_87282fd196db_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第十三条（节选）　电动自行车应当经市、县人民政府公安机关交通管理部门登记，
首项明确行为的履行义务
-/
def check_8b0b2a698710_13 : Rule :=
  ⟨"电动自行车", "本分句依上下文确定的适用主体", "", "经市、县人民政府公安机关交通管理部门登记", .duty⟩
theorem rule_8b0b2a698710_13 (e : Evidence) :
    review check_8b0b2a698710_13 e = outcome check_8b0b2a698710_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b0b2a698710_13.context = .yes ∧ e.party check_8b0b2a698710_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b0b2a698710_13.action = .yes ∧ qualification check_8b0b2a698710_13 e = .yes :=
  review_iff check_8b0b2a698710_13 e
example : tests check_8b0b2a698710_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第十二条（节选）　畜禽饲养场应当建立畜禽饲养档案，
首项明确行为的履行义务
-/
def check_5bf7acbd44e9_12 : Rule :=
  ⟨"畜禽饲养场", "本分句依上下文确定的适用主体", "", "建立畜禽饲养档案", .duty⟩
theorem rule_5bf7acbd44e9_12 (e : Evidence) :
    review check_5bf7acbd44e9_12 e = outcome check_5bf7acbd44e9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf7acbd44e9_12.context = .yes ∧ e.party check_5bf7acbd44e9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf7acbd44e9_12.action = .yes ∧ qualification check_5bf7acbd44e9_12 e = .yes :=
  review_iff check_5bf7acbd44e9_12 e
example : tests check_5bf7acbd44e9_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处应当会同公安、农业、林业等部门进行巡查，
首项明确行为的履行义务
-/
def check_5438c35b5889_21 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "会同公安、农业、林业等部门进行巡查", .duty⟩
theorem rule_5438c35b5889_21 (e : Evidence) :
    review check_5438c35b5889_21 e = outcome check_5438c35b5889_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_21.context = .yes ∧ e.party check_5438c35b5889_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_21.action = .yes ∧ qualification check_5438c35b5889_21 e = .yes :=
  review_iff check_5438c35b5889_21 e
example : tests check_5438c35b5889_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十七条（节选）　金融机构应当依法执行大额交易和可疑交易的报告管理制度，
首项明确行为的履行义务
-/
def check_5438c35b5889_27 : Rule :=
  ⟨"本条适用范围与共同条件", "金融机构", "依法", "执行大额交易和可疑交易的报告管理制度", .duty⟩
theorem rule_5438c35b5889_27 (e : Evidence) :
    review check_5438c35b5889_27 e = outcome check_5438c35b5889_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_27.context = .yes ∧ e.party check_5438c35b5889_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_27.action = .yes ∧ qualification check_5438c35b5889_27 e = .yes :=
  review_iff check_5438c35b5889_27 e
example : tests check_5438c35b5889_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十一条（节选）　奖励见义勇为人员应当公开进行，
首项明确行为的履行义务
-/
def check_24a5bc6495e9_21 : Rule :=
  ⟨"本条适用范围与共同条件", "奖励见义勇为人员", "", "公开进行", .duty⟩
theorem rule_24a5bc6495e9_21 (e : Evidence) :
    review check_24a5bc6495e9_21 e = outcome check_24a5bc6495e9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_24a5bc6495e9_21.context = .yes ∧ e.party check_24a5bc6495e9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24a5bc6495e9_21.action = .yes ∧ qualification check_24a5bc6495e9_21 e = .yes :=
  review_iff check_24a5bc6495e9_21 e
example : tests check_24a5bc6495e9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第六十条（节选）　交通运输主管部门应当与公安机关等部门建立行政执法和刑事司法衔接机制，
首项明确行为的履行义务
-/
def check_36842c2a0965_60 : Rule :=
  ⟨"本条适用范围与共同条件", "交通运输主管部门", "", "与公安机关等部门建立行政执法和刑事司法衔接机制", .duty⟩
theorem rule_36842c2a0965_60 (e : Evidence) :
    review check_36842c2a0965_60 e = outcome check_36842c2a0965_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_36842c2a0965_60.context = .yes ∧ e.party check_36842c2a0965_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36842c2a0965_60.action = .yes ∧ qualification check_36842c2a0965_60 e = .yes :=
  review_iff check_36842c2a0965_60 e
example : tests check_36842c2a0965_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第十五条（节选）　用人单位与职工一方应当做好协商会议的准备工作，
首项明确行为的履行义务
-/
def check_cd8f31594cfb_15 : Rule :=
  ⟨"用人单位与职工一方", "本分句依上下文确定的适用主体", "", "做好协商会议的准备工作", .duty⟩
theorem rule_cd8f31594cfb_15 (e : Evidence) :
    review check_cd8f31594cfb_15 e = outcome check_cd8f31594cfb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd8f31594cfb_15.context = .yes ∧ e.party check_cd8f31594cfb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd8f31594cfb_15.action = .yes ∧ qualification check_cd8f31594cfb_15 e = .yes :=
  review_iff check_cd8f31594cfb_15 e
example : tests check_cd8f31594cfb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
