import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第十条（节选）　规模化供水工程，应当按照有关规定组建项目法人，
明示办理依据核对
-/
def check_3d1bfafba0a0_10 : Rule :=
  ⟨"规模化供水工程，应当", false, "按照有关规定", "组建项目法人", .rules, false⟩
theorem rule_3d1bfafba0a0_10 (e : Evidence) :
    review check_3d1bfafba0a0_10 e = .met ↔ observed check_3d1bfafba0a0_10 e :=
  met_iff check_3d1bfafba0a0_10 e
example : tests check_3d1bfafba0a0_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第二十八条（节选）　城市道路两侧施工现场的施工单位应当按照规定设置圈围设施和临时环卫设施，
明示办理依据核对
-/
def check_6e072db017af_28 : Rule :=
  ⟨"城市道路两侧施工现场的施工单位应当", false, "按照规定", "设置圈围设施和临时环卫设施", .rules, false⟩
theorem rule_6e072db017af_28 (e : Evidence) :
    review check_6e072db017af_28 e = .met ↔ observed check_6e072db017af_28 e :=
  met_iff check_6e072db017af_28 e
example : tests check_6e072db017af_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第三十一条（节选）　商品房预售资金应当按照规定专户储存，
明示办理依据核对
-/
def check_ccc6e08697fc_31 : Rule :=
  ⟨"商品房预售资金应当", false, "按照规定", "专户储存", .rules, false⟩
theorem rule_ccc6e08697fc_31 (e : Evidence) :
    review check_ccc6e08697fc_31 e = .met ↔ observed check_ccc6e08697fc_31 e :=
  met_iff check_ccc6e08697fc_31 e
example : tests check_ccc6e08697fc_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十七条（节选）　政府取得的授权收入应当按照相关规定缴入同级财政。
明示办理依据核对
-/
def check_10153274ecca_17 : Rule :=
  ⟨"政府取得的授权收入应当", false, "按照相关规定", "缴入同级财政", .rules, false⟩
theorem rule_10153274ecca_17 (e : Evidence) :
    review check_10153274ecca_17 e = .met ↔ observed check_10153274ecca_17 e :=
  met_iff check_10153274ecca_17 e
example : tests check_10153274ecca_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第二十三条（节选）　城乡公共客运经营者及其从业人员应当按照规定线路行驶，
明示办理依据核对
-/
def check_0b7bbd2bd614_23 : Rule :=
  ⟨"城乡公共客运经营者及其从业人员应当", false, "按照规定", "线路行驶", .rules, false⟩
theorem rule_0b7bbd2bd614_23 (e : Evidence) :
    review check_0b7bbd2bd614_23 e = .met ↔ observed check_0b7bbd2bd614_23 e :=
  met_iff check_0b7bbd2bd614_23 e
example : tests check_0b7bbd2bd614_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十一条（节选）　许可部门（机构）应当按照有关规定每年对无线电台（站）使用情况进行监督检查。
明示办理依据核对
-/
def check_930d5c4b7697_11 : Rule :=
  ⟨"许可部门（机构）应当", false, "按照有关规定", "每年对无线电台（站）使用情况进行监督检查", .rules, false⟩
theorem rule_930d5c4b7697_11 (e : Evidence) :
    review check_930d5c4b7697_11 e = .met ↔ observed check_930d5c4b7697_11 e :=
  met_iff check_930d5c4b7697_11 e
example : tests check_930d5c4b7697_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第十六条（节选）　承担国家工作人员教育培训任务的机构，应当按照规定把宪法、法律、法规列入培训必修课，
明示办理依据核对
-/
def check_5b26eb0e5cc7_16 : Rule :=
  ⟨"承担国家工作人员教育培训任务的机构，应当", false, "按照规定", "把宪法、法律、法规列入培训必修课", .rules, false⟩
theorem rule_5b26eb0e5cc7_16 (e : Evidence) :
    review check_5b26eb0e5cc7_16 e = .met ↔ observed check_5b26eb0e5cc7_16 e :=
  met_iff check_5b26eb0e5cc7_16 e
