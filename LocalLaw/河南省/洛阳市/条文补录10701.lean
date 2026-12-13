import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十三条（节选）　所有销售的文物，必须经省文物鉴定委员会鉴定，出售时须开具专用发货凭证。
主语或事项与履行记录
-/
def check_12c9344db151_33 : Rule :=
  ⟨"所有销售的文物，", .subject, "必须经省文物鉴定委员会鉴定，出售时须开具专用发货凭证"⟩
theorem rule_12c9344db151_33 (e : Evidence) :
    review check_12c9344db151_33 e = .supports ↔ e.scope check_12c9344db151_33.lead = .yes ∧
      e.subject check_12c9344db151_33.lead = .yes ∧ frameMatches check_12c9344db151_33 e = .yes ∧ e.excepted = .no ∧
      found check_12c9344db151_33 e true = true ∧ found check_12c9344db151_33 e false = false :=
  support_iff check_12c9344db151_33 e
example : tests check_12c9344db151_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第四十二条（节选）　文物出口和个人携带、邮寄文物出境，必须经省文物行政管理部门鉴定。
主语或事项与履行记录
-/
def check_12c9344db151_42 : Rule :=
  ⟨"文物出口和个人携带、邮寄文物出境，", .subject, "必须经省文物行政管理部门鉴定"⟩
theorem rule_12c9344db151_42 (e : Evidence) :
    review check_12c9344db151_42 e = .supports ↔ e.scope check_12c9344db151_42.lead = .yes ∧
      e.subject check_12c9344db151_42.lead = .yes ∧ frameMatches check_12c9344db151_42 e = .yes ∧ e.excepted = .no ∧
      found check_12c9344db151_42 e true = true ∧ found check_12c9344db151_42 e false = false :=
  support_iff check_12c9344db151_42 e
example : tests check_12c9344db151_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第二十五条（节选）　涉及专利的广告，应当标明或者说明专利的类别和专利号。
主语或事项与履行记录
-/
def check_a1bbd7e17e95_25 : Rule :=
  ⟨"涉及专利的广告，", .subject, "应当标明或者说明专利的类别和专利号"⟩
theorem rule_a1bbd7e17e95_25 (e : Evidence) :
    review check_a1bbd7e17e95_25 e = .supports ↔ e.scope check_a1bbd7e17e95_25.lead = .yes ∧
      e.subject check_a1bbd7e17e95_25.lead = .yes ∧ frameMatches check_a1bbd7e17e95_25 e = .yes ∧ e.excepted = .no ∧
      found check_a1bbd7e17e95_25 e true = true ∧ found check_a1bbd7e17e95_25 e false = false :=
  support_iff check_a1bbd7e17e95_25 e
example : tests check_a1bbd7e17e95_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第二十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，回答询问。
办理场合与履行记录
-/
def check_16dfab14d359_28 : Rule :=
  ⟨"常务委员会分组会议审议地方性法规案时，提案人", .event, "应当派人听取意见，回答询问"⟩
theorem rule_16dfab14d359_28 (e : Evidence) :
    review check_16dfab14d359_28 e = .supports ↔ e.scope check_16dfab14d359_28.lead = .yes ∧
      e.subject check_16dfab14d359_28.lead = .yes ∧ frameMatches check_16dfab14d359_28 e = .yes ∧ e.excepted = .no ∧
      found check_16dfab14d359_28 e true = true ∧ found check_16dfab14d359_28 e false = false :=
  support_iff check_16dfab14d359_28 e
example : tests check_16dfab14d359_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第六条（节选）　各级河长应当分级分段组织领导伊洛河流域的水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等工作，督导协调有关部门履行法定职责。
主语或事项与履行记录
-/
def check_935c4c01bb83_6 : Rule :=
  ⟨"各级河长", .subject, "应当分级分段组织领导伊洛河流域的水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等工作，督导协调有关部门履行法定职责"⟩
