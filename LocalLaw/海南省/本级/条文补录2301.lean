import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第八条（节选）　省人民政府应当组织有关部门和专家定期对海南国际旅游岛建设发展规划纲要和相关专项规划、旅游区域规划的实施情况进行评估，适时依照法定程序进行修改，并报请原批准机关审查批准。
并列行为核对
-/
def check_9227e2f3ffe9_8 : Rule := ⟨"省人民政府", "组织有关部门和专家定期对海南国际旅游岛建设发展规划纲要和相关专项规划、旅游区域规划的实施情况进行评估，适时依照法定程序进行修改", .none, "报请原批准机关审查批准"⟩
theorem rule_9227e2f3ffe9_8 (e : Evidence) :
    review check_9227e2f3ffe9_8 e = .met ↔ fulfilled check_9227e2f3ffe9_8 e :=
  met_iff check_9227e2f3ffe9_8 e
example : tests check_9227e2f3ffe9_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第六条（节选）　省人大常委会审议重大事项时，提请人应当到会说明，如实回答询问，并提供必要的参阅材料。
并列行为核对
-/
def check_20dd169fba70_6 : Rule := ⟨"省人大常委会审议重大事项时，提请人", "到会说明，如实回答询问", .none, "提供必要的参阅材料"⟩
theorem rule_20dd169fba70_6 (e : Evidence) :
    review check_20dd169fba70_6 e = .met ↔ fulfilled check_20dd169fba70_6 e :=
  met_iff check_20dd169fba70_6 e
example : tests check_20dd169fba70_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十九条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院对常务委员会的决议、决定，应当认真贯彻执行，并在规定的时间内将贯彻执行的情况报告常务委员会。
并列行为核对
-/
def check_03894ebd38e9_29 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院对常务委员会的决议、决定，", "认真贯彻执行", .none, "在规定的时间内将贯彻执行的情况报告常务委员会"⟩
theorem rule_03894ebd38e9_29 (e : Evidence) :
    review check_03894ebd38e9_29 e = .met ↔ fulfilled check_03894ebd38e9_29 e :=
  met_iff check_03894ebd38e9_29 e
example : tests check_03894ebd38e9_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十条（节选）　提出地方性法规案，应当同时提出草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_f96c7ddec92d_70 : Rule := ⟨"提出地方性法规案，", "同时提出草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_f96c7ddec92d_70 (e : Evidence) :
    review check_f96c7ddec92d_70 e = .met ↔ fulfilled check_f96c7ddec92d_70 e :=
  met_iff check_f96c7ddec92d_70 e
example : tests check_f96c7ddec92d_70 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第十九条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，对所排放的水污染物自行监测，并保存原始监测记录。
并列行为核对
-/
def check_85a1932dad39_19 : Rule := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照国家有关规定和监测规范，对所排放的水污染物自行监测", .none, "保存原始监测记录"⟩
theorem rule_85a1932dad39_19 (e : Evidence) :
    review check_85a1932dad39_19 e = .met ↔ fulfilled check_85a1932dad39_19 e :=
  met_iff check_85a1932dad39_19 e
example : tests check_85a1932dad39_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第十一条（节选）　市、县、自治县古树名木主管部门应当对古树名木进行登记、拍照、定位，建立图文档案（含电子信息档案），并报省人民政府绿化委员会和省古树名木主管部门备案。
并列行为核对
-/
def check_615757c8efba_11 : Rule := ⟨"市、县、自治县古树名木主管部门", "对古树名木进行登记、拍照、定位，建立图文档案（含电子信息档案）", .none, "报省人民政府绿化委员会和省古树名木主管部门备案"⟩
theorem rule_615757c8efba_11 (e : Evidence) :
    review check_615757c8efba_11 e = .met ↔ fulfilled check_615757c8efba_11 e :=
  met_iff check_615757c8efba_11 e
