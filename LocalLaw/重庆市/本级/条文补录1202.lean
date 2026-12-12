import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十六条（节选）　接到举报的档案主管部门或者有关机关应当及时依法处理。
及时办理
-/
def check_c2fc4ef72123_46 : Rule := ⟨.time, "接到举报的档案主管部门或者有关机关", "及时", "依法处理"⟩
theorem rule_c2fc4ef72123_46 (e : Evidence) :
    review check_c2fc4ef72123_46 e = .complete ↔ fulfilled check_c2fc4ef72123_46 e :=
  complete_iff check_c2fc4ef72123_46 e
example : tests check_c2fc4ef72123_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第十八条（节选）　市、区县（自治县）人民政府林业主管部门应当按照有关规定编制森林火灾应急预案，
依指定依据办理
-/
def check_d4537728a74d_18 : Rule := ⟨.basis, "市、区县（自治县）人民政府林业主管部门", "按照有关规定", "编制森林火灾应急预案"⟩
theorem rule_d4537728a74d_18 (e : Evidence) :
    review check_d4537728a74d_18 e = .complete ↔ fulfilled check_d4537728a74d_18 e :=
  complete_iff check_d4537728a74d_18 e
example : tests check_d4537728a74d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十三条（节选）　市、区县（自治县）人民政府森林防火指挥机构应当定期组织开展森林火灾隐患排查。
周期办理
-/
def check_d4537728a74d_33 : Rule := ⟨.period, "市、区县（自治县）人民政府森林防火指挥机构", "定期", "组织开展森林火灾隐患排查"⟩
theorem rule_d4537728a74d_33 (e : Evidence) :
    review check_d4537728a74d_33 e = .complete ↔ fulfilled check_d4537728a74d_33 e :=
  complete_iff check_d4537728a74d_33 e
example : tests check_d4537728a74d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第四十一条（节选）　对因扑救森林火灾负伤、致残或者牺牲的人员，应当按照国家和市人民政府有关规定给予医疗、抚恤。
依指定依据办理
-/
def check_d4537728a74d_41 : Rule := ⟨.basis, "对因扑救森林火灾负伤、致残或者牺牲的人员，", "按照国家和市人民政府有关规定", "给予医疗、抚恤"⟩
theorem rule_d4537728a74d_41 (e : Evidence) :
    review check_d4537728a74d_41 e = .complete ↔ fulfilled check_d4537728a74d_41 e :=
  complete_iff check_d4537728a74d_41 e
example : tests check_d4537728a74d_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第四十条（节选）　临时占用期满，占用单位应当及时恢复原状。
及时办理
-/
def check_f2bf49c1e2d0_40 : Rule := ⟨.time, "临时占用期满，占用单位", "及时", "恢复原状"⟩
theorem rule_f2bf49c1e2d0_40 (e : Evidence) :
    review check_f2bf49c1e2d0_40 e = .complete ↔ fulfilled check_f2bf49c1e2d0_40 e :=
  complete_iff check_f2bf49c1e2d0_40 e
example : tests check_f2bf49c1e2d0_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十二条（节选）　司法行政部门对涉及经营者经济活动的政策措施进行合法性审查时，发现明显违反公平竞争审查规定的，应当会同市场监管部门开展会商会审，
会同办理
-/
def check_b9136bcbbbc2_12 : Rule := ⟨.joint, "司法行政部门对涉及经营者经济活动的政策措施进行合法性审查时，发现明显违反公平竞争审查规定的，", "会同市场监管部门", "开展会商会审"⟩
theorem rule_b9136bcbbbc2_12 (e : Evidence) :
    review check_b9136bcbbbc2_12 e = .complete ↔ fulfilled check_b9136bcbbbc2_12 e :=
  complete_iff check_b9136bcbbbc2_12 e
example : tests check_b9136bcbbbc2_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第四十五条（节选）　人力社保部门应当会同有关部门建立健全人力资源服务机制，
会同办理
-/
def check_b9136bcbbbc2_45 : Rule := ⟨.joint, "人力社保部门", "会同有关部门", "建立健全人力资源服务机制"⟩
theorem rule_b9136bcbbbc2_45 (e : Evidence) :
    review check_b9136bcbbbc2_45 e = .complete ↔ fulfilled check_b9136bcbbbc2_45 e :=
  complete_iff check_b9136bcbbbc2_45 e
example : tests check_b9136bcbbbc2_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第八条（节选）　气象计量器具应当依照《中华人民共和国计量法》的有关规定进行检定。
依指定依据办理
-/
def check_bedca01ab4e9_8 : Rule := ⟨.basis, "气象计量器具", "依照《中华人民共和国计量法》的有关规定", "进行检定"⟩
theorem rule_bedca01ab4e9_8 (e : Evidence) :
    review check_bedca01ab4e9_8 e = .complete ↔ fulfilled check_bedca01ab4e9_8 e :=
  complete_iff check_bedca01ab4e9_8 e
example : tests check_bedca01ab4e9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第十二条（节选）　对可能产生重大影响的灾害性天气警报以及补充或订正的气象预报，应当及时增播或插播。
及时办理
-/
def check_bedca01ab4e9_12 : Rule := ⟨.time, "对可能产生重大影响的灾害性天气警报以及补充或订正的气象预报，", "及时", "增播或插播"⟩
theorem rule_bedca01ab4e9_12 (e : Evidence) :
    review check_bedca01ab4e9_12 e = .complete ↔ fulfilled check_bedca01ab4e9_12 e :=
  complete_iff check_bedca01ab4e9_12 e
example : tests check_bedca01ab4e9_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十五条（节选）　联合监测网络成员单位应当及时交换和共享气象灾害和防灾减灾相关信息。
及时办理
-/
def check_655ed2704514_15 : Rule := ⟨.time, "联合监测网络成员单位", "及时", "交换和共享气象灾害和防灾减灾相关信息"⟩
theorem rule_655ed2704514_15 (e : Evidence) :
    review check_655ed2704514_15 e = .complete ↔ fulfilled check_655ed2704514_15 e :=
  complete_iff check_655ed2704514_15 e
example : tests check_655ed2704514_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第八条（节选）　船舶、浮动设施应当依照《中华人民共和国船舶登记条例》规定向船舶登记机关申请船舶登记。
依指定依据办理
-/
def check_9ab1719119f5_8 : Rule := ⟨.basis, "船舶、浮动设施", "依照《中华人民共和国船舶登记条例》规定", "向船舶登记机关申请船舶登记"⟩
theorem rule_9ab1719119f5_8 (e : Evidence) :
    review check_9ab1719119f5_8 e = .complete ↔ fulfilled check_9ab1719119f5_8 e :=
  complete_iff check_9ab1719119f5_8 e
example : tests check_9ab1719119f5_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二十二条（节选）　公安机关发现无船名号、无船舶证书、无船籍港的船舶，应当及时告知相关行政机关进行处理，
及时办理
-/
def check_52985f94780a_22 : Rule := ⟨.time, "公安机关发现无船名号、无船舶证书、无船籍港的船舶，", "及时", "告知相关行政机关进行处理"⟩
theorem rule_52985f94780a_22 (e : Evidence) :
    review check_52985f94780a_22 e = .complete ↔ fulfilled check_52985f94780a_22 e :=
  complete_iff check_52985f94780a_22 e
example : tests check_52985f94780a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二十六条（节选）　对水域发现的自然人尸体，公安机关应当及时勘验鉴定，
及时办理
-/
def check_52985f94780a_26 : Rule := ⟨.time, "对水域发现的自然人尸体，公安机关", "及时", "勘验鉴定"⟩
theorem rule_52985f94780a_26 (e : Evidence) :
    review check_52985f94780a_26 e = .complete ↔ fulfilled check_52985f94780a_26 e :=
  complete_iff check_52985f94780a_26 e
example : tests check_52985f94780a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第十三条（节选）　设立专用水文测站应当按照国家规定报市水文机构批准；
依指定依据办理
-/
def check_0a720ed8e961_13 : Rule := ⟨.basis, "设立专用水文测站", "按照国家规定", "报市水文机构批准"⟩
theorem rule_0a720ed8e961_13 (e : Evidence) :
    review check_0a720ed8e961_13 e = .complete ↔ fulfilled check_0a720ed8e961_13 e :=
  complete_iff check_0a720ed8e961_13 e