theorem rule_935c4c01bb83_6 (e : Evidence) :
    review check_935c4c01bb83_6 e = .supports ↔ e.scope check_935c4c01bb83_6.lead = .yes ∧
      e.subject check_935c4c01bb83_6.lead = .yes ∧ frameMatches check_935c4c01bb83_6 e = .yes ∧ e.excepted = .no ∧
      found check_935c4c01bb83_6 e true = true ∧ found check_935c4c01bb83_6 e false = false :=
  support_iff check_935c4c01bb83_6 e
example : tests check_935c4c01bb83_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第二十一条（节选）　游客应当文明游览，爱护公益设施，自觉维护公共环境卫生，遵守公园和广场管理规定，在管理机构指定区域内开展文体活动。
主语或事项与履行记录
-/
def check_9884e0b93c7b_21 : Rule :=
  ⟨"游客", .subject, "应当文明游览，爱护公益设施，自觉维护公共环境卫生，遵守公园和广场管理规定，在管理机构指定区域内开展文体活动"⟩
theorem rule_9884e0b93c7b_21 (e : Evidence) :
    review check_9884e0b93c7b_21 e = .supports ↔ e.scope check_9884e0b93c7b_21.lead = .yes ∧
      e.subject check_9884e0b93c7b_21.lead = .yes ∧ frameMatches check_9884e0b93c7b_21 e = .yes ∧ e.excepted = .no ∧
      found check_9884e0b93c7b_21 e true = true ∧ found check_9884e0b93c7b_21 e false = false :=
  support_iff check_9884e0b93c7b_21 e
example : tests check_9884e0b93c7b_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第八条（节选）　城市公共交通应当以政府投入为主。
主语或事项与履行记录
-/
def check_f26ccb379476_8 : Rule :=
  ⟨"城市公共交通", .subject, "应当以政府投入为主"⟩
theorem rule_f26ccb379476_8 (e : Evidence) :
    review check_f26ccb379476_8 e = .supports ↔ e.scope check_f26ccb379476_8.lead = .yes ∧
      e.subject check_f26ccb379476_8.lead = .yes ∧ frameMatches check_f26ccb379476_8 e = .yes ∧ e.excepted = .no ∧
      found check_f26ccb379476_8 e true = true ∧ found check_f26ccb379476_8 e false = false :=
  support_iff check_f26ccb379476_8 e
example : tests check_f26ccb379476_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第二十一条（节选）　公交企业对投入运营的车辆，应当向公交主管部门申领车辆营运证。
主语或事项与履行记录
-/
def check_f26ccb379476_21 : Rule :=
  ⟨"公交企业对投入运营的车辆，", .subject, "应当向公交主管部门申领车辆营运证"⟩
theorem rule_f26ccb379476_21 (e : Evidence) :
    review check_f26ccb379476_21 e = .supports ↔ e.scope check_f26ccb379476_21.lead = .yes ∧
      e.subject check_f26ccb379476_21.lead = .yes ∧ frameMatches check_f26ccb379476_21 e = .yes ∧ e.excepted = .no ∧
      found check_f26ccb379476_21 e true = true ∧ found check_f26ccb379476_21 e false = false :=
  support_iff check_f26ccb379476_21 e
example : tests check_f26ccb379476_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十二条（节选）　街道办事处（社区）和乡（镇）人民政府应当选择适当地点设置公共招贴栏，并负责日常管理。
主语或事项与履行记录
-/
def check_093afb1bf54f_22 : Rule :=
  ⟨"街道办事处（社区）和乡（镇）人民政府", .subject, "应当选择适当地点设置公共招贴栏，并负责日常管理"⟩
theorem rule_093afb1bf54f_22 (e : Evidence) :
    review check_093afb1bf54f_22 e = .supports ↔ e.scope check_093afb1bf54f_22.lead = .yes ∧
      e.subject check_093afb1bf54f_22.lead = .yes ∧ frameMatches check_093afb1bf54f_22 e = .yes ∧ e.excepted = .no ∧
      found check_093afb1bf54f_22 e true = true ∧ found check_093afb1bf54f_22 e false = false :=
  support_iff check_093afb1bf54f_22 e