example : tests check_615757c8efba_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第十五条（节选）　地名牌、指路牌、门牌及交通标志牌等公共信息标志的规格、色彩、形式、图案应当按照有关技术规范设置，便于识别，与城市景观、照明灯光相协调，并保持整洁、完好。
并列行为核对
-/
def check_062b51c15ee9_15 : Rule := ⟨"地名牌、指路牌、门牌及交通标志牌等公共信息标志的规格、色彩、形式、图案", "按照有关技术规范设置，便于识别，与城市景观、照明灯光相协调", .none, "保持整洁、完好"⟩
theorem rule_062b51c15ee9_15 (e : Evidence) :
    review check_062b51c15ee9_15 e = .met ↔ fulfilled check_062b51c15ee9_15 e :=
  met_iff check_062b51c15ee9_15 e
example : tests check_062b51c15ee9_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第八条（节选）　报批前，应当组织专家评审，并向社会公示，
并列公开核对
-/
def check_aeadc4615c3a_8 : Rule := ⟨"报批前，", "组织专家评审", .audience "向社会", "公示"⟩
theorem rule_aeadc4615c3a_8 (e : Evidence) :
    review check_aeadc4615c3a_8 e = .met ↔ fulfilled check_aeadc4615c3a_8 e :=
  met_iff check_aeadc4615c3a_8 e
example : tests check_aeadc4615c3a_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第十一条（节选）　规划范围内的公共性质的公园绿地应当办理国有土地使用权证，并在绿地设立标示牌，
并列行为核对
-/
def check_aeadc4615c3a_11 : Rule := ⟨"规划范围内的公共性质的公园绿地", "办理国有土地使用权证", .none, "在绿地设立标示牌"⟩
theorem rule_aeadc4615c3a_11 (e : Evidence) :
    review check_aeadc4615c3a_11 e = .met ↔ fulfilled check_aeadc4615c3a_11 e :=
  met_iff check_aeadc4615c3a_11 e
example : tests check_aeadc4615c3a_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第三十一条（节选）　市、县、自治县人民政府园林绿化主管部门应当对城镇规划区范围内的古树名木及古树后续资源进行普查、鉴定、定级、登记、编号，并建立档案，
并列行为核对
-/
def check_aeadc4615c3a_31 : Rule := ⟨"市、县、自治县人民政府园林绿化主管部门", "对城镇规划区范围内的古树名木及古树后续资源进行普查、鉴定、定级、登记、编号", .none, "建立档案"⟩
theorem rule_aeadc4615c3a_31 (e : Evidence) :
    review check_aeadc4615c3a_31 e = .met ↔ fulfilled check_aeadc4615c3a_31 e :=
  met_iff check_aeadc4615c3a_31 e
example : tests check_aeadc4615c3a_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三十一条（节选）　码头、矿山、填埋场和消纳场应当实施分区作业，并采取有效措施防治扬尘污染。
并列行为核对
-/
def check_2d7c3fc23df0_31 : Rule := ⟨"码头、矿山、填埋场和消纳场", "实施分区作业", .none, "采取有效措施防治扬尘污染"⟩
theorem rule_2d7c3fc23df0_31 (e : Evidence) :
    review check_2d7c3fc23df0_31 e = .met ↔ fulfilled check_2d7c3fc23df0_31 e :=
  met_iff check_2d7c3fc23df0_31 e
example : tests check_2d7c3fc23df0_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第三十三条（节选）　经批准实施职业技能培训的机构应当按照批准的培训专业和等级进行培训，并制定具体的培训教学计划；
并列行为核对
-/
def check_b63f335a2243_33 : Rule := ⟨"经批准实施职业技能培训的机构", "按照批准的培训专业和等级进行培训", .none, "制定具体的培训教学计划"⟩
theorem rule_b63f335a2243_33 (e : Evidence) :
    review check_b63f335a2243_33 e = .met ↔ fulfilled check_b63f335a2243_33 e :=
  met_iff check_b63f335a2243_33 e
