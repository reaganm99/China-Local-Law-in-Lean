import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十九条（节选）　负责农村公路日常养护的单位或者个人应当按照规定进行农村公路路况巡查，
明示办理依据核对
-/
def check_03304b9e1c24_29 : Rule :=
  ⟨"负责农村公路日常养护的单位或者个人应当", false, "按照规定", "进行农村公路路况巡查", .rules, false⟩
theorem rule_03304b9e1c24_29 (e : Evidence) :
    review check_03304b9e1c24_29 e = .met ↔ observed check_03304b9e1c24_29 e :=
  met_iff check_03304b9e1c24_29 e
example : tests check_03304b9e1c24_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第三十三条（节选）　制造业企业在工业性质国有建设用地上已确权登记的厂房、仓库等物业，其国有建设用地使用权以及房屋所有权可以按照规定申请办理分割。
可选办理依据核对
-/
def check_6c2d48c4bdde_33 : Rule :=
  ⟨"制造业企业在工业性质国有建设用地上已确权登记的厂房、仓库等物业，其国有建设用地使用权以及房屋所有权可以", true, "按照规定", "申请办理分割", .rules, false⟩
theorem rule_6c2d48c4bdde_33 (e : Evidence) :
    review check_6c2d48c4bdde_33 e = .met ↔ observed check_6c2d48c4bdde_33 e :=
  met_iff check_6c2d48c4bdde_33 e
example : tests check_6c2d48c4bdde_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第四十三条（节选）　制定机关应当按照职责通过备案审查信息平台，
明示办理依据核对
-/
def check_b392c501fc4c_43 : Rule :=
  ⟨"制定机关应当", false, "按照职责", "通过备案审查信息平台", .division, false⟩
theorem rule_b392c501fc4c_43 (e : Evidence) :
    review check_b392c501fc4c_43 e = .met ↔ observed check_b392c501fc4c_43 e :=
  met_iff check_b392c501fc4c_43 e
example : tests check_b392c501fc4c_43 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第十二条（节选）　因发展水电、风电、光伏等产业或者开发矿藏等资源依法占用农村集体土地的，应当按照规定给予农村集体经济组织补偿，
明示办理依据核对
-/
def check_dcaef41681b2_12 : Rule :=
  ⟨"因发展水电、风电、光伏等产业或者开发矿藏等资源依法占用农村集体土地的，应当", false, "按照规定", "给予农村集体经济组织补偿", .rules, false⟩
theorem rule_dcaef41681b2_12 (e : Evidence) :
    review check_dcaef41681b2_12 e = .met ↔ observed check_dcaef41681b2_12 e :=
  met_iff check_dcaef41681b2_12 e
example : tests check_dcaef41681b2_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第三十二条（节选）　发生森林火灾，县级以上人民政府森林防灭火指挥机构或者乡镇人民政府、街道办事处及有关单位应当按照规定立即启动森林火灾应急预案、应急处置办法或者应急处置方案，
明示办理依据核对
-/
def check_c93d9065b1c4_32 : Rule :=
  ⟨"发生森林火灾，县级以上人民政府森林防灭火指挥机构或者乡镇人民政府、街道办事处及有关单位应当", false, "按照规定", "立即启动森林火灾应急预案、应急处置办法或者应急处置方案", .rules, false⟩
theorem rule_c93d9065b1c4_32 (e : Evidence) :
    review check_c93d9065b1c4_32 e = .met ↔ observed check_c93d9065b1c4_32 e :=
  met_iff check_c93d9065b1c4_32 e
example : tests check_c93d9065b1c4_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第三十三条（节选）　发生森林火灾，各级人民政府和森林防灭火指挥机构负责人应当按照有关规定赶赴现场组织指挥扑救森林火灾。
明示办理依据核对
-/
def check_c93d9065b1c4_33 : Rule :=
  ⟨"发生森林火灾，各级人民政府和森林防灭火指挥机构负责人应当", false, "按照有关规定", "赶赴现场组织指挥扑救森林火灾", .rules, false⟩
theorem rule_c93d9065b1c4_33 (e : Evidence) :
    review check_c93d9065b1c4_33 e = .met ↔ observed check_c93d9065b1c4_33 e :=
  met_iff check_c93d9065b1c4_33 e
example : tests check_c93d9065b1c4_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第十一条（节选）　气瓶充装单位应当按照规定在登记的气瓶瓶体上标识唯一识别编号；
明示办理依据核对
-/
def check_77abbe477540_11 : Rule :=
  ⟨"气瓶充装单位应当", false, "按照规定", "在登记的气瓶瓶体上标识唯一识别编号", .rules, false⟩
