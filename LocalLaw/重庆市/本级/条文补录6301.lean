import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第十一条（节选）　对技术进步产生重大作用并且取得显著经济社会效益的专利技术，或者获得省级以上专利奖的专利，其主要发明人、设计人可以按照规定破格申报相关专业技术职称。
可选办理依据核对
-/
def check_c490ba76abd3_11 : Rule :=
  ⟨"对技术进步产生重大作用并且取得显著经济社会效益的专利技术，或者获得省级以上专利奖的专利，其主要发明人、设计人可以", true, "按照规定", "破格申报相关专业技术职称", .rules, false⟩
theorem rule_c490ba76abd3_11 (e : Evidence) :
    review check_c490ba76abd3_11 e = .met ↔ observed check_c490ba76abd3_11 e :=
  met_iff check_c490ba76abd3_11 e
example : tests check_c490ba76abd3_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第二十六条（节选）　市财政、市发展改革等部门应当按照职责分工依法编制政府性基金、涉企行政事业性收费、涉企保证金以及实行政府定价的经营服务性收费目录清单并向社会公开，
明示办理依据核对
-/
def check_f5a18c8da102_26 : Rule :=
  ⟨"市财政、市发展改革等部门应当", false, "按照职责分工", "依法编制政府性基金、涉企行政事业性收费、涉企保证金以及实行政府定价的经营服务性收费目录清单并向社会公开", .division, false⟩
theorem rule_f5a18c8da102_26 (e : Evidence) :
    review check_f5a18c8da102_26 e = .met ↔ observed check_f5a18c8da102_26 e :=
  met_iff check_f5a18c8da102_26 e
example : tests check_f5a18c8da102_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十八条（节选）　管线行业主管部门和管线权属、管理或者使用单位应当按照规定分别编制本行业、本单位管线突发事件应急预案。
明示办理依据核对
-/
def check_7b5d1b11c9b6_28 : Rule :=
  ⟨"管线行业主管部门和管线权属、管理或者使用单位应当", false, "按照规定", "分别编制本行业、本单位管线突发事件应急预案", .rules, false⟩
theorem rule_7b5d1b11c9b6_28 (e : Evidence) :
    review check_7b5d1b11c9b6_28 e = .met ↔ observed check_7b5d1b11c9b6_28 e :=
  met_iff check_7b5d1b11c9b6_28 e
example : tests check_7b5d1b11c9b6_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第二十三条（节选）　出境定居的，其领取的社会保险金、住房公积金可以按照规定兑换外汇汇出或者携带出境。
可选办理依据核对
-/
def check_9c2f813d52fd_23 : Rule :=
  ⟨"出境定居的，其领取的社会保险金、住房公积金可以", true, "按照规定", "兑换外汇汇出或者携带出境", .rules, false⟩
theorem rule_9c2f813d52fd_23 (e : Evidence) :
    review check_9c2f813d52fd_23 e = .met ↔ observed check_9c2f813d52fd_23 e :=
  met_iff check_9c2f813d52fd_23 e
example : tests check_9c2f813d52fd_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第二十条（节选）　红十字会合并、分立、解散或者被撤销，其财产应当按照有关规定处置。
明示办理依据核对
-/
def check_19c49ad7ff09_20 : Rule :=
  ⟨"红十字会合并、分立、解散或者被撤销，其财产应当", false, "按照有关规定", "处置", .rules, false⟩
theorem rule_19c49ad7ff09_20 (e : Evidence) :
    review check_19c49ad7ff09_20 e = .met ↔ observed check_19c49ad7ff09_20 e :=
  met_iff check_19c49ad7ff09_20 e
example : tests check_19c49ad7ff09_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第七条（节选）　市、区县（自治县）市容环境卫生主管部门应当按照职责分工，根据城市总体规划和市容环境卫生管理工作需要，
明示办理依据核对
-/
def check_2d3be3925d68_7 : Rule :=
  ⟨"市、区县（自治县）市容环境卫生主管部门应当", false, "按照职责分工", "根据城市总体规划和市容环境卫生管理工作需要", .division, false⟩
theorem rule_2d3be3925d68_7 (e : Evidence) :
    review check_2d3be3925d68_7 e = .met ↔ observed check_2d3be3925d68_7 e :=
  met_iff check_2d3be3925d68_7 e
example : tests check_2d3be3925d68_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二十五条（节选）　工业用地使用权人经批准后可以按照有关规定对土地进行重大产业项目再开发，
可选办理依据核对
-/
def check_319d75fe0530_25 : Rule :=
  ⟨"工业用地使用权人经批准后可以", true, "按照有关规定", "对土地进行重大产业项目再开发", .rules, false⟩
