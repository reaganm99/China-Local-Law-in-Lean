import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第十四条（节选）　政府采购应当优先将拥有专利权的产品列入采购目录，并在同等条件下优先采购。
并列行为核对
-/
def check_a1bbd7e17e95_14 : Rule := ⟨"政府采购", "优先将拥有专利权的产品列入采购目录", .none, "在同等条件下优先采购"⟩
theorem rule_a1bbd7e17e95_14 (e : Evidence) :
    review check_a1bbd7e17e95_14 e = .met ↔ fulfilled check_a1bbd7e17e95_14 e :=
  met_iff check_a1bbd7e17e95_14 e
example : tests check_a1bbd7e17e95_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十六条（节选）　二里头遗址发掘出土的文物，应当由考古发掘单位登记建档、妥善保管并按照有关规定及时移交。
并列行为核对
-/
def check_025ef944d995_16 : Rule := ⟨"二里头遗址发掘出土的文物，", "由考古发掘单位登记建档、妥善保管", .none, "按照有关规定及时移交"⟩
theorem rule_025ef944d995_16 (e : Evidence) :
    review check_025ef944d995_16 e = .met ↔ fulfilled check_025ef944d995_16 e :=
  met_iff check_025ef944d995_16 e
example : tests check_025ef944d995_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第十四条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_16dfab14d359_14 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_16dfab14d359_14 (e : Evidence) :
    review check_16dfab14d359_14 e = .met ↔ fulfilled check_16dfab14d359_14 e :=
  met_iff check_16dfab14d359_14 e
example : tests check_16dfab14d359_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十条（节选）　市、县、区人民政府应当制定伊洛河流域岸线保护修复计划并组织实施，
并列行为核对
-/
def check_935c4c01bb83_10 : Rule := ⟨"市、县、区人民政府", "制定伊洛河流域岸线保护修复计划", .none, "组织实施"⟩
theorem rule_935c4c01bb83_10 (e : Evidence) :
    review check_935c4c01bb83_10 e = .met ↔ fulfilled check_935c4c01bb83_10 e :=
  met_iff check_935c4c01bb83_10 e
example : tests check_935c4c01bb83_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第八条（节选）　社区、居（村）民委员会应当协助街道办事处、乡镇人民政府做好物业管理的相关工作，并对业主自治进行指导，
并列行为核对
-/
def check_f5f9713e0230_8 : Rule := ⟨"社区、居（村）民委员会", "协助街道办事处、乡镇人民政府做好物业管理的相关工作", .none, "对业主自治进行指导"⟩
theorem rule_f5f9713e0230_8 (e : Evidence) :
    review check_f5f9713e0230_8 e = .met ↔ fulfilled check_f5f9713e0230_8 e :=
  met_iff check_f5f9713e0230_8 e
example : tests check_f5f9713e0230_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第二十二条（节选）　公园和广场管理机构应当根据周边的环境功能区类别，结合公园和广场自身特点和游人需求，划定安静休憩、健身、娱乐等区域，并设立显著标志，
并列行为核对
-/
def check_9884e0b93c7b_22 : Rule := ⟨"公园和广场管理机构", "根据周边的环境功能区类别，结合公园和广场自身特点和游人需求，划定安静休憩、健身、娱乐等区域", .none, "设立显著标志"⟩
theorem rule_9884e0b93c7b_22 (e : Evidence) :
    review check_9884e0b93c7b_22 e = .met ↔ fulfilled check_9884e0b93c7b_22 e :=
  met_iff check_9884e0b93c7b_22 e
example : tests check_9884e0b93c7b_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织有关部门，收集、挖掘、整理保护对象的历史资料信息，建立档案，并持续补充完善，
并列行为核对
-/
def check_1729a8f7a203_12 : Rule := ⟨"市、县（市、区）人民政府", "组织有关部门，收集、挖掘、整理保护对象的历史资料信息，建立档案", .none, "持续补充完善"⟩
theorem rule_1729a8f7a203_12 (e : Evidence) :
    review check_1729a8f7a203_12 e = .met ↔ fulfilled check_1729a8f7a203_12 e :=
  met_iff check_1729a8f7a203_12 e