example : tests check_b63f335a2243_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第十五条（节选）　采购人应当加强对采购员的管理，组织采购员依照有关规定参加培训，并对采购员实行定期轮换制度。
并列行为核对
-/
def check_fcd4a79e07d1_15 : Rule := ⟨"采购人", "加强对采购员的管理，组织采购员依照有关规定参加培训", .none, "对采购员实行定期轮换制度"⟩
theorem rule_fcd4a79e07d1_15 (e : Evidence) :
    review check_fcd4a79e07d1_15 e = .met ↔ fulfilled check_fcd4a79e07d1_15 e :=
  met_iff check_fcd4a79e07d1_15 e
example : tests check_fcd4a79e07d1_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第二十三条（节选）　评审专家应当独立履行评审职责，遵守评审规定和纪律，并按照政府采购文件规定的评审标准、程序和办法进行。
并列行为核对
-/
def check_fcd4a79e07d1_23 : Rule := ⟨"评审专家", "独立履行评审职责，遵守评审规定和纪律", .none, "按照政府采购文件规定的评审标准、程序和办法进行"⟩
theorem rule_fcd4a79e07d1_23 (e : Evidence) :
    review check_fcd4a79e07d1_23 e = .met ↔ fulfilled check_fcd4a79e07d1_23 e :=
  met_iff check_fcd4a79e07d1_23 e
example : tests check_fcd4a79e07d1_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第五条（节选）　省水行政主管部门应当每五年组织开展一次全省水土流失调查并公告调查结果，
并列行为核对
-/
def check_1a0fea2e80a9_5 : Rule := ⟨"省水行政主管部门", "每五年组织开展一次全省水土流失调查", .none, "公告调查结果"⟩
theorem rule_1a0fea2e80a9_5 (e : Evidence) :
    review check_1a0fea2e80a9_5 e = .met ↔ fulfilled check_1a0fea2e80a9_5 e :=
  met_iff check_1a0fea2e80a9_5 e
example : tests check_1a0fea2e80a9_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第九条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、海岸带土地利用等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报批前征求本级水行政主管部门意见。
并列行为核对
-/
def check_1a0fea2e80a9_9 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、海岸带土地利用等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关", "在规划中提出水土流失预防和治理的对策和措施", .none, "在规划报批前征求本级水行政主管部门意见"⟩
theorem rule_1a0fea2e80a9_9 (e : Evidence) :
    review check_1a0fea2e80a9_9 e = .met ↔ fulfilled check_1a0fea2e80a9_9 e :=
  met_iff check_1a0fea2e80a9_9 e
example : tests check_1a0fea2e80a9_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第二十一条（节选）　不能综合利用，确需废弃的，应当堆放在水土保持方案确定的专门存放地，并采取措施保证不产生新的危害。
并列行为核对
-/
def check_1a0fea2e80a9_21 : Rule := ⟨"不能综合利用，确需废弃的，", "堆放在水土保持方案确定的专门存放地", .none, "采取措施保证不产生新的危害"⟩
theorem rule_1a0fea2e80a9_21 (e : Evidence) :
    review check_1a0fea2e80a9_21 e = .met ↔ fulfilled check_1a0fea2e80a9_21 e :=
  met_iff check_1a0fea2e80a9_21 e
example : tests check_1a0fea2e80a9_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十一条（节选）　各级国家机关、社会团体、企业事业单位应当根据所在地征兵办公室的安排，组织本单位应征公民参加体格检查，并协助做好应征公民的政治审查工作。
并列行为核对
-/
def check_01ae8465a5f7_21 : Rule := ⟨"各级国家机关、社会团体、企业事业单位", "根据所在地征兵办公室的安排，组织本单位应征公民参加体格检查", .none, "协助做好应征公民的政治审查工作"⟩
theorem rule_01ae8465a5f7_21 (e : Evidence) :
    review check_01ae8465a5f7_21 e = .met ↔ fulfilled check_01ae8465a5f7_21 e :=
  met_iff check_01ae8465a5f7_21 e