example : tests check_0a720ed8e961_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十一条（节选）　市、区县（自治县）广播电台、电视台和政府指定的报纸，应当及时播发刊登水文情报预报。
及时办理
-/
def check_0a720ed8e961_21 : Rule := ⟨.time, "市、区县（自治县）广播电台、电视台和政府指定的报纸，", "及时", "播发刊登水文情报预报"⟩
theorem rule_0a720ed8e961_21 (e : Evidence) :
    review check_0a720ed8e961_21 e = .complete ↔ fulfilled check_0a720ed8e961_21 e :=
  complete_iff check_0a720ed8e961_21 e
example : tests check_0a720ed8e961_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十二条（节选）　市、区县（自治县）水行政部门应当会同生态环境、发展改革、交通等有关部门加强江河湖库水量调度管理，
会同办理
-/
def check_a2ce1adef102_22 : Rule := ⟨.joint, "市、区县（自治县）水行政部门", "会同生态环境、发展改革、交通等有关部门", "加强江河湖库水量调度管理"⟩
theorem rule_a2ce1adef102_22 (e : Evidence) :
    review check_a2ce1adef102_22 e = .complete ↔ fulfilled check_a2ce1adef102_22 e :=
  complete_iff check_a2ce1adef102_22 e
example : tests check_a2ce1adef102_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十五条（节选）　市、区县（自治县）人民政府及其有关部门、可能发生水污染事故的企业事业单位和其他生产经营者，应当按照国家和本市有关规定做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
依指定依据办理
-/
def check_a2ce1adef102_25 : Rule := ⟨.basis, "市、区县（自治县）人民政府及其有关部门、可能发生水污染事故的企业事业单位和其他生产经营者，", "按照国家和本市有关规定", "做好突发水污染事故的应急准备、应急处置和事后恢复等工作"⟩
theorem rule_a2ce1adef102_25 (e : Evidence) :
    review check_a2ce1adef102_25 e = .complete ↔ fulfilled check_a2ce1adef102_25 e :=
  complete_iff check_a2ce1adef102_25 e
example : tests check_a2ce1adef102_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十七条（节选）　发生海损或者货物落水事故，船主应当立即采取措施控制、消除污染，
立即办理
-/
def check_a2ce1adef102_37 : Rule := ⟨.time, "发生海损或者货物落水事故，船主", "立即", "采取措施控制、消除污染"⟩
theorem rule_a2ce1adef102_37 (e : Evidence) :
    review check_a2ce1adef102_37 e = .complete ↔ fulfilled check_a2ce1adef102_37 e :=
  complete_iff check_a2ce1adef102_37 e
example : tests check_a2ce1adef102_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第五十五条（节选）　所在地区县（自治县）人民政府应当及时向社会公布有关信息，
及时办理
-/
def check_a2ce1adef102_55 : Rule := ⟨.time, "所在地区县（自治县）人民政府", "及时", "向社会公布有关信息"⟩
theorem rule_a2ce1adef102_55 (e : Evidence) :
    review check_a2ce1adef102_55 e = .complete ↔ fulfilled check_a2ce1adef102_55 e :=
  complete_iff check_a2ce1adef102_55 e
example : tests check_a2ce1adef102_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十七条（节选）　市、区县（自治县）水行政主管部门应当会同环境保护等主管部门提出饮用水水源地名录，
会同办理
-/
def check_53a67d8c3adb_17 : Rule := ⟨.joint, "市、区县（自治县）水行政主管部门", "会同环境保护等主管部门", "提出饮用水水源地名录"⟩
theorem rule_53a67d8c3adb_17 (e : Evidence) :
    review check_53a67d8c3adb_17 e = .complete ↔ fulfilled check_53a67d8c3adb_17 e :=
  complete_iff check_53a67d8c3adb_17 e
example : tests check_53a67d8c3adb_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第二十八条（节选）　申请取水的建设项目应当按照分级管理权限向市、区县（自治县）水行政主管部门一并提交建设项目水资源论证报告书，
依指定依据办理
-/
def check_53a67d8c3adb_28 : Rule := ⟨.basis, "申请取水的建设项目", "按照分级管理权限", "向市、区县（自治县）水行政主管部门一并提交建设项目水资源论证报告书"⟩
theorem rule_53a67d8c3adb_28 (e : Evidence) :
    review check_53a67d8c3adb_28 e = .complete ↔ fulfilled check_53a67d8c3adb_28 e :=
  complete_iff check_53a67d8c3adb_28 e
example : tests check_53a67d8c3adb_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第十六条（节选）　受暴雨、大风、大雾等极端恶劣天气影响期间，船舶应当及时采取安全防范措施，
及时办理
-/
def check_fe14586dbbc0_16 : Rule := ⟨.time, "受暴雨、大风、大雾等极端恶劣天气影响期间，船舶", "及时", "采取安全防范措施"⟩
theorem rule_fe14586dbbc0_16 (e : Evidence) :
    review check_fe14586dbbc0_16 e = .complete ↔ fulfilled check_fe14586dbbc0_16 e :=
  complete_iff check_fe14586dbbc0_16 e
example : tests check_fe14586dbbc0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十二条（节选）　因地质灾害等不可抗力形成阻碍河道行洪的障碍物，区县（自治县）人民政府应当及时组织清除。
及时办理
-/
def check_d67616795869_22 : Rule := ⟨.time, "因地质灾害等不可抗力形成阻碍河道行洪的障碍物，区县（自治县）人民政府", "及时", "组织清除"⟩
theorem rule_d67616795869_22 (e : Evidence) :
    review check_d67616795869_22 e = .complete ↔ fulfilled check_d67616795869_22 e :=
  complete_iff check_d67616795869_22 e
example : tests check_d67616795869_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第二十条（节选）　容易造成群死群伤火灾的人员密集场所、易燃易爆单位、高层和地下公共建筑等火灾高危单位，应当每年至少组织一次消防安全评估，
逐年办理
-/
def check_e044c29a15fc_20 : Rule := ⟨.period, "容易造成群死群伤火灾的人员密集场所、易燃易爆单位、高层和地下公共建筑等火灾高危单位，", "每年", "至少组织一次消防安全评估"⟩
theorem rule_e044c29a15fc_20 (e : Evidence) :
    review check_e044c29a15fc_20 e = .complete ↔ fulfilled check_e044c29a15fc_20 e :=
  complete_iff check_e044c29a15fc_20 e
example : tests check_e044c29a15fc_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第三十七条（节选）　供电企业、用电人应当定期对供用电设施、电气线路进行检测，
周期办理
-/
def check_e044c29a15fc_37 : Rule := ⟨.period, "供电企业、用电人", "定期", "对供用电设施、电气线路进行检测"⟩
theorem rule_e044c29a15fc_37 (e : Evidence) :
    review check_e044c29a15fc_37 e = .complete ↔ fulfilled check_e044c29a15fc_37 e :=
  complete_iff check_e044c29a15fc_37 e
example : tests check_e044c29a15fc_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第四十条（节选）　人民防空地下工程和其他地下建筑，应当按照有关规定设置消防设施、配置逃生、自救器材，
依指定依据办理
-/
def check_e044c29a15fc_40 : Rule := ⟨.basis, "人民防空地下工程和其他地下建筑，", "按照有关规定", "设置消防设施、配置逃生、自救器材"⟩
theorem rule_e044c29a15fc_40 (e : Evidence) :
    review check_e044c29a15fc_40 e = .complete ↔ fulfilled check_e044c29a15fc_40 e :=
  complete_iff check_e044c29a15fc_40 e
example : tests check_e044c29a15fc_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十五条（节选）　人员密集场所发生火灾，该场所的现场工作人员应当立即组织、引导在场人员疏散。
立即办理
-/
def check_e044c29a15fc_55 : Rule := ⟨.time, "人员密集场所发生火灾，该场所的现场工作人员", "立即", "组织、引导在场人员疏散"⟩
theorem rule_e044c29a15fc_55 (e : Evidence) :
    review check_e044c29a15fc_55 e = .complete ↔ fulfilled check_e044c29a15fc_55 e :=
  complete_iff check_e044c29a15fc_55 e
example : tests check_e044c29a15fc_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第十七条（节选）　区县（自治县）燃气管理部门应当会同应急管理、生态环境、消防等有关部门对处置情况进行监督检查。
会同办理
-/
def check_cd55c1200222_17 : Rule := ⟨.joint, "区县（自治县）燃气管理部门", "会同应急管理、生态环境、消防等有关部门", "对处置情况进行监督检查"⟩
theorem rule_cd55c1200222_17 (e : Evidence) :
    review check_cd55c1200222_17 e = .complete ↔ fulfilled check_cd55c1200222_17 e :=
  complete_iff check_cd55c1200222_17 e