example : tests check_1729a8f7a203_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第十八条（节选）　历史城区，历史文化名镇、名村、街区，传统风貌区的保护规划应当划定核心保护范围和建设控制地带，并设立界标，
并列行为核对
-/
def check_1729a8f7a203_18 : Rule := ⟨"历史城区，历史文化名镇、名村、街区，传统风貌区的保护规划", "划定核心保护范围和建设控制地带", .none, "设立界标"⟩
theorem rule_1729a8f7a203_18 (e : Evidence) :
    review check_1729a8f7a203_18 e = .met ↔ fulfilled check_1729a8f7a203_18 e :=
  met_iff check_1729a8f7a203_18 e
example : tests check_1729a8f7a203_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十六条（节选）　综合开发收益应当用于城市轨道交通发展，并接受市财政、国资监管、审计等部门的监督。
并列行为核对
-/
def check_cbeff2c52096_16 : Rule := ⟨"综合开发收益", "用于城市轨道交通发展", .none, "接受市财政、国资监管、审计等部门的监督"⟩
theorem rule_cbeff2c52096_16 (e : Evidence) :
    review check_cbeff2c52096_16 e = .met ↔ fulfilled check_cbeff2c52096_16 e :=
  met_iff check_cbeff2c52096_16 e
example : tests check_cbeff2c52096_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十一条（节选）　市、县（区）人民政府应当依法加强饮用水水源保护，提出本行政区域内饮用水水源保护区的划定方案，并按照规定程序报批后组织实施。
并列行为核对
-/
def check_a9d4d3f23301_11 : Rule := ⟨"市、县（区）人民政府", "依法加强饮用水水源保护，提出本行政区域内饮用水水源保护区的划定方案", .none, "按照规定程序报批后组织实施"⟩
theorem rule_a9d4d3f23301_11 (e : Evidence) :
    review check_a9d4d3f23301_11 e = .met ↔ fulfilled check_a9d4d3f23301_11 e :=
  met_iff check_a9d4d3f23301_11 e
example : tests check_a9d4d3f23301_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十五条（节选）　开采地下水的单位和个人，应当加强地下水位、水质的监测，并建立技术档案，
并列行为核对
-/
def check_a9d4d3f23301_15 : Rule := ⟨"开采地下水的单位和个人，", "加强地下水位、水质的监测", .none, "建立技术档案"⟩
theorem rule_a9d4d3f23301_15 (e : Evidence) :
    review check_a9d4d3f23301_15 e = .met ↔ fulfilled check_a9d4d3f23301_15 e :=
  met_iff check_a9d4d3f23301_15 e
example : tests check_a9d4d3f23301_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第二十四条（节选）　经营者必须在指定地点依法经营，明示经营范围，遵守公园管理制度，并接受公园管理机构及相关行政管理部门的监督管理。
并列行为核对
-/
def check_2c8faa8e105d_24 : Rule := ⟨"经营者", "在指定地点依法经营，明示经营范围，遵守公园管理制度", .none, "接受公园管理机构及相关行政管理部门的监督管理"⟩
theorem rule_2c8faa8e105d_24 (e : Evidence) :
    review check_2c8faa8e105d_24 e = .met ↔ fulfilled check_2c8faa8e105d_24 e :=
  met_iff check_2c8faa8e105d_24 e
example : tests check_2c8faa8e105d_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第八条（节选）　新（改、扩）建燃气设施建设项目应当依法进行安全预评价和验收评价，并配备相应安全设施。
并列行为核对
-/
def check_615ac503356b_8 : Rule := ⟨"新（改、扩）建燃气设施建设项目", "依法进行安全预评价和验收评价", .none, "配备相应安全设施"⟩
theorem rule_615ac503356b_8 (e : Evidence) :
    review check_615ac503356b_8 e = .met ↔ fulfilled check_615ac503356b_8 e :=
  met_iff check_615ac503356b_8 e