example : tests check_093afb1bf54f_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十一条（节选）　城市建成区内人口密集区、环境脆弱敏感区周边的高排放、高污染项目，应当限期搬迁、升级改造或者转型、退出。
主语或事项与履行记录
-/
def check_93b9ec6be6c3_21 : Rule :=
  ⟨"城市建成区内人口密集区、环境脆弱敏感区周边的高排放、高污染项目，", .subject, "应当限期搬迁、升级改造或者转型、退出"⟩
theorem rule_93b9ec6be6c3_21 (e : Evidence) :
    review check_93b9ec6be6c3_21 e = .supports ↔ e.scope check_93b9ec6be6c3_21.lead = .yes ∧
      e.subject check_93b9ec6be6c3_21.lead = .yes ∧ frameMatches check_93b9ec6be6c3_21 e = .yes ∧ e.excepted = .no ∧
      found check_93b9ec6be6c3_21 e true = true ∧ found check_93b9ec6be6c3_21 e false = false :=
  support_iff check_93b9ec6be6c3_21 e
example : tests check_93b9ec6be6c3_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十八条（节选）　城市道路范围内的其他市政公用设施的管理单位，应当按其技术规范和安全标准的要求，加强对其所属管线、杆（塔）线、地面设备、建（构）筑物等及其除属设施的养护和管理，保持设施完好和城市道路景观。
主语或事项与履行记录
-/
def check_9ed1898c7425_18 : Rule :=
  ⟨"城市道路范围内的其他市政公用设施的管理单位，", .subject, "应当按其技术规范和安全标准的要求，加强对其所属管线、杆（塔）线、地面设备、建（构）筑物等及其除属设施的养护和管理，保持设施完好和城市道路景观"⟩
theorem rule_9ed1898c7425_18 (e : Evidence) :
    review check_9ed1898c7425_18 e = .supports ↔ e.scope check_9ed1898c7425_18.lead = .yes ∧
      e.subject check_9ed1898c7425_18.lead = .yes ∧ frameMatches check_9ed1898c7425_18 e = .yes ∧ e.excepted = .no ∧
      found check_9ed1898c7425_18 e true = true ∧ found check_9ed1898c7425_18 e false = false :=
  support_iff check_9ed1898c7425_18 e
example : tests check_9ed1898c7425_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第十九条（节选）　设在城市道路范围内的排水、供水、供气、供热、供电、通信等管线设施的井（箱）盖，应当符合城市道路安全技术标准的要求并保持完好无缺。
主语或事项与履行记录
-/
def check_9ed1898c7425_19 : Rule :=
  ⟨"设在城市道路范围内的排水、供水、供气、供热、供电、通信等管线设施的井（箱）盖，", .subject, "应当符合城市道路安全技术标准的要求并保持完好无缺"⟩
theorem rule_9ed1898c7425_19 (e : Evidence) :
    review check_9ed1898c7425_19 e = .supports ↔ e.scope check_9ed1898c7425_19.lead = .yes ∧
      e.subject check_9ed1898c7425_19.lead = .yes ∧ frameMatches check_9ed1898c7425_19 e = .yes ∧ e.excepted = .no ∧
      found check_9ed1898c7425_19 e true = true ∧ found check_9ed1898c7425_19 e false = false :=
  support_iff check_9ed1898c7425_19 e
example : tests check_9ed1898c7425_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十一条（节选）　在城市道路、桥涵管理范围内，施工现场必须昼夜设置明显标志和安全防围设施，保障车辆、行人安全。
主语或事项与履行记录
-/
def check_9ed1898c7425_21 : Rule :=
  ⟨"在城市道路、桥涵管理范围内，施工现场", .subject, "必须昼夜设置明显标志和安全防围设施，保障车辆、行人安全"⟩
theorem rule_9ed1898c7425_21 (e : Evidence) :
    review check_9ed1898c7425_21 e = .supports ↔ e.scope check_9ed1898c7425_21.lead = .yes ∧
      e.subject check_9ed1898c7425_21.lead = .yes ∧ frameMatches check_9ed1898c7425_21 e = .yes ∧ e.excepted = .no ∧
      found check_9ed1898c7425_21 e true = true ∧ found check_9ed1898c7425_21 e false = false :=
  support_iff check_9ed1898c7425_21 e