example : tests check_cd55c1200222_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第二十九条（节选）　发现安全隐患，液化气经营者应当及时采取措施予以排除；
及时办理
-/
def check_cd55c1200222_29 : Rule := ⟨.time, "发现安全隐患，液化气经营者", "及时", "采取措施予以排除"⟩
theorem rule_cd55c1200222_29 (e : Evidence) :
    review check_cd55c1200222_29 e = .complete ↔ fulfilled check_cd55c1200222_29 e :=
  complete_iff check_cd55c1200222_29 e
example : tests check_cd55c1200222_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第九条（节选）　港口设施建设项目的业主单位，应当按照国家有关规定办理工程质量监督手续。
依指定依据办理
-/
def check_cc0e1a55e400_9 : Rule := ⟨.basis, "港口设施建设项目的业主单位，", "按照国家有关规定", "办理工程质量监督手续"⟩
theorem rule_cc0e1a55e400_9 (e : Evidence) :
    review check_cc0e1a55e400_9 e = .complete ↔ fulfilled check_cc0e1a55e400_9 e :=
  complete_iff check_cc0e1a55e400_9 e
example : tests check_cc0e1a55e400_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第二十一条（节选）　客运船舶不能按时运输旅客的，承运人应当及时报告港口经营人。
及时办理
-/
def check_cc0e1a55e400_21 : Rule := ⟨.time, "客运船舶不能按时运输旅客的，承运人", "及时", "报告港口经营人"⟩
theorem rule_cc0e1a55e400_21 (e : Evidence) :
    review check_cc0e1a55e400_21 e = .complete ↔ fulfilled check_cc0e1a55e400_21 e :=
  complete_iff check_cc0e1a55e400_21 e
example : tests check_cc0e1a55e400_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第二十四条（节选）　接到港口经营人的上述报告，港航管理机构应当及时提出处理意见，
及时办理
-/
def check_cc0e1a55e400_24 : Rule := ⟨.time, "接到港口经营人的上述报告，港航管理机构", "及时", "提出处理意见"⟩
theorem rule_cc0e1a55e400_24 (e : Evidence) :
    review check_cc0e1a55e400_24 e = .complete ↔ fulfilled check_cc0e1a55e400_24 e :=
  complete_iff check_cc0e1a55e400_24 e
example : tests check_cc0e1a55e400_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第十三条（节选）　市林业主管部门应当会同有关部门制定市级重要湿地和一般湿地的认定标准和管理办法。
会同办理
-/
def check_9640681e89ec_13 : Rule := ⟨.joint, "市林业主管部门", "会同有关部门", "制定市级重要湿地和一般湿地的认定标准和管理办法"⟩
theorem rule_9640681e89ec_13 (e : Evidence) :
    review check_9640681e89ec_13 e = .complete ↔ fulfilled check_9640681e89ec_13 e :=
  complete_iff check_9640681e89ec_13 e
example : tests check_9640681e89ec_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第四十七条（节选）　发展改革部门应当会同住房城乡建设主管部门根据物业管理服务等级标准等因素，
会同办理
-/
def check_53b44a05d5c7_47 : Rule := ⟨.joint, "发展改革部门", "会同住房城乡建设主管部门", "根据物业管理服务等级标准等因素"⟩
theorem rule_53b44a05d5c7_47 (e : Evidence) :
    review check_53b44a05d5c7_47 e = .complete ↔ fulfilled check_53b44a05d5c7_47 e :=
  complete_iff check_53b44a05d5c7_47 e
example : tests check_53b44a05d5c7_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七十八条（节选）　督促无效的，应当及时报告公安机关，
及时办理
-/
def check_53b44a05d5c7_78 : Rule := ⟨.time, "督促无效的，", "及时", "报告公安机关"⟩
theorem rule_53b44a05d5c7_78 (e : Evidence) :
    review check_53b44a05d5c7_78 e = .complete ↔ fulfilled check_53b44a05d5c7_78 e :=
  complete_iff check_53b44a05d5c7_78 e
example : tests check_53b44a05d5c7_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十一条（节选）　因共有部分的维护、更新、改造，损害业主专有部分合法权益的，应当及时恢复原状或者赔偿损失。
及时办理
-/
def check_53b44a05d5c7_81 : Rule := ⟨.time, "因共有部分的维护、更新、改造，损害业主专有部分合法权益的，", "及时", "恢复原状或者赔偿损失"⟩
theorem rule_53b44a05d5c7_81 (e : Evidence) :
    review check_53b44a05d5c7_81 e = .complete ↔ fulfilled check_53b44a05d5c7_81 e :=
  complete_iff check_53b44a05d5c7_81 e
example : tests check_53b44a05d5c7_81 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十九条（节选）　物业管理区域共有部位、共有设施设备维修、更新、改造费用情况应当及时进行公示。
及时办理
-/
def check_53b44a05d5c7_89 : Rule := ⟨.time, "物业管理区域共有部位、共有设施设备维修、更新、改造费用情况", "及时", "进行公示"⟩
theorem rule_53b44a05d5c7_89 (e : Evidence) :
    review check_53b44a05d5c7_89 e = .complete ↔ fulfilled check_53b44a05d5c7_89 e :=
  complete_iff check_53b44a05d5c7_89 e
example : tests check_53b44a05d5c7_89 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第十四条（节选）　国家机关、企业事业单位、群团组织、村（居）民委员会应当每年至少动员和组织一次献血活动，
逐年办理
-/
def check_fb96d22bf72a_14 : Rule := ⟨.period, "国家机关、企业事业单位、群团组织、村（居）民委员会", "每年", "至少动员和组织一次献血活动"⟩
theorem rule_fb96d22bf72a_14 (e : Evidence) :
    review check_fb96d22bf72a_14 e = .complete ↔ fulfilled check_fb96d22bf72a_14 e :=
  complete_iff check_fb96d22bf72a_14 e
example : tests check_fb96d22bf72a_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第三十八条（节选）　排污者应当按照法律法规和国务院生态环境主管部门的规定设置、使用排污口，
依指定依据办理
-/
def check_35b3ceb95a12_38 : Rule := ⟨.basis, "排污者", "按照法律法规和国务院生态环境主管部门的规定", "设置、使用排污口"⟩
theorem rule_35b3ceb95a12_38 (e : Evidence) :
    review check_35b3ceb95a12_38 e = .complete ↔ fulfilled check_35b3ceb95a12_38 e :=
  complete_iff check_35b3ceb95a12_38 e
example : tests check_35b3ceb95a12_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第四十四条（节选）　生态环境信用评价结果应当向社会公开并向有关部门和机构通报。
社会公开
-/
def check_35b3ceb95a12_44 : Rule := ⟨.publicNotice, "生态环境信用评价结果", "向社会", "公开并向有关部门和机构通报"⟩
theorem rule_35b3ceb95a12_44 (e : Evidence) :
    review check_35b3ceb95a12_44 e = .complete ↔ fulfilled check_35b3ceb95a12_44 e :=
  complete_iff check_35b3ceb95a12_44 e
example : tests check_35b3ceb95a12_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第七十八条（节选）　市、区县（自治县）人民政府应当根据有关规定建立自然保护区。
依指定依据办理
-/
def check_35b3ceb95a12_78 : Rule := ⟨.basis, "市、区县（自治县）人民政府", "根据有关规定", "建立自然保护区"⟩
theorem rule_35b3ceb95a12_78 (e : Evidence) :
    review check_35b3ceb95a12_78 e = .complete ↔ fulfilled check_35b3ceb95a12_78 e :=
  complete_iff check_35b3ceb95a12_78 e
example : tests check_35b3ceb95a12_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十五条（节选）　企业事业单位或者其他生产经营者造成或者可能造成突发生态环境事件时，应当立即启动突发生态环境事件应急预案，
立即办理
-/
def check_35b3ceb95a12_85 : Rule := ⟨.time, "企业事业单位或者其他生产经营者造成或者可能造成突发生态环境事件时，", "立即", "启动突发生态环境事件应急预案"⟩
theorem rule_35b3ceb95a12_85 (e : Evidence) :
    review check_35b3ceb95a12_85 e = .complete ↔ fulfilled check_35b3ceb95a12_85 e :=
  complete_iff check_35b3ceb95a12_85 e