theorem rule_77abbe477540_11 (e : Evidence) :
    review check_77abbe477540_11 e = .met ↔ observed check_77abbe477540_11 e :=
  met_iff check_77abbe477540_11 e
example : tests check_77abbe477540_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第十条（节选）　县级以上气象主管机构所属的气象台站应当按照职责分工统一制作和发布气象预报和灾害性天气警报，
明示办理依据核对
-/
def check_0a929c6257c0_10 : Rule :=
  ⟨"县级以上气象主管机构所属的气象台站应当", false, "按照职责分工", "统一制作和发布气象预报和灾害性天气警报", .division, false⟩
theorem rule_0a929c6257c0_10 (e : Evidence) :
    review check_0a929c6257c0_10 e = .met ↔ observed check_0a929c6257c0_10 e :=
  met_iff check_0a929c6257c0_10 e
example : tests check_0a929c6257c0_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第二十五条（节选）　包装物或者标识上应当按照规定标明产品的品名、产地、生产者、生产日期等内容；
明示办理依据核对
-/
def check_60ca16bfb4cf_25 : Rule :=
  ⟨"包装物或者标识上应当", false, "按照规定", "标明产品的品名、产地、生产者、生产日期等内容", .rules, false⟩
theorem rule_60ca16bfb4cf_25 (e : Evidence) :
    review check_60ca16bfb4cf_25 e = .met ↔ observed check_60ca16bfb4cf_25 e :=
  met_iff check_60ca16bfb4cf_25 e
example : tests check_60ca16bfb4cf_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第十五条（节选）　电信业务经营者应当按照相关规定发送公益法治宣传信息。
明示办理依据核对
-/
def check_b7dbaa5b76f6_15 : Rule :=
  ⟨"电信业务经营者应当", false, "按照相关规定", "发送公益法治宣传信息", .rules, false⟩
theorem rule_b7dbaa5b76f6_15 (e : Evidence) :
    review check_b7dbaa5b76f6_15 e = .met ↔ observed check_b7dbaa5b76f6_15 e :=
  met_iff check_b7dbaa5b76f6_15 e
example : tests check_b7dbaa5b76f6_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第九条（节选）　单位和被保险人必须按规定的标准逐月缴纳养老保险费。
明示办理依据核对
-/
def check_dbc68c29efae_9 : Rule :=
  ⟨"单位和被保险人必须", false, "按规定的标准", "逐月缴纳养老保险费", .standard, false⟩
theorem rule_dbc68c29efae_9 (e : Evidence) :
    review check_dbc68c29efae_9 e = .met ↔ observed check_dbc68c29efae_9 e :=
  met_iff check_dbc68c29efae_9 e
example : tests check_dbc68c29efae_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第八条（节选）　对在突发事件应对工作中做出突出贡献的单位和个人，县级以上人民政府应当按照规定给予表彰、奖励。
明示办理依据核对
-/
def check_200647ffa78f_8 : Rule :=
  ⟨"对在突发事件应对工作中做出突出贡献的单位和个人，县级以上人民政府应当", false, "按照规定", "给予表彰、奖励", .rules, false⟩
theorem rule_200647ffa78f_8 (e : Evidence) :
    review check_200647ffa78f_8 e = .met ↔ observed check_200647ffa78f_8 e :=
  met_iff check_200647ffa78f_8 e
example : tests check_200647ffa78f_8 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第十六条（节选）　行政事业性收费收入应当按照规定上缴，
明示办理依据核对
-/
def check_89d8cbfbea7f_16 : Rule :=
  ⟨"行政事业性收费收入应当", false, "按照规定", "上缴", .rules, false⟩
theorem rule_89d8cbfbea7f_16 (e : Evidence) :
    review check_89d8cbfbea7f_16 e = .met ↔ observed check_89d8cbfbea7f_16 e :=
  met_iff check_89d8cbfbea7f_16 e
example : tests check_89d8cbfbea7f_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第三十八条（节选）　在道路上作业的人员应当按照规定穿着反光服饰，
明示办理依据核对
-/
def check_9798e26ad56c_38 : Rule :=
  ⟨"在道路上作业的人员应当", false, "按照规定", "穿着反光服饰", .rules, false⟩
theorem rule_9798e26ad56c_38 (e : Evidence) :
    review check_9798e26ad56c_38 e = .met ↔ observed check_9798e26ad56c_38 e :=
  met_iff check_9798e26ad56c_38 e
example : tests check_9798e26ad56c_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