theorem rule_319d75fe0530_25 (e : Evidence) :
    review check_319d75fe0530_25 e = .met ↔ observed check_319d75fe0530_25 e :=
  met_iff check_319d75fe0530_25 e
example : tests check_319d75fe0530_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第十一条（节选）　规模化供水工程，应当按照有关规定组建项目法人，
明示办理依据核对
-/
def check_c4c5ea623b58_11 : Rule :=
  ⟨"规模化供水工程，应当", false, "按照有关规定", "组建项目法人", .rules, false⟩
theorem rule_c4c5ea623b58_11 (e : Evidence) :
    review check_c4c5ea623b58_11 e = .met ↔ observed check_c4c5ea623b58_11 e :=
  met_iff check_c4c5ea623b58_11 e
example : tests check_c4c5ea623b58_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十条（节选）　市、区县（自治县）标准化行政主管部门和有关行政主管部门应当依照法定职责，对团体标准和企业标准的制定和实施进行监管，
明示办理依据核对
-/
def check_3439c55e06f6_30 : Rule :=
  ⟨"市、区县（自治县）标准化行政主管部门和有关行政主管部门应当", false, "依照法定职责", "对团体标准和企业标准的制定和实施进行监管", .division, false⟩
theorem rule_3439c55e06f6_30 (e : Evidence) :
    review check_3439c55e06f6_30 e = .met ↔ observed check_3439c55e06f6_30 e :=
  met_iff check_3439c55e06f6_30 e
example : tests check_3439c55e06f6_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十一条（节选）　持卡人可以按照规定凭社会保障卡享受旅游景区入园游览等便利服务。
可选办理依据核对
-/
def check_c0ee4c4494de_11 : Rule :=
  ⟨"持卡人可以", true, "按照规定", "凭社会保障卡享受旅游景区入园游览等便利服务", .rules, false⟩
theorem rule_c0ee4c4494de_11 (e : Evidence) :
    review check_c0ee4c4494de_11 e = .met ↔ observed check_c0ee4c4494de_11 e :=
  met_iff check_c0ee4c4494de_11 e
example : tests check_c0ee4c4494de_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十七条（节选）　通过调整岗位设置难以满足创新工作需求的，还可以按照规定申请设置特设岗位，
可选办理依据核对
-/
def check_5d8cb914bc4c_37 : Rule :=
  ⟨"通过调整岗位设置难以满足创新工作需求的，还可以", true, "按照规定", "申请设置特设岗位", .rules, false⟩
theorem rule_5d8cb914bc4c_37 (e : Evidence) :
    review check_5d8cb914bc4c_37 e = .met ↔ observed check_5d8cb914bc4c_37 e :=
  met_iff check_5d8cb914bc4c_37 e
example : tests check_5d8cb914bc4c_37 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十四条（节选）　对于研发创新、科技孵化、工业设计、软件信息、检验检测认证等与制造业紧密相关的生产性服务业用地，可以按照规定在现有工业用地类型中增设新型产业用地类型。
可选办理依据核对
-/
def check_5d8cb914bc4c_64 : Rule :=
  ⟨"对于研发创新、科技孵化、工业设计、软件信息、检验检测认证等与制造业紧密相关的生产性服务业用地，可以", true, "按照规定", "在现有工业用地类型中增设新型产业用地类型", .rules, false⟩
theorem rule_5d8cb914bc4c_64 (e : Evidence) :
    review check_5d8cb914bc4c_64 e = .met ↔ observed check_5d8cb914bc4c_64 e :=
  met_iff check_5d8cb914bc4c_64 e
example : tests check_5d8cb914bc4c_64 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第十九条（节选）　对于严重侵害公民、法人和其他组织的合法权益或者公共利益的行政执法违法行为，行政执法监督机构查处后应当依照有关规定将处理结果公开。
明示办理依据核对
-/
def check_aef139b56dc8_19 : Rule :=
  ⟨"对于严重侵害公民、法人和其他组织的合法权益或者公共利益的行政执法违法行为，行政执法监督机构查处后应当", false, "依照有关规定", "将处理结果公开", .rules, false⟩
theorem rule_aef139b56dc8_19 (e : Evidence) :
    review check_aef139b56dc8_19 e = .met ↔ observed check_aef139b56dc8_19 e :=
  met_iff check_aef139b56dc8_19 e
example : tests check_aef139b56dc8_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