example : tests check_35b3ceb95a12_85 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十八条（节选）　区县（自治县）有关部门在得知突发生态环境事件信息后，应当立即派人赶赴现场核实，
立即办理
-/
def check_35b3ceb95a12_88 : Rule := ⟨.time, "区县（自治县）有关部门在得知突发生态环境事件信息后，", "立即", "派人赶赴现场核实"⟩
theorem rule_35b3ceb95a12_88 (e : Evidence) :
    review check_35b3ceb95a12_88 e = .complete ↔ fulfilled check_35b3ceb95a12_88 e :=
  complete_iff check_35b3ceb95a12_88 e
example : tests check_35b3ceb95a12_88 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十一条（节选）　生活垃圾处理收费标准应当及时向社会公布。
及时办理
-/
def check_087a2ec4ec71_11 : Rule := ⟨.time, "生活垃圾处理收费标准", "及时", "向社会公布"⟩
theorem rule_087a2ec4ec71_11 (e : Evidence) :
    review check_087a2ec4ec71_11 e = .complete ↔ fulfilled check_087a2ec4ec71_11 e :=
  complete_iff check_087a2ec4ec71_11 e
example : tests check_087a2ec4ec71_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第二十二条（节选）　市城市管理主管部门应当会同商务、文化旅游、市场监管等部门制定一次性用品的目录清单，
会同办理
-/
def check_087a2ec4ec71_22 : Rule := ⟨.joint, "市城市管理主管部门", "会同商务、文化旅游、市场监管等部门", "制定一次性用品的目录清单"⟩
theorem rule_087a2ec4ec71_22 (e : Evidence) :
    review check_087a2ec4ec71_22 e = .complete ↔ fulfilled check_087a2ec4ec71_22 e :=
  complete_iff check_087a2ec4ec71_22 e
example : tests check_087a2ec4ec71_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第三十九条（节选）　市、区县（自治县）城市管理主管部门应当会同相关部门编制生活垃圾应急预案，
会同办理
-/
def check_087a2ec4ec71_39 : Rule := ⟨.joint, "市、区县（自治县）城市管理主管部门", "会同相关部门", "编制生活垃圾应急预案"⟩
theorem rule_087a2ec4ec71_39 (e : Evidence) :
    review check_087a2ec4ec71_39 e = .complete ↔ fulfilled check_087a2ec4ec71_39 e :=
  complete_iff check_087a2ec4ec71_39 e
example : tests check_087a2ec4ec71_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第五十四条（节选）　城市管理主管部门应当向社会公布举报和投诉的方式，
社会公开
-/
def check_087a2ec4ec71_54 : Rule := ⟨.publicNotice, "城市管理主管部门", "向社会", "公布举报和投诉的方式"⟩
theorem rule_087a2ec4ec71_54 (e : Evidence) :
    review check_087a2ec4ec71_54 e = .complete ↔ fulfilled check_087a2ec4ec71_54 e :=
  complete_iff check_087a2ec4ec71_54 e
example : tests check_087a2ec4ec71_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第九条（节选）　市知识产权部门应当每年发布本市知识产权状况公报。
逐年办理
-/
def check_cadb0a146849_9 : Rule := ⟨.period, "市知识产权部门", "每年", "发布本市知识产权状况公报"⟩
theorem rule_cadb0a146849_9 (e : Evidence) :
    review check_cadb0a146849_9 e = .complete ↔ fulfilled check_cadb0a146849_9 e :=
  complete_iff check_cadb0a146849_9 e
example : tests check_cadb0a146849_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第十五条（节选）　知识产权部门应当会同相关部门组织实施商标品牌战略，
会同办理
-/
def check_cadb0a146849_15 : Rule := ⟨.joint, "知识产权部门", "会同相关部门", "组织实施商标品牌战略"⟩
theorem rule_cadb0a146849_15 (e : Evidence) :
    review check_cadb0a146849_15 e = .complete ↔ fulfilled check_cadb0a146849_15 e :=
  complete_iff check_cadb0a146849_15 e
example : tests check_cadb0a146849_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第五十二条（节选）　规划自然资源主管部门依法对矿业权人和从事矿产资源勘查开采的技术服务单位、个人进行监督管理，矿业权人和从事矿产资源勘查开采的技术服务单位、个人应当如实报告并提供有关资料，
如实提供
-/
def check_6a8481b08d26_52 : Rule := ⟨.truthful, "规划自然资源主管部门依法对矿业权人和从事矿产资源勘查开采的技术服务单位、个人进行监督管理，矿业权人和从事矿产资源勘查开采的技术服务单位、个人", "如实", "报告并提供有关资料"⟩
theorem rule_6a8481b08d26_52 (e : Evidence) :
    review check_6a8481b08d26_52 e = .complete ↔ fulfilled check_6a8481b08d26_52 e :=
  complete_iff check_6a8481b08d26_52 e
example : tests check_6a8481b08d26_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第二十九条（节选）　被调查的单位及个人必须如实提供情况，
如实提供
-/
def check_e2af3ded93f5_29 : Rule := ⟨.truthful, "被调查的单位及个人", "如实", "提供情况"⟩
theorem rule_e2af3ded93f5_29 (e : Evidence) :
    review check_e2af3ded93f5_29 e = .complete ↔ fulfilled check_e2af3ded93f5_29 e :=
  complete_iff check_e2af3ded93f5_29 e
example : tests check_e2af3ded93f5_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第三十七条（节选）　执行地公安机关应当及时出具解除社区戒毒通知书，
及时办理
-/
def check_ed1e06f43f4a_37 : Rule := ⟨.time, "执行地公安机关", "及时", "出具解除社区戒毒通知书"⟩
theorem rule_ed1e06f43f4a_37 (e : Evidence) :
    review check_ed1e06f43f4a_37 e = .complete ↔ fulfilled check_ed1e06f43f4a_37 e :=
  complete_iff check_ed1e06f43f4a_37 e
example : tests check_ed1e06f43f4a_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十三条（节选）　列入国家非主要农作物登记目录的品种，在推广前应当依照国家规定进行登记。
依指定依据办理
-/
def check_a6e075c21a58_13 : Rule := ⟨.basis, "列入国家非主要农作物登记目录的品种，在推广前", "依照国家规定", "进行登记"⟩
theorem rule_a6e075c21a58_13 (e : Evidence) :
    review check_a6e075c21a58_13 e = .complete ↔ fulfilled check_a6e075c21a58_13 e :=
  complete_iff check_a6e075c21a58_13 e
example : tests check_a6e075c21a58_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十二条（节选）　教育行政部门应当会同有关部门制定未成年人科普计划，
会同办理
-/
def check_2d5068a3b091_12 : Rule := ⟨.joint, "教育行政部门", "会同有关部门", "制定未成年人科普计划"⟩
theorem rule_2d5068a3b091_12 (e : Evidence) :
    review check_2d5068a3b091_12 e = .complete ↔ fulfilled check_2d5068a3b091_12 e :=
  complete_iff check_2d5068a3b091_12 e
example : tests check_2d5068a3b091_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第二十七条（节选）　对社会力量兴办的科普场馆、设施，有关部门应当按照国家有关规定给予优惠。
依指定依据办理
-/
def check_2d5068a3b091_27 : Rule := ⟨.basis, "对社会力量兴办的科普场馆、设施，有关部门", "按照国家有关规定", "给予优惠"⟩
theorem rule_2d5068a3b091_27 (e : Evidence) :
    review check_2d5068a3b091_27 e = .complete ↔ fulfilled check_2d5068a3b091_27 e :=
  complete_iff check_2d5068a3b091_27 e
example : tests check_2d5068a3b091_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第八条（节选）　市、区县（自治县）科学技术行政部门应当会同有关部门建立以信用为基础的科研管理机制，
会同办理
-/
def check_5d8cb914bc4c_8 : Rule := ⟨.joint, "市、区县（自治县）科学技术行政部门", "会同有关部门", "建立以信用为基础的科研管理机制"⟩
theorem rule_5d8cb914bc4c_8 (e : Evidence) :
    review check_5d8cb914bc4c_8 e = .complete ↔ fulfilled check_5d8cb914bc4c_8 e :=
  complete_iff check_5d8cb914bc4c_8 e