example : tests check_01ae8465a5f7_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十六条（节选）　参加体格检查和政治审查的工作人员应当严格履行职责，在应征公民体格检查表和应征公民入伍审查表上签署，并承担相应的责任。
并列行为核对
-/
def check_01ae8465a5f7_26 : Rule := ⟨"参加体格检查和政治审查的工作人员", "严格履行职责，在应征公民体格检查表和应征公民入伍审查表上签署", .none, "承担相应的责任"⟩
theorem rule_01ae8465a5f7_26 (e : Evidence) :
    review check_01ae8465a5f7_26 e = .met ↔ fulfilled check_01ae8465a5f7_26 e :=
  met_iff check_01ae8465a5f7_26 e
example : tests check_01ae8465a5f7_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第二十条（节选）　旅游景区内用于观光游览等经营服务的车辆、船舶、航空器等应当依法取得相关主管部门颁发的相应证书，配备具有相应资质的驾驶员和座位安全带、消防、救生等安全设施设备，并保持安全设施设备正常使用。
并列行为核对
-/
def check_1b2cdf90fd3b_20 : Rule := ⟨"旅游景区内用于观光游览等经营服务的车辆、船舶、航空器等", "依法取得相关主管部门颁发的相应证书，配备具有相应资质的驾驶员和座位安全带、消防、救生等安全设施设备", .none, "保持安全设施设备正常使用"⟩
theorem rule_1b2cdf90fd3b_20 (e : Evidence) :
    review check_1b2cdf90fd3b_20 e = .met ↔ fulfilled check_1b2cdf90fd3b_20 e :=
  met_iff check_1b2cdf90fd3b_20 e
example : tests check_1b2cdf90fd3b_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十二条（节选）　实行政府定价、政府指导价管理的旅游景区应当按照国家和本省有关规定，对未成年人、学生、老年人、残疾人、军人等特定对象实行门票费用减免，并设立明显的标志。
并列行为核对
-/
def check_1b2cdf90fd3b_32 : Rule := ⟨"实行政府定价、政府指导价管理的旅游景区", "按照国家和本省有关规定，对未成年人、学生、老年人、残疾人、军人等特定对象实行门票费用减免", .none, "设立明显的标志"⟩
theorem rule_1b2cdf90fd3b_32 (e : Evidence) :
    review check_1b2cdf90fd3b_32 e = .met ↔ fulfilled check_1b2cdf90fd3b_32 e :=
  met_iff check_1b2cdf90fd3b_32 e
example : tests check_1b2cdf90fd3b_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第四条（节选）　乡镇人民政府、城镇街道办事处应当指定人员负责管理本机关的档案，并对所属单位、基层群众性自治组织等的档案工作实行指导和监督。
并列行为核对
-/
def check_68bc4ca3ed03_4 : Rule := ⟨"乡镇人民政府、城镇街道办事处", "指定人员负责管理本机关的档案", .none, "对所属单位、基层群众性自治组织等的档案工作实行指导和监督"⟩
theorem rule_68bc4ca3ed03_4 (e : Evidence) :
    review check_68bc4ca3ed03_4 e = .met ↔ fulfilled check_68bc4ca3ed03_4 e :=
  met_iff check_68bc4ca3ed03_4 e
example : tests check_68bc4ca3ed03_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第十四条（节选）　档案馆应当依法向社会开放档案，明确档案利用的条件、方式、范围、程序等，并向社会公布。
并列公开核对
-/
def check_68bc4ca3ed03_14 : Rule := ⟨"档案馆", "依法向社会开放档案，明确档案利用的条件、方式、范围、程序等", .audience "向社会", "公布"⟩
theorem rule_68bc4ca3ed03_14 (e : Evidence) :
    review check_68bc4ca3ed03_14 e = .met ↔ fulfilled check_68bc4ca3ed03_14 e :=
  met_iff check_68bc4ca3ed03_14 e