example : tests check_9ed1898c7425_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第十九条（节选）　牡丹加工应当以市场化运作为导向，以科技创新为支撑，以一二三产融合发展为方向，重点发展深加工类牡丹产业，推动牡丹加工全链条、规模化、专业化、标准化生产。
主语或事项与履行记录
-/
def check_7028c42ba2d4_19 : Rule :=
  ⟨"牡丹加工", .subject, "应当以市场化运作为导向，以科技创新为支撑，以一二三产融合发展为方向，重点发展深加工类牡丹产业，推动牡丹加工全链条、规模化、专业化、标准化生产"⟩
theorem rule_7028c42ba2d4_19 (e : Evidence) :
    review check_7028c42ba2d4_19 e = .supports ↔ e.scope check_7028c42ba2d4_19.lead = .yes ∧
      e.subject check_7028c42ba2d4_19.lead = .yes ∧ frameMatches check_7028c42ba2d4_19 e = .yes ∧ e.excepted = .no ∧
      found check_7028c42ba2d4_19 e true = true ∧ found check_7028c42ba2d4_19 e false = false :=
  support_iff check_7028c42ba2d4_19 e
example : tests check_7028c42ba2d4_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第十七条（节选）　幼儿园应当结合幼儿特点，采取适宜的活动方式，培养幼儿环境保护意识。
主语或事项与履行记录
-/
def check_bc61a6a7e48a_17 : Rule :=
  ⟨"幼儿园", .subject, "应当结合幼儿特点，采取适宜的活动方式，培养幼儿环境保护意识"⟩
theorem rule_bc61a6a7e48a_17 (e : Evidence) :
    review check_bc61a6a7e48a_17 e = .supports ↔ e.scope check_bc61a6a7e48a_17.lead = .yes ∧
      e.subject check_bc61a6a7e48a_17.lead = .yes ∧ frameMatches check_bc61a6a7e48a_17 e = .yes ∧ e.excepted = .no ∧
      found check_bc61a6a7e48a_17 e true = true ∧ found check_bc61a6a7e48a_17 e false = false :=
  support_iff check_bc61a6a7e48a_17 e
example : tests check_bc61a6a7e48a_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第二十四条（节选）　广播电视、报刊、网络等媒体，应当开设经常性的环境保护教育栏目、节目，开展公益性环境保护教育宣传活动。
主语或事项与履行记录
-/
def check_bc61a6a7e48a_24 : Rule :=
  ⟨"广播电视、报刊、网络等媒体，", .subject, "应当开设经常性的环境保护教育栏目、节目，开展公益性环境保护教育宣传活动"⟩
theorem rule_bc61a6a7e48a_24 (e : Evidence) :
    review check_bc61a6a7e48a_24 e = .supports ↔ e.scope check_bc61a6a7e48a_24.lead = .yes ∧
      e.subject check_bc61a6a7e48a_24.lead = .yes ∧ frameMatches check_bc61a6a7e48a_24 e = .yes ∧ e.excepted = .no ∧
      found check_bc61a6a7e48a_24 e true = true ∧ found check_bc61a6a7e48a_24 e false = false :=
  support_iff check_bc61a6a7e48a_24 e
example : tests check_bc61a6a7e48a_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十一条（节选）　市、县（市、区）人民政府财政用于科学技术经费的增长幅度，应当高于同级财政经常性收入的增长幅度。
主语或事项与履行记录
-/
def check_9bd25fc7e989_31 : Rule :=
  ⟨"市、县（市、区）人民政府财政用于科学技术经费的增长幅度，", .subject, "应当高于同级财政经常性收入的增长幅度"⟩
theorem rule_9bd25fc7e989_31 (e : Evidence) :
    review check_9bd25fc7e989_31 e = .supports ↔ e.scope check_9bd25fc7e989_31.lead = .yes ∧
      e.subject check_9bd25fc7e989_31.lead = .yes ∧ frameMatches check_9bd25fc7e989_31 e = .yes ∧ e.excepted = .no ∧
      found check_9bd25fc7e989_31 e true = true ∧ found check_9bd25fc7e989_31 e false = false :=
  support_iff check_9bd25fc7e989_31 e
example : tests check_9bd25fc7e989_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