example : tests check_5d8cb914bc4c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十条（节选）　市人民政府及其有关部门应当按照国家规定进行科技伦理审查，
依指定依据办理
-/
def check_5d8cb914bc4c_10 : Rule := ⟨.basis, "市人民政府及其有关部门", "按照国家规定", "进行科技伦理审查"⟩
theorem rule_5d8cb914bc4c_10 (e : Evidence) :
    review check_5d8cb914bc4c_10 e = .complete ↔ fulfilled check_5d8cb914bc4c_10 e :=
  complete_iff check_5d8cb914bc4c_10 e
example : tests check_5d8cb914bc4c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第二十四条（节选）　市科学技术行政部门应当会同有关部门建立高新技术企业培育的全流程服务体系，
会同办理
-/
def check_5d8cb914bc4c_24 : Rule := ⟨.joint, "市科学技术行政部门", "会同有关部门", "建立高新技术企业培育的全流程服务体系"⟩
theorem rule_5d8cb914bc4c_24 (e : Evidence) :
    review check_5d8cb914bc4c_24 e = .complete ↔ fulfilled check_5d8cb914bc4c_24 e :=
  complete_iff check_5d8cb914bc4c_24 e
example : tests check_5d8cb914bc4c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十九条（节选）　市知识产权主管部门应当会同有关部门建立重点行业和领域的知识产权协同保护机制，
会同办理
-/
def check_5d8cb914bc4c_59 : Rule := ⟨.joint, "市知识产权主管部门", "会同有关部门", "建立重点行业和领域的知识产权协同保护机制"⟩
theorem rule_5d8cb914bc4c_59 (e : Evidence) :
    review check_5d8cb914bc4c_59 e = .complete ↔ fulfilled check_5d8cb914bc4c_59 e :=
  complete_iff check_5d8cb914bc4c_59 e
example : tests check_5d8cb914bc4c_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十九条（节选）　突发事件应急预案应当按照国家和本市有关规定进行规划、编制、审批、发布、备案、培训、宣传、演练、评估、修订等。
依指定依据办理
-/
def check_423c1931157d_19 : Rule := ⟨.basis, "突发事件应急预案", "按照国家和本市有关规定", "进行规划、编制、审批、发布、备案、培训、宣传、演练、评估、修订等"⟩
theorem rule_423c1931157d_19 (e : Evidence) :
    review check_423c1931157d_19 e = .complete ↔ fulfilled check_423c1931157d_19 e :=
  complete_iff check_423c1931157d_19 e
example : tests check_423c1931157d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十条（节选）　市、区县（自治县）人民政府及其有关部门，乡镇人民政府、街道办事处应当定期组织开展面向社会公众的必要的应急演练。
周期办理
-/
def check_423c1931157d_20 : Rule := ⟨.period, "市、区县（自治县）人民政府及其有关部门，乡镇人民政府、街道办事处", "定期", "组织开展面向社会公众的必要的应急演练"⟩
theorem rule_423c1931157d_20 (e : Evidence) :
    review check_423c1931157d_20 e = .complete ↔ fulfilled check_423c1931157d_20 e :=
  complete_iff check_423c1931157d_20 e
example : tests check_423c1931157d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十七条（节选）　区县（自治县）人民政府及有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会应当及时调解处理可能引发社会安全事件的矛盾纠纷。
及时办理
-/
def check_423c1931157d_27 : Rule := ⟨.time, "区县（自治县）人民政府及有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会", "及时", "调解处理可能引发社会安全事件的矛盾纠纷"⟩
theorem rule_423c1931157d_27 (e : Evidence) :
    review check_423c1931157d_27 e = .complete ↔ fulfilled check_423c1931157d_27 e :=
  complete_iff check_423c1931157d_27 e
example : tests check_423c1931157d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十二条（节选）　公民、法人或者其他组织发现发生突发事件，或者发现可能发生突发事件的异常情况，应当立即向所在地人民政府、有关主管部门或者指定的专业机构报告。
立即办理
-/
def check_423c1931157d_42 : Rule := ⟨.time, "公民、法人或者其他组织发现发生突发事件，或者发现可能发生突发事件的异常情况，", "立即", "向所在地人民政府、有关主管部门或者指定的专业机构报告"⟩
theorem rule_423c1931157d_42 (e : Evidence) :
    review check_423c1931157d_42 e = .complete ↔ fulfilled check_423c1931157d_42 e :=
  complete_iff check_423c1931157d_42 e
example : tests check_423c1931157d_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十条（节选）　区县（自治县）人民政府初判发生特别重大、重大突发事件，或者有事实表明一般、较大的突发事件可能演化为重大、特别重大的突发事件的，应当立即报告市人民政府，
立即办理
-/
def check_423c1931157d_50 : Rule := ⟨.time, "区县（自治县）人民政府初判发生特别重大、重大突发事件，或者有事实表明一般、较大的突发事件可能演化为重大、特别重大的突发事件的，", "立即", "报告市人民政府"⟩
theorem rule_423c1931157d_50 (e : Evidence) :
    review check_423c1931157d_50 e = .complete ↔ fulfilled check_423c1931157d_50 e :=
  complete_iff check_423c1931157d_50 e
example : tests check_423c1931157d_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十四条（节选）　突发事件发生后，乡镇人民政府、街道办事处应当立即调动辖区内应急救援力量，
立即办理
-/
def check_423c1931157d_54 : Rule := ⟨.time, "突发事件发生后，乡镇人民政府、街道办事处", "立即", "调动辖区内应急救援力量"⟩
theorem rule_423c1931157d_54 (e : Evidence) :
    review check_423c1931157d_54 e = .complete ↔ fulfilled check_423c1931157d_54 e :=
  complete_iff check_423c1931157d_54 e
example : tests check_423c1931157d_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第六十条（节选）　突发事件应急处置工作结束后，履行统一领导职责的人民政府应当立即组织对突发事件造成的影响和损失进行调查评估，
立即办理
-/
def check_423c1931157d_60 : Rule := ⟨.time, "突发事件应急处置工作结束后，履行统一领导职责的人民政府", "立即", "组织对突发事件造成的影响和损失进行调查评估"⟩
theorem rule_423c1931157d_60 (e : Evidence) :
    review check_423c1931157d_60 e = .complete ↔ fulfilled check_423c1931157d_60 e :=
  complete_iff check_423c1931157d_60 e
example : tests check_423c1931157d_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第四十条（节选）　发现疑似严重精神障碍患者的，应当及时报告区县（自治县）精神卫生防治技术管理机构，
及时办理
-/
def check_a2c7177e9fd0_40 : Rule := ⟨.time, "发现疑似严重精神障碍患者的，", "及时", "报告区县（自治县）精神卫生防治技术管理机构"⟩
theorem rule_a2c7177e9fd0_40 (e : Evidence) :
    review check_a2c7177e9fd0_40 e = .complete ↔ fulfilled check_a2c7177e9fd0_40 e :=
  complete_iff check_a2c7177e9fd0_40 e
example : tests check_a2c7177e9fd0_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十三条（节选）　制定地方统计调查项目应当按照国家有关规定予以审批，
依指定依据办理
-/
def check_842985b7e795_13 : Rule := ⟨.basis, "制定地方统计调查项目", "按照国家有关规定", "予以审批"⟩
theorem rule_842985b7e795_13 (e : Evidence) :
    review check_842985b7e795_13 e = .complete ↔ fulfilled check_842985b7e795_13 e :=
  complete_iff check_842985b7e795_13 e
example : tests check_842985b7e795_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十六条（节选）　工商、编制、民政、税务、质监等部门，应当及时向本级人民政府统计机构提供统计所需的行政记录资料；
及时办理
-/
def check_842985b7e795_16 : Rule := ⟨.time, "工商、编制、民政、税务、质监等部门，", "及时", "向本级人民政府统计机构提供统计所需的行政记录资料"⟩
theorem rule_842985b7e795_16 (e : Evidence) :
    review check_842985b7e795_16 e = .complete ↔ fulfilled check_842985b7e795_16 e :=
  complete_iff check_842985b7e795_16 e
example : tests check_842985b7e795_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十八条（节选）　市、区县（自治县）人民政府统计机构和有关部门以及乡镇人民政府、街道办事处，应当按照国家和本市有关规定建立统计资料的保存、管理制度，
依指定依据办理
-/
def check_842985b7e795_18 : Rule := ⟨.basis, "市、区县（自治县）人民政府统计机构和有关部门以及乡镇人民政府、街道办事处，", "按照国家和本市有关规定", "建立统计资料的保存、管理制度"⟩
theorem rule_842985b7e795_18 (e : Evidence) :
    review check_842985b7e795_18 e = .complete ↔ fulfilled check_842985b7e795_18 e :=
  complete_iff check_842985b7e795_18 e