example : tests check_68bc4ca3ed03_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十四条（节选）　电力、通信管线和油气管道的森林防火责任单位，应当在森林火灾危险地段开设防火隔离带，并组织人员进行巡护。
并列行为核对
-/
def check_e9152350f818_34 : Rule := ⟨"电力、通信管线和油气管道的森林防火责任单位，", "在森林火灾危险地段开设防火隔离带", .none, "组织人员进行巡护"⟩
theorem rule_e9152350f818_34 (e : Evidence) :
    review check_e9152350f818_34 e = .met ↔ fulfilled check_e9152350f818_34 e :=
  met_iff check_e9152350f818_34 e
example : tests check_e9152350f818_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第二十八条（节选）　气象主管机构及其所属气象台站应当提高气象灾害预报、警报的准确性、时效性，做好灾害性、关键性、转折性天气的预报、警报和灾害趋势预测，及时向本级人民政府报告，并通报相关防灾减灾机构和部门，
并列行为核对
-/
def check_8dff7c4621df_28 : Rule := ⟨"气象主管机构及其所属气象台站", "提高气象灾害预报、警报的准确性、时效性，做好灾害性、关键性、转折性天气的预报、警报和灾害趋势预测，及时向本级人民政府报告", .none, "通报相关防灾减灾机构和部门"⟩
theorem rule_8dff7c4621df_28 (e : Evidence) :
    review check_8dff7c4621df_28 e = .met ↔ fulfilled check_8dff7c4621df_28 e :=
  met_iff check_8dff7c4621df_28 e
example : tests check_8dff7c4621df_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第四十三条（节选）　受气象灾害影响，相关部门和单位做出停课、停航、停运、大桥和道路交通管制、旅游景区景点关闭等决定时，应当向受影响人群发布公告，并向县级以上人民政府应急管理机构报送相关信息。
并列行为核对
-/
def check_8dff7c4621df_43 : Rule := ⟨"受气象灾害影响，相关部门和单位做出停课、停航、停运、大桥和道路交通管制、旅游景区景点关闭等决定时，", "向受影响人群发布公告", .none, "向县级以上人民政府应急管理机构报送相关信息"⟩
theorem rule_8dff7c4621df_43 (e : Evidence) :
    review check_8dff7c4621df_43 e = .met ↔ fulfilled check_8dff7c4621df_43 e :=
  met_iff check_8dff7c4621df_43 e
example : tests check_8dff7c4621df_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第十二条（节选）　永久基本农田划区定界后，各市、县、自治县自然资源主管部门应当将永久基本农田保护资料建立档案，并建立永久基本农田管理信息系统，
并列行为核对
-/
def check_64607af8c7d6_12 : Rule := ⟨"永久基本农田划区定界后，各市、县、自治县自然资源主管部门", "将永久基本农田保护资料建立档案", .none, "建立永久基本农田管理信息系统"⟩
theorem rule_64607af8c7d6_12 (e : Evidence) :
    review check_64607af8c7d6_12 e = .met ↔ fulfilled check_64607af8c7d6_12 e :=
  met_iff check_64607af8c7d6_12 e
example : tests check_64607af8c7d6_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十六条（节选）　公民、法人和其他组织就河湖管理保护问题以及相关违法行为向河长、湖长投诉、举报的，应当如实记录，及时核实、处理，并向投诉、举报人反馈。
并列行为核对
-/
def check_74a952cfd2f9_16 : Rule := ⟨"公民、法人和其他组织就河湖管理保护问题以及相关违法行为向河长、湖长投诉、举报的，", "如实记录，及时核实、处理", .none, "向投诉、举报人反馈"⟩
theorem rule_74a952cfd2f9_16 (e : Evidence) :
    review check_74a952cfd2f9_16 e = .met ↔ fulfilled check_74a952cfd2f9_16 e :=
  met_iff check_74a952cfd2f9_16 e