example : tests check_5b26eb0e5cc7_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第十九条（节选）　行政机关、监察机关、司法机关以及法律、法规授权行使行政执法权的组织，应当按照各自职责，通过以案释法、警示教育、旁听案件庭审、观摩行政执法活动等方式开展法治宣传教育。
明示办理依据核对
-/
def check_5b26eb0e5cc7_19 : Rule :=
  ⟨"行政机关、监察机关、司法机关以及法律、法规授权行使行政执法权的组织，应当", false, "按照各自职责", "通过以案释法、警示教育、旁听案件庭审、观摩行政执法活动等方式开展法治宣传教育", .division, false⟩
theorem rule_5b26eb0e5cc7_19 (e : Evidence) :
    review check_5b26eb0e5cc7_19 e = .met ↔ observed check_5b26eb0e5cc7_19 e :=
  met_iff check_5b26eb0e5cc7_19 e
example : tests check_5b26eb0e5cc7_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第三十条（节选）　国家公园、自然保护区、自然公园的设立和调整应当按照规定的权限和程序审批，
明示办理权限和程序核对
-/
def check_99ecb89ee271_30 : Rule :=
  ⟨"国家公园、自然保护区、自然公园的设立和调整应当", false, "按照规定的权限和程序", "审批", .power, true⟩
theorem rule_99ecb89ee271_30 (e : Evidence) :
    review check_99ecb89ee271_30 e = .met ↔ observed check_99ecb89ee271_30 e :=
  met_iff check_99ecb89ee271_30 e
example : tests check_99ecb89ee271_30 =
    [.met, .deviation, .pending, .processIssue, .pending, .bothIssues, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第十四条（节选）　博物馆、美术馆、科技馆、纪念馆、公共图书馆、文化馆、影剧院、体育场馆、公园、旅游景点、爱国主义教育基地、科普教育基地等场所，应当按照规定向老年教育机构开展老年教育活动免费或者优惠开放。
明示办理依据核对
-/
def check_ea27cbe79a97_14 : Rule :=
  ⟨"博物馆、美术馆、科技馆、纪念馆、公共图书馆、文化馆、影剧院、体育场馆、公园、旅游景点、爱国主义教育基地、科普教育基地等场所，应当", false, "按照规定", "向老年教育机构开展老年教育活动免费或者优惠开放", .rules, false⟩
theorem rule_ea27cbe79a97_14 (e : Evidence) :
    review check_ea27cbe79a97_14 e = .met ↔ observed check_ea27cbe79a97_14 e :=
  met_iff check_ea27cbe79a97_14 e
example : tests check_ea27cbe79a97_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十五条（节选）　企业事业单位、社会组织和个人向见义勇为基金会（协会）的捐赠，可以按照有关规定在缴纳所得税时税前扣除。
可选办理依据核对
-/
def check_fd11b7e61055_35 : Rule :=
  ⟨"企业事业单位、社会组织和个人向见义勇为基金会（协会）的捐赠，可以", true, "按照有关规定", "在缴纳所得税时税前扣除", .rules, false⟩
theorem rule_fd11b7e61055_35 (e : Evidence) :
    review check_fd11b7e61055_35 e = .met ↔ observed check_fd11b7e61055_35 e :=
  met_iff check_fd11b7e61055_35 e
example : tests check_fd11b7e61055_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第十六条（节选）　新建跨越、穿越黔中水利枢纽工程的公路、铁路等，建设单位应当按照规定设置保护黔中水利枢纽工程安全的防护设施。
明示办理依据核对
-/
def check_707974229dac_16 : Rule :=
  ⟨"新建跨越、穿越黔中水利枢纽工程的公路、铁路等，建设单位应当", false, "按照规定", "设置保护黔中水利枢纽工程安全的防护设施", .rules, false⟩
theorem rule_707974229dac_16 (e : Evidence) :
    review check_707974229dac_16 e = .met ↔ observed check_707974229dac_16 e :=
  met_iff check_707974229dac_16 e
example : tests check_707974229dac_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