example : tests check_842985b7e795_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十九条（节选）　国家机关、企业事业单位和其他组织等统计调查对象，应当按照国家和本市有关规定设置原始记录、统计台账，
依指定依据办理
-/
def check_842985b7e795_19 : Rule := ⟨.basis, "国家机关、企业事业单位和其他组织等统计调查对象，", "按照国家和本市有关规定", "设置原始记录、统计台账"⟩
theorem rule_842985b7e795_19 (e : Evidence) :
    review check_842985b7e795_19 e = .complete ↔ fulfilled check_842985b7e795_19 e :=
  complete_iff check_842985b7e795_19 e
example : tests check_842985b7e795_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第四十条（节选）　市、区县（自治县）人民政府统计机构履行监督检查职责时，有关单位和个人应当如实反映情况，
如实提供
-/
def check_842985b7e795_40 : Rule := ⟨.truthful, "市、区县（自治县）人民政府统计机构履行监督检查职责时，有关单位和个人", "如实", "反映情况"⟩
theorem rule_842985b7e795_40 (e : Evidence) :
    review check_842985b7e795_40 e = .complete ↔ fulfilled check_842985b7e795_40 e :=
  complete_iff check_842985b7e795_40 e
example : tests check_842985b7e795_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第十九条（节选）　按照国家和本市有关规定进行社会统筹的社会保险项目，用人单位应当按时足额为职工缴纳。
按时办理
-/
def check_a8a6f7291199_19 : Rule := ⟨.time, "按照国家和本市有关规定进行社会统筹的社会保险项目，用人单位", "按时", "足额为职工缴纳"⟩
theorem rule_a8a6f7291199_19 (e : Evidence) :
    review check_a8a6f7291199_19 e = .complete ↔ fulfilled check_a8a6f7291199_19 e :=
  complete_iff check_a8a6f7291199_19 e
example : tests check_a8a6f7291199_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第四十一条（节选）　三方应当定期召开协调会议，
周期办理
-/
def check_a8a6f7291199_41 : Rule := ⟨.period, "三方", "定期", "召开协调会议"⟩
theorem rule_a8a6f7291199_41 (e : Evidence) :
    review check_a8a6f7291199_41 e = .complete ↔ fulfilled check_a8a6f7291199_41 e :=
  complete_iff check_a8a6f7291199_41 e
example : tests check_a8a6f7291199_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十二条（节选）　洪水雨涝和地质灾害风险等级高的乡镇（街道）、村（社区）或者村（居）民聚居点，应当每年至少组织一次避险人员转移演练。
逐年办理
-/
def check_7204e72cd1df_12 : Rule := ⟨.period, "洪水雨涝和地质灾害风险等级高的乡镇（街道）、村（社区）或者村（居）民聚居点，", "每年", "至少组织一次避险人员转移演练"⟩
theorem rule_7204e72cd1df_12 (e : Evidence) :
    review check_7204e72cd1df_12 e = .complete ↔ fulfilled check_7204e72cd1df_12 e :=
  complete_iff check_7204e72cd1df_12 e
example : tests check_7204e72cd1df_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十五条（节选）　鼓励单位和个人向区县（自治县）人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会提供自然灾害前兆信息，接到信息的有关单位应当及时核查处理。
及时办理
-/
def check_7204e72cd1df_15 : Rule := ⟨.time, "鼓励单位和个人向区县（自治县）人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会提供自然灾害前兆信息，接到信息的有关单位", "及时", "核查处理"⟩
theorem rule_7204e72cd1df_15 (e : Evidence) :
    review check_7204e72cd1df_15 e = .complete ↔ fulfilled check_7204e72cd1df_15 e :=
  complete_iff check_7204e72cd1df_15 e
example : tests check_7204e72cd1df_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十一条（节选）　收到转移指令的单位应当立即组织本单位生产、经营、管理等区域内的受威胁人员避险转移。
立即办理
-/
def check_7204e72cd1df_21 : Rule := ⟨.time, "收到转移指令的单位", "立即", "组织本单位生产、经营、管理等区域内的受威胁人员避险转移"⟩
theorem rule_7204e72cd1df_21 (e : Evidence) :
    review check_7204e72cd1df_21 e = .complete ↔ fulfilled check_7204e72cd1df_21 e :=
  complete_iff check_7204e72cd1df_21 e
example : tests check_7204e72cd1df_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第二十六条（节选）　通航建筑物建成投入运行前，应当按照国家有关规定进行验收，
依指定依据办理
-/
def check_01b1d183b832_26 : Rule := ⟨.basis, "通航建筑物建成投入运行前，", "按照国家有关规定", "进行验收"⟩
theorem rule_01b1d183b832_26 (e : Evidence) :
    review check_01b1d183b832_26 e = .complete ↔ fulfilled check_01b1d183b832_26 e :=
  complete_iff check_01b1d183b832_26 e
example : tests check_01b1d183b832_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第二十九条（节选）　经鉴定不符合安全要求的，通航建筑物建设单位或者运行单位应当及时采取除险加固等措施，
及时办理
-/
def check_01b1d183b832_29 : Rule := ⟨.time, "经鉴定不符合安全要求的，通航建筑物建设单位或者运行单位", "及时", "采取除险加固等措施"⟩
theorem rule_01b1d183b832_29 (e : Evidence) :
    review check_01b1d183b832_29 e = .complete ↔ fulfilled check_01b1d183b832_29 e :=
  complete_iff check_01b1d183b832_29 e
example : tests check_01b1d183b832_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第十一条（节选）　港口、码头、装卸站、水上服务区或者其他水污染物接收单位应当免费接收船舶生活垃圾。
免费办理
-/
def check_f2ca92bce3e8_11 : Rule := ⟨.free, "港口、码头、装卸站、水上服务区或者其他水污染物接收单位", "免费", "接收船舶生活垃圾"⟩
theorem rule_f2ca92bce3e8_11 (e : Evidence) :
    review check_f2ca92bce3e8_11 e = .complete ↔ fulfilled check_f2ca92bce3e8_11 e :=
  complete_iff check_f2ca92bce3e8_11 e
example : tests check_f2ca92bce3e8_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十四条（节选）　船舶造成或者可能造成水污染事故的，应当立即启动应急预案，
立即办理
-/
def check_f2ca92bce3e8_24 : Rule := ⟨.time, "船舶造成或者可能造成水污染事故的，", "立即", "启动应急预案"⟩
theorem rule_f2ca92bce3e8_24 (e : Evidence) :
    review check_f2ca92bce3e8_24 e = .complete ↔ fulfilled check_f2ca92bce3e8_24 e :=
  complete_iff check_f2ca92bce3e8_24 e
example : tests check_f2ca92bce3e8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第二十八条（节选）　节能主管部门应当会同有关部门制定并公布本市节能技术、节能产品的推广目录，
会同办理
-/
def check_e23e4cd68bef_28 : Rule := ⟨.joint, "节能主管部门", "会同有关部门", "制定并公布本市节能技术、节能产品的推广目录"⟩
theorem rule_e23e4cd68bef_28 (e : Evidence) :
    review check_e23e4cd68bef_28 e = .complete ↔ fulfilled check_e23e4cd68bef_28 e :=
  complete_iff check_e23e4cd68bef_28 e
example : tests check_e23e4cd68bef_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第十条（节选）　行政执法机构应当定期将行政执法统计结果报本级人民政府法制工作机构和本系统上一级行政主管部门。
周期办理
-/
def check_aef139b56dc8_10 : Rule := ⟨.period, "行政执法机构", "定期", "将行政执法统计结果报本级人民政府法制工作机构和本系统上一级行政主管部门"⟩
theorem rule_aef139b56dc8_10 (e : Evidence) :
    review check_aef139b56dc8_10 e = .complete ↔ fulfilled check_aef139b56dc8_10 e :=
  complete_iff check_aef139b56dc8_10 e