example : tests check_74a952cfd2f9_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第十二条（节选）　沿海市、县、自治县人民政府林业主管部门应当依据沿海防护林总体规划组织制订实施方案，经本级人民政府批准后执行并报省人民政府林业主管部门备案。
并列行为核对
-/
def check_8e65e8c1b75f_12 : Rule := ⟨"沿海市、县、自治县人民政府林业主管部门", "依据沿海防护林总体规划组织制订实施方案，经本级人民政府批准后执行", .none, "报省人民政府林业主管部门备案"⟩
theorem rule_8e65e8c1b75f_12 (e : Evidence) :
    review check_8e65e8c1b75f_12 e = .met ↔ fulfilled check_8e65e8c1b75f_12 e :=
  met_iff check_8e65e8c1b75f_12 e
example : tests check_8e65e8c1b75f_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十条（节选）　承担搜救任务的单位和个人应当对搜救船舶、设施、设备进行定期维护保养，保持良好的技术状态，并加强对有关人员海上搜救知识和技能的培训。
并列行为核对
-/
def check_40a5c8f5e54a_40 : Rule := ⟨"承担搜救任务的单位和个人", "对搜救船舶、设施、设备进行定期维护保养，保持良好的技术状态", .none, "加强对有关人员海上搜救知识和技能的培训"⟩
theorem rule_40a5c8f5e54a_40 (e : Evidence) :
    review check_40a5c8f5e54a_40 e = .met ↔ fulfilled check_40a5c8f5e54a_40 e :=
  met_iff check_40a5c8f5e54a_40 e
example : tests check_40a5c8f5e54a_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第七条（节选）　行政检查事项应当列入经省人民政府批准的省监管事项目录清单，并向社会公布。
并列公开核对
-/
def check_ea681ae97780_7 : Rule := ⟨"行政检查事项", "列入经省人民政府批准的省监管事项目录清单", .audience "向社会", "公布"⟩
theorem rule_ea681ae97780_7 (e : Evidence) :
    review check_ea681ae97780_7 e = .met ↔ fulfilled check_ea681ae97780_7 e :=
  met_iff check_ea681ae97780_7 e
example : tests check_ea681ae97780_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十六条（节选）　依法在珊瑚礁分布区域开设旅游项目的单位和个人应当使用清洁能源交通工具，采用区域轮换轮作观光方式等措施，防止、减少旅游活动对珊瑚礁分布区域的环境污染和生态破坏，并对所造成的损害依法承担责任。
并列行为核对
-/
def check_d6b24cae87af_16 : Rule := ⟨"依法在珊瑚礁分布区域开设旅游项目的单位和个人", "使用清洁能源交通工具，采用区域轮换轮作观光方式等措施，防止、减少旅游活动对珊瑚礁分布区域的环境污染和生态破坏", .none, "对所造成的损害依法承担责任"⟩
theorem rule_d6b24cae87af_16 (e : Evidence) :
    review check_d6b24cae87af_16 e = .met ↔ fulfilled check_d6b24cae87af_16 e :=
  met_iff check_d6b24cae87af_16 e
example : tests check_d6b24cae87af_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第十七条（节选）　本省行政区域内的各级国家机关、事业单位、国有企业等所辖的公共区域、绿地、楼面、楼顶、灯杆、桥梁、隧道、公路附属设施等公共设施应当按照规定向各通信企业建设基站、管线、机房等电信基础设施时免费开放，并提供进入和用电便利。
并列行为核对
-/
def check_9cae984094d0_17 : Rule := ⟨"本省行政区域内的各级国家机关、事业单位、国有企业等所辖的公共区域、绿地、楼面、楼顶、灯杆、桥梁、隧道、公路附属设施等公共设施", "按照规定向各通信企业建设基站、管线、机房等电信基础设施时免费开放", .none, "提供进入和用电便利"⟩
theorem rule_9cae984094d0_17 (e : Evidence) :
    review check_9cae984094d0_17 e = .met ↔ fulfilled check_9cae984094d0_17 e :=
  met_iff check_9cae984094d0_17 e