example : tests check_615ac503356b_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第九条（节选）　燃气设施建设项目勘察、设计、施工、监理等活动应当由具有相应资质等级的单位承担，并依法接受工程质量监督机构的监督。
并列依据核对
-/
def check_615ac503356b_9 : Rule := ⟨"燃气设施建设项目勘察、设计、施工、监理等活动", "由具有相应资质等级的单位承担", .legalBasis "依法", "接受工程质量监督机构的监督"⟩
theorem rule_615ac503356b_9 (e : Evidence) :
    review check_615ac503356b_9 e = .met ↔ fulfilled check_615ac503356b_9 e :=
  met_iff check_615ac503356b_9 e
example : tests check_615ac503356b_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第二十八条（节选）　配备的安装、维修人员应当经考核合格，并遵守执业规定。
并列行为核对
-/
def check_615ac503356b_28 : Rule := ⟨"配备的安装、维修人员", "经考核合格", .none, "遵守执业规定"⟩
theorem rule_615ac503356b_28 (e : Evidence) :
    review check_615ac503356b_28 e = .met ↔ fulfilled check_615ac503356b_28 e :=
  met_iff check_615ac503356b_28 e
example : tests check_615ac503356b_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第三十八条（节选）　市、县（市）水行政主管部门应当会同有关部门，根据节约用水规划、用水定额、用水计划，建立节约用水考核制度，并通报考核结果。
并列行为核对
-/
def check_e0e9044255aa_38 : Rule := ⟨"市、县（市）水行政主管部门", "会同有关部门，根据节约用水规划、用水定额、用水计划，建立节约用水考核制度", .none, "通报考核结果"⟩
theorem rule_e0e9044255aa_38 (e : Evidence) :
    review check_e0e9044255aa_38 e = .met ↔ fulfilled check_e0e9044255aa_38 e :=
  met_iff check_e0e9044255aa_38 e
example : tests check_e0e9044255aa_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第二十四条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境主管部门应当责令其采取停止排放污染物，限期治理等措施，并通报饮用水供水单位和供水、卫生健康、水行政等有关部门；
并列行为核对
-/
def check_3cf0aa85e823_24 : Rule := ⟨"饮用水水源受到污染可能威胁供水安全的，生态环境主管部门", "责令其采取停止排放污染物，限期治理等措施", .none, "通报饮用水供水单位和供水、卫生健康、水行政等有关部门"⟩
theorem rule_3cf0aa85e823_24 (e : Evidence) :
    review check_3cf0aa85e823_24 e = .met ↔ fulfilled check_3cf0aa85e823_24 e :=
  met_iff check_3cf0aa85e823_24 e
example : tests check_3cf0aa85e823_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十三条（节选）　供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并执行国家和省有关技术标准和规范。
并列行为核对
-/
def check_1a591a385af0_13 : Rule := ⟨"供热工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "执行国家和省有关技术标准和规范"⟩
theorem rule_1a591a385af0_13 (e : Evidence) :
    review check_1a591a385af0_13 e = .met ↔ fulfilled check_1a591a385af0_13 e :=
  met_iff check_1a591a385af0_13 e
example : tests check_1a591a385af0_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十三条（节选）　重要供热设施应当设置明显、统一的安全警示标志，并采取相应的安全保障措施。
并列行为核对
-/
def check_1a591a385af0_33 : Rule := ⟨"重要供热设施", "设置明显、统一的安全警示标志", .none, "采取相应的安全保障措施"⟩
theorem rule_1a591a385af0_33 (e : Evidence) :
    review check_1a591a385af0_33 e = .met ↔ fulfilled check_1a591a385af0_33 e :=
  met_iff check_1a591a385af0_33 e
example : tests check_1a591a385af0_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第二十条（节选）　龙门石窟保护、维修经费和资金，应当专款专用，严格管理，并接受财政、审计部门的监督。
并列行为核对
-/
def check_6b80aebe99ad_20 : Rule := ⟨"龙门石窟保护、维修经费和资金，", "专款专用，严格管理", .none, "接受财政、审计部门的监督"⟩
theorem rule_6b80aebe99ad_20 (e : Evidence) :
    review check_6b80aebe99ad_20 e = .met ↔ fulfilled check_6b80aebe99ad_20 e :=
  met_iff check_6b80aebe99ad_20 e
example : tests check_6b80aebe99ad_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