example : tests check_aef139b56dc8_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第十六条（节选）　违法或不当的行政行为给公民、法人或其他组织造成了人身或财产损失，纠正行政执法行为的行政执法监督机构应当书面告知受害人获得赔偿的途径和方式。
书面方式
-/
def check_aef139b56dc8_16 : Rule := ⟨.written, "违法或不当的行政行为给公民、法人或其他组织造成了人身或财产损失，纠正行政执法行为的行政执法监督机构", "书面", "告知受害人获得赔偿的途径和方式"⟩
theorem rule_aef139b56dc8_16 (e : Evidence) :
    review check_aef139b56dc8_16 e = .complete ↔ fulfilled check_aef139b56dc8_16 e :=
  complete_iff check_aef139b56dc8_16 e
example : tests check_aef139b56dc8_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三十条（节选）　房产交易必须如实标注房产的实际建筑面积和使用面积。
如实提供
-/
def check_450c84cac489_30 : Rule := ⟨.truthful, "房产交易", "如实", "标注房产的实际建筑面积和使用面积"⟩
theorem rule_450c84cac489_30 (e : Evidence) :
    review check_450c84cac489_30 e = .complete ↔ fulfilled check_450c84cac489_30 e :=
  complete_iff check_450c84cac489_30 e
example : tests check_450c84cac489_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第二十九条（节选）　市交通运输主管部门应当定期组织开展运营期间安全评估工作。
周期办理
-/
def check_ffbbccced29c_29 : Rule := ⟨.period, "市交通运输主管部门", "定期", "组织开展运营期间安全评估工作"⟩
theorem rule_ffbbccced29c_29 (e : Evidence) :
    review check_ffbbccced29c_29 e = .complete ↔ fulfilled check_ffbbccced29c_29 e :=
  complete_iff check_ffbbccced29c_29 e
example : tests check_ffbbccced29c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第十二条（节选）　经登记后上道路行驶的机动车应当依照法律、行政法规的规定定期参加安全技术检验。
依指定依据办理
-/
def check_01e10a361e8c_12 : Rule := ⟨.basis, "经登记后上道路行驶的机动车", "依照法律、行政法规的规定", "定期参加安全技术检验"⟩
theorem rule_01e10a361e8c_12 (e : Evidence) :
    review check_01e10a361e8c_12 e = .complete ↔ fulfilled check_01e10a361e8c_12 e :=
  complete_iff check_01e10a361e8c_12 e
example : tests check_01e10a361e8c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第七十五条（节选）　公安机关交通管理部门及其交通警察对道路交通安全违法行为，应当及时纠正并依法予以处罚。
及时办理
-/
def check_01e10a361e8c_75 : Rule := ⟨.time, "公安机关交通管理部门及其交通警察对道路交通安全违法行为，", "及时", "纠正并依法予以处罚"⟩
theorem rule_01e10a361e8c_75 (e : Evidence) :
    review check_01e10a361e8c_75 e = .complete ↔ fulfilled check_01e10a361e8c_75 e :=
  complete_iff check_01e10a361e8c_75 e
example : tests check_01e10a361e8c_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第九条（节选）　市、区县（自治县）红十字会应当向社会公布遗体和人体器官捐献登记机构的名称、地址、联系方式和工作时间。
社会公开
-/
def check_68808a260b78_9 : Rule := ⟨.publicNotice, "市、区县（自治县）红十字会", "向社会", "公布遗体和人体器官捐献登记机构的名称、地址、联系方式和工作时间"⟩
theorem rule_68808a260b78_9 (e : Evidence) :
    review check_68808a260b78_9 e = .complete ↔ fulfilled check_68808a260b78_9 e :=
  complete_iff check_68808a260b78_9 e
example : tests check_68808a260b78_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十七条（节选）　遗体捐献人死亡后，捐献执行人应当及时通知相应的遗体接受单位。
及时办理
-/
def check_68808a260b78_17 : Rule := ⟨.time, "遗体捐献人死亡后，捐献执行人", "及时", "通知相应的遗体接受单位"⟩
theorem rule_68808a260b78_17 (e : Evidence) :
    review check_68808a260b78_17 e = .complete ↔ fulfilled check_68808a260b78_17 e :=
  complete_iff check_68808a260b78_17 e
example : tests check_68808a260b78_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十八条（节选）　市、区县（自治县）卫生健康部门应当向社会公布遗体接受单位的名称、地址和联系方式。
社会公开
-/
def check_68808a260b78_18 : Rule := ⟨.publicNotice, "市、区县（自治县）卫生健康部门", "向社会", "公布遗体接受单位的名称、地址和联系方式"⟩
theorem rule_68808a260b78_18 (e : Evidence) :
    review check_68808a260b78_18 e = .complete ↔ fulfilled check_68808a260b78_18 e :=
  complete_iff check_68808a260b78_18 e
example : tests check_68808a260b78_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第二十二条（节选）　人体器官捐献人死亡后，捐献执行人或者捐献人的配偶、父母、子女应当及时通知当地红十字会或者相应的人体器官获取组织。
及时办理
-/
def check_68808a260b78_22 : Rule := ⟨.time, "人体器官捐献人死亡后，捐献执行人或者捐献人的配偶、父母、子女", "及时", "通知当地红十字会或者相应的人体器官获取组织"⟩
theorem rule_68808a260b78_22 (e : Evidence) :
    review check_68808a260b78_22 e = .complete ↔ fulfilled check_68808a260b78_22 e :=
  complete_iff check_68808a260b78_22 e
example : tests check_68808a260b78_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第二十三条（节选）　市、区县（自治县）卫生健康部门应当向社会公布人体器官获取组织的名称、地址和联系方式。
社会公开
-/
def check_68808a260b78_23 : Rule := ⟨.publicNotice, "市、区县（自治县）卫生健康部门", "向社会", "公布人体器官获取组织的名称、地址和联系方式"⟩
theorem rule_68808a260b78_23 (e : Evidence) :
    review check_68808a260b78_23 e = .complete ↔ fulfilled check_68808a260b78_23 e :=
  complete_iff check_68808a260b78_23 e
example : tests check_68808a260b78_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三十条（节选）　对无法转交或者误收的邮件，应当及时通知邮政企业，
及时办理
-/
def check_579a902cfc87_30 : Rule := ⟨.time, "对无法转交或者误收的邮件，", "及时", "通知邮政企业"⟩
theorem rule_579a902cfc87_30 (e : Evidence) :
    review check_579a902cfc87_30 e = .complete ↔ fulfilled check_579a902cfc87_30 e :=
  complete_iff check_579a902cfc87_30 e
example : tests check_579a902cfc87_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三十六条（节选）　邮政企业应当向社会公布用户投诉电话，
社会公开
-/
def check_579a902cfc87_36 : Rule := ⟨.publicNotice, "邮政企业", "向社会", "公布用户投诉电话"⟩
theorem rule_579a902cfc87_36 (e : Evidence) :
    review check_579a902cfc87_36 e = .complete ↔ fulfilled check_579a902cfc87_36 e :=
  complete_iff check_579a902cfc87_36 e
example : tests check_579a902cfc87_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三十九条（节选）　快递企业停止经营快递业务的，应当书面告知市邮政管理机构，
书面方式
-/
def check_579a902cfc87_39 : Rule := ⟨.written, "快递企业停止经营快递业务的，", "书面", "告知市邮政管理机构"⟩
theorem rule_579a902cfc87_39 (e : Evidence) :
    review check_579a902cfc87_39 e = .complete ↔ fulfilled check_579a902cfc87_39 e :=
  complete_iff check_579a902cfc87_39 e
example : tests check_579a902cfc87_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十八条（节选）　经营快递业务的企业应当按照国家规定对从业人员加强法制教育、职业道德教育和业务技能培训；
依指定依据办理
-/
def check_579a902cfc87_48 : Rule := ⟨.basis, "经营快递业务的企业", "按照国家规定", "对从业人员加强法制教育、职业道德教育和业务技能培训"⟩
theorem rule_579a902cfc87_48 (e : Evidence) :
    review check_579a902cfc87_48 e = .complete ↔ fulfilled check_579a902cfc87_48 e :=
  complete_iff check_579a902cfc87_48 e
example : tests check_579a902cfc87_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第十条（节选）　市野生动物保护主管部门应当会同有关部门加强本市特有珍贵、濒危野生动物的保护工作，
会同办理
-/
def check_697194218e5e_10 : Rule := ⟨.joint, "市野生动物保护主管部门", "会同有关部门", "加强本市特有珍贵、濒危野生动物的保护工作"⟩
theorem rule_697194218e5e_10 (e : Evidence) :
    review check_697194218e5e_10 e = .complete ↔ fulfilled check_697194218e5e_10 e :=
  complete_iff check_697194218e5e_10 e