example : tests check_9cae984094d0_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第三条（节选）　县级以上红十字会应当协助政府开展与其职责相关的活动，并接受本级政府的监督。
并列行为核对
-/
def check_71b23470f524_3 : Rule := ⟨"县级以上红十字会", "协助政府开展与其职责相关的活动", .none, "接受本级政府的监督"⟩
theorem rule_71b23470f524_3 (e : Evidence) :
    review check_71b23470f524_3 e = .met ↔ fulfilled check_71b23470f524_3 e :=
  met_iff check_71b23470f524_3 e
example : tests check_71b23470f524_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第七条（节选）　市、县、自治县人民政府应当根据全省综合行政执法事项指导目录，编制本行政区域综合行政执法事项清单并公布实施，
并列行为核对
-/
def check_bd65ed9b2f8e_7 : Rule := ⟨"市、县、自治县人民政府", "根据全省综合行政执法事项指导目录，编制本行政区域综合行政执法事项清单", .none, "公布实施"⟩
theorem rule_bd65ed9b2f8e_7 (e : Evidence) :
    review check_bd65ed9b2f8e_7 e = .met ↔ fulfilled check_bd65ed9b2f8e_7 e :=
  met_iff check_bd65ed9b2f8e_7 e
example : tests check_bd65ed9b2f8e_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第二十条（节选）　国家给予邮政企业用于邮政普遍服务和特殊服务的补贴资金，邮政企业应当将其使用计划报送省财政部门、省邮政管理部门备案，并接受省财政、审计和邮政管理部门的监督。
并列行为核对
-/
def check_54f7ec134c97_20 : Rule := ⟨"国家给予邮政企业用于邮政普遍服务和特殊服务的补贴资金，邮政企业", "将其使用计划报送省财政部门、省邮政管理部门备案", .none, "接受省财政、审计和邮政管理部门的监督"⟩
theorem rule_54f7ec134c97_20 (e : Evidence) :
    review check_54f7ec134c97_20 e = .met ↔ fulfilled check_54f7ec134c97_20 e :=
  met_iff check_54f7ec134c97_20 e
example : tests check_54f7ec134c97_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第二十八条（节选）　民航、海运、公路、铁路等运输企业对提供邮政普遍服务的邮政企业交运的邮件，应当保证邮件安全，优先安排运输，并在运费方面给予优惠。
并列行为核对
-/
def check_54f7ec134c97_28 : Rule := ⟨"民航、海运、公路、铁路等运输企业对提供邮政普遍服务的邮政企业交运的邮件，", "保证邮件安全，优先安排运输", .none, "在运费方面给予优惠"⟩
theorem rule_54f7ec134c97_28 (e : Evidence) :
    review check_54f7ec134c97_28 e = .met ↔ fulfilled check_54f7ec134c97_28 e :=
  met_iff check_54f7ec134c97_28 e
example : tests check_54f7ec134c97_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第三十五条（节选）　快递企业接受网络销售、电视购物和邮购等经营者委托提供快递服务的，应当要求委托方提供经营资质，与其签订快递服务和安全保障协议，并报邮政管理部门备案。
并列行为核对
-/
def check_54f7ec134c97_35 : Rule := ⟨"快递企业接受网络销售、电视购物和邮购等经营者委托提供快递服务的，", "要求委托方提供经营资质，与其签订快递服务和安全保障协议", .none, "报邮政管理部门备案"⟩
theorem rule_54f7ec134c97_35 (e : Evidence) :
    review check_54f7ec134c97_35 e = .met ↔ fulfilled check_54f7ec134c97_35 e :=
  met_iff check_54f7ec134c97_35 e
example : tests check_54f7ec134c97_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