example : tests check_697194218e5e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第二十一条（节选）　市场监管、海关、铁路、道路、水运、民航、邮政等部门在开展监督检查工作中查获的野生动物及其制品，应当及时移送野生动物保护主管部门依法处理。
及时办理
-/
def check_697194218e5e_21 : Rule := ⟨.time, "市场监管、海关、铁路、道路、水运、民航、邮政等部门在开展监督检查工作中查获的野生动物及其制品，", "及时", "移送野生动物保护主管部门依法处理"⟩
theorem rule_697194218e5e_21 (e : Evidence) :
    review check_697194218e5e_21 e = .complete ↔ fulfilled check_697194218e5e_21 e :=
  complete_iff check_697194218e5e_21 e
example : tests check_697194218e5e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第十七条（节选）　铁路建设工程竣工，应当按照有关规定组织验收、进行运营安全评估。
依指定依据办理
-/
def check_a86ce9b2de09_17 : Rule := ⟨.basis, "铁路建设工程竣工，", "按照有关规定", "组织验收、进行运营安全评估"⟩
theorem rule_a86ce9b2de09_17 (e : Evidence) :
    review check_a86ce9b2de09_17 e = .complete ↔ fulfilled check_a86ce9b2de09_17 e :=
  complete_iff check_a86ce9b2de09_17 e
example : tests check_a86ce9b2de09_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十二条（节选）　发现不能及时排除并且可能危害铁路安全的隐患，应当及时告知有关部门或者所在地区县（自治县）人民政府依法及时协调处理。
及时办理
-/
def check_a86ce9b2de09_22 : Rule := ⟨.time, "发现不能及时排除并且可能危害铁路安全的隐患，", "及时", "告知有关部门或者所在地区县（自治县）人民政府依法及时协调处理"⟩
theorem rule_a86ce9b2de09_22 (e : Evidence) :
    review check_a86ce9b2de09_22 e = .complete ↔ fulfilled check_a86ce9b2de09_22 e :=
  complete_iff check_a86ce9b2de09_22 e
example : tests check_a86ce9b2de09_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十三条（节选）　市、区县（自治县）人民政府水行政主管部门应当会同有关部门编制本行政区域内的防汛抗旱规划，
会同办理
-/
def check_fc6ab9ce9327_13 : Rule := ⟨.joint, "市、区县（自治县）人民政府水行政主管部门", "会同有关部门", "编制本行政区域内的防汛抗旱规划"⟩
theorem rule_fc6ab9ce9327_13 (e : Evidence) :
    review check_fc6ab9ce9327_13 e = .complete ↔ fulfilled check_fc6ab9ce9327_13 e :=
  complete_iff check_fc6ab9ce9327_13 e
example : tests check_fc6ab9ce9327_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十一条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构应当定期组织气象、水利等有关部门开展防汛抗旱会商，
周期办理
-/
def check_fc6ab9ce9327_21 : Rule := ⟨.period, "市、区县（自治县）人民政府防汛抗旱指挥机构", "定期", "组织气象、水利等有关部门开展防汛抗旱会商"⟩
theorem rule_fc6ab9ce9327_21 (e : Evidence) :
    review check_fc6ab9ce9327_21 e = .complete ↔ fulfilled check_fc6ab9ce9327_21 e :=
  complete_iff check_fc6ab9ce9327_21 e
example : tests check_fc6ab9ce9327_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十五条（节选）　任何单位和个人发现灾害征兆和防洪工程险情，应当立即向当地人民政府或者有关部门、单位报告。
立即办理
-/
def check_fc6ab9ce9327_25 : Rule := ⟨.time, "任何单位和个人发现灾害征兆和防洪工程险情，", "立即", "向当地人民政府或者有关部门、单位报告"⟩
theorem rule_fc6ab9ce9327_25 (e : Evidence) :
    review check_fc6ab9ce9327_25 e = .complete ↔ fulfilled check_fc6ab9ce9327_25 e :=
  complete_iff check_fc6ab9ce9327_25 e
example : tests check_fc6ab9ce9327_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十六条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构应当及时组织有关部门开展本辖区洪旱灾害的核实、统计、分析和评估工作，
及时办理
-/
def check_fc6ab9ce9327_36 : Rule := ⟨.time, "市、区县（自治县）人民政府防汛抗旱指挥机构", "及时", "组织有关部门开展本辖区洪旱灾害的核实、统计、分析和评估工作"⟩
theorem rule_fc6ab9ce9327_36 (e : Evidence) :
    review check_fc6ab9ce9327_36 e = .complete ↔ fulfilled check_fc6ab9ce9327_36 e :=
  complete_iff check_fc6ab9ce9327_36 e
example : tests check_fc6ab9ce9327_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第二十条（节选）　本市已经建成的建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家规定进行抗震性能鉴定，
依指定依据办理
-/
def check_552d0ab6a9d8_20 : Rule := ⟨.basis, "本市已经建成的建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，", "按照国家规定", "进行抗震性能鉴定"⟩
theorem rule_552d0ab6a9d8_20 (e : Evidence) :
    review check_552d0ab6a9d8_20 e = .complete ↔ fulfilled check_552d0ab6a9d8_20 e :=
  complete_iff check_552d0ab6a9d8_20 e
example : tests check_552d0ab6a9d8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第三十条（节选）　地震发生后，市人民政府应当及时组织对地震灾害损失进行调查评估，
及时办理
-/
def check_552d0ab6a9d8_30 : Rule := ⟨.time, "地震发生后，市人民政府", "及时", "组织对地震灾害损失进行调查评估"⟩
theorem rule_552d0ab6a9d8_30 (e : Evidence) :
    review check_552d0ab6a9d8_30 e = .complete ↔ fulfilled check_552d0ab6a9d8_30 e :=
  complete_iff check_552d0ab6a9d8_30 e
example : tests check_552d0ab6a9d8_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第十八条（节选）　用人单位和职工方应当每年就职工年度工资水平、年度工资调整办法和年度工资总收入进行集体协商。
逐年办理
-/
def check_eb6d09f35f2d_18 : Rule := ⟨.period, "用人单位和职工方", "每年", "就职工年度工资水平、年度工资调整办法和年度工资总收入进行集体协商"⟩
theorem rule_eb6d09f35f2d_18 (e : Evidence) :
    review check_eb6d09f35f2d_18 e = .complete ↔ fulfilled check_eb6d09f35f2d_18 e :=
  complete_iff check_eb6d09f35f2d_18 e
example : tests check_eb6d09f35f2d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第十八条（节选）　食品小作坊向食品生产经营者销售食品，应当如实记录销售食品的名称、规格、数量、生产日期、保质期、销售日期以及购货者名称、地址、联系方式等内容，
如实提供
-/
def check_979be1d2888f_18 : Rule := ⟨.truthful, "食品小作坊向食品生产经营者销售食品，", "如实", "记录销售食品的名称、规格、数量、生产日期、保质期、销售日期以及购货者名称、地址、联系方式等内容"⟩
theorem rule_979be1d2888f_18 (e : Evidence) :
    review check_979be1d2888f_18 e = .complete ↔ fulfilled check_979be1d2888f_18 e :=
  complete_iff check_979be1d2888f_18 e
example : tests check_979be1d2888f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第二十一条（节选）　食品小作坊发现其生产经营的食品不符合食品安全标准或者有证据证明可能危害人体健康的，应当立即停止生产经营，
立即办理
-/
def check_979be1d2888f_21 : Rule := ⟨.time, "食品小作坊发现其生产经营的食品不符合食品安全标准或者有证据证明可能危害人体健康的，", "立即", "停止生产经营"⟩
theorem rule_979be1d2888f_21 (e : Evidence) :
    review check_979be1d2888f_21 e = .complete ↔ fulfilled check_979be1d2888f_21 e :=
  complete_iff check_979be1d2888f_21 e
example : tests check_979be1d2888f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第四十四条（节选）　食品小作坊和食品摊贩发生食品安全事故时，应当立即停止生产经营，
立即办理
-/
def check_979be1d2888f_44 : Rule := ⟨.time, "食品小作坊和食品摊贩发生食品安全事故时，", "立即", "停止生产经营"⟩
theorem rule_979be1d2888f_44 (e : Evidence) :
    review check_979be1d2888f_44 e = .complete ↔ fulfilled check_979be1d2888f_44 e :=
  complete_iff check_979be1d2888f_44 e
example : tests check_979be1d2888f_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
