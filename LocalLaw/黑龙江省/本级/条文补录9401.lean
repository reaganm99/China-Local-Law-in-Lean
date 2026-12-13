import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第六条（节选）　省、各片区所在地设区的市及各片区应当按照有关规定建立容错纠错机制。
按明文援引核对办理
-/
def check_113d7b3ae463_6 : Rule :=
  ⟨"省、各片区所在地设区的市及各片区应当", "按照", "有关规定", "建立容错纠错机制", .direct⟩
theorem rule_113d7b3ae463_6 (e : Evidence) :
    review check_113d7b3ae463_6 e = success check_113d7b3ae463_6.mode ↔
    e.scope check_113d7b3ae463_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_113d7b3ae463_6.authority = .yes ∧ e.version check_113d7b3ae463_6.authority = .yes ∧
    route check_113d7b3ae463_6 e = .yes ∧ e.performed check_113d7b3ae463_6.act = .yes ∧
    e.conformity check_113d7b3ae463_6.authority check_113d7b3ae463_6.act = .yes :=
  success_iff check_113d7b3ae463_6 e
example : tests check_113d7b3ae463_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十九条（节选）　地方性法规案的提出和审议按照《黑龙江省人民代表大会及其常务委员会立法条例》的规定进行。
按明文援引核对办理
-/
def check_7e6495edd671_59 : Rule :=
  ⟨"地方性法规案的提出和审议", "按照", "《黑龙江省人民代表大会及其常务委员会立法条例》的规定", "进行", .direct⟩
theorem rule_7e6495edd671_59 (e : Evidence) :
    review check_7e6495edd671_59 e = success check_7e6495edd671_59.mode ↔
    e.scope check_7e6495edd671_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7e6495edd671_59.authority = .yes ∧ e.version check_7e6495edd671_59.authority = .yes ∧
    route check_7e6495edd671_59 e = .yes ∧ e.performed check_7e6495edd671_59.act = .yes ∧
    e.conformity check_7e6495edd671_59.authority check_7e6495edd671_59.act = .yes :=
  success_iff check_7e6495edd671_59 e
example : tests check_7e6495edd671_59 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十五条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_812790524f39_45 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_812790524f39_45 (e : Evidence) :
    review check_812790524f39_45 e = success check_812790524f39_45.mode ↔
    e.scope check_812790524f39_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_812790524f39_45.authority = .yes ∧ e.version check_812790524f39_45.authority = .yes ∧
    route check_812790524f39_45 e = .yes ∧ e.performed check_812790524f39_45.act = .yes ∧
    e.conformity check_812790524f39_45.authority check_812790524f39_45.act = .yes :=
  success_iff check_812790524f39_45 e
example : tests check_812790524f39_45 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第三十一条（节选）　建设单位应当在销售房屋前，按照国家规定通过招投标方式选聘前期物业服务人。
按明文援引核对办理
-/
def check_e2ed5c52b1e0_31 : Rule :=
  ⟨"建设单位应当在销售房屋前，", "按照", "国家规定", "通过招投标方式选聘前期物业服务人", .direct⟩
theorem rule_e2ed5c52b1e0_31 (e : Evidence) :
    review check_e2ed5c52b1e0_31 e = success check_e2ed5c52b1e0_31.mode ↔
    e.scope check_e2ed5c52b1e0_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e2ed5c52b1e0_31.authority = .yes ∧ e.version check_e2ed5c52b1e0_31.authority = .yes ∧
    route check_e2ed5c52b1e0_31 e = .yes ∧ e.performed check_e2ed5c52b1e0_31.act = .yes ∧
    e.conformity check_e2ed5c52b1e0_31.authority check_e2ed5c52b1e0_31.act = .yes :=
  success_iff check_e2ed5c52b1e0_31 e
example : tests check_e2ed5c52b1e0_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十条（节选）　退役优秀运动员被院校录取后，户口迁入院校，在校学习期间的体育津贴由原单位发放，毕业后工资标准按照应届毕业生定级的规定办理。
按明文援引核对办理
-/
def check_bb38994544c2_30 : Rule :=
  ⟨"退役优秀运动员被院校录取后，户口迁入院校，在校学习期间的体育津贴由原单位发放，毕业后工资标准", "按照", "应届毕业生定级的规定", "办理", .direct⟩
theorem rule_bb38994544c2_30 (e : Evidence) :
    review check_bb38994544c2_30 e = success check_bb38994544c2_30.mode ↔
    e.scope check_bb38994544c2_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bb38994544c2_30.authority = .yes ∧ e.version check_bb38994544c2_30.authority = .yes ∧
    route check_bb38994544c2_30 e = .yes ∧ e.performed check_bb38994544c2_30.act = .yes ∧
    e.conformity check_bb38994544c2_30.authority check_bb38994544c2_30.act = .yes :=
  success_iff check_bb38994544c2_30 e
example : tests check_bb38994544c2_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第十二条（节选）　发行中国体育彩票应当由省体育彩票管理机构按照国家体育主管部门和国务院财政部门的规定组织实施。
按明文援引核对办理
-/
def check_cb96892ab8e8_12 : Rule :=
  ⟨"发行中国体育彩票应当由省体育彩票管理机构", "按照", "国家体育主管部门和国务院财政部门的规定", "组织实施", .direct⟩
theorem rule_cb96892ab8e8_12 (e : Evidence) :
    review check_cb96892ab8e8_12 e = success check_cb96892ab8e8_12.mode ↔
    e.scope check_cb96892ab8e8_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cb96892ab8e8_12.authority = .yes ∧ e.version check_cb96892ab8e8_12.authority = .yes ∧
    route check_cb96892ab8e8_12 e = .yes ∧ e.performed check_cb96892ab8e8_12.act = .yes ∧
    e.conformity check_cb96892ab8e8_12.authority check_cb96892ab8e8_12.act = .yes :=
  success_iff check_cb96892ab8e8_12 e
example : tests check_cb96892ab8e8_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第二十二条（节选）　林权确定后，由县级以上人民政府依照有关规定颁发权属证书。
按明文援引核对办理
-/
def check_b4b01a578af5_22 : Rule :=
  ⟨"林权确定后，由县级以上人民政府", "依照", "有关规定", "颁发权属证书", .direct⟩
theorem rule_b4b01a578af5_22 (e : Evidence) :
    review check_b4b01a578af5_22 e = success check_b4b01a578af5_22.mode ↔
    e.scope check_b4b01a578af5_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b4b01a578af5_22.authority = .yes ∧ e.version check_b4b01a578af5_22.authority = .yes ∧
    route check_b4b01a578af5_22 e = .yes ∧ e.performed check_b4b01a578af5_22.act = .yes ∧
    e.conformity check_b4b01a578af5_22.authority check_b4b01a578af5_22.act = .yes :=
  success_iff check_b4b01a578af5_22 e
example : tests check_b4b01a578af5_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十六条（节选）　由于前款情形造成严重后果的，由单位依照法律、法规规定转交有关部门查处。
按明文援引核对办理
-/
def check_b8a8b0246b34_26 : Rule :=
  ⟨"由于前款情形造成严重后果的，由单位", "依照", "法律、法规规定", "转交有关部门查处", .direct⟩
theorem rule_b8a8b0246b34_26 (e : Evidence) :
    review check_b8a8b0246b34_26 e = success check_b8a8b0246b34_26.mode ↔
    e.scope check_b8a8b0246b34_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b8a8b0246b34_26.authority = .yes ∧ e.version check_b8a8b0246b34_26.authority = .yes ∧
    route check_b8a8b0246b34_26 e = .yes ∧ e.performed check_b8a8b0246b34_26.act = .yes ∧
    e.conformity check_b8a8b0246b34_26.authority check_b8a8b0246b34_26.act = .yes :=
  success_iff check_b8a8b0246b34_26 e
example : tests check_b8a8b0246b34_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第二条（节选）　实行政府定价和政府指导价的商品和服务，按照有关价格管理的规定执行。
按明文援引核对办理
-/
def check_5381e953ac77_2 : Rule :=
  ⟨"实行政府定价和政府指导价的商品和服务，", "按照", "有关价格管理的规定", "执行", .direct⟩
theorem rule_5381e953ac77_2 (e : Evidence) :
    review check_5381e953ac77_2 e = success check_5381e953ac77_2.mode ↔
    e.scope check_5381e953ac77_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5381e953ac77_2.authority = .yes ∧ e.version check_5381e953ac77_2.authority = .yes ∧
    route check_5381e953ac77_2 e = .yes ∧ e.performed check_5381e953ac77_2.act = .yes ∧
    e.conformity check_5381e953ac77_2.authority check_5381e953ac77_2.act = .yes :=
  success_iff check_5381e953ac77_2 e
example : tests check_5381e953ac77_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第九条（节选）　职工生育保险费由用人单位按照规定缴纳，职工不缴纳生育保险费。
按明文援引核对办理
-/
def check_afcbd31cdcbd_9 : Rule :=
  ⟨"职工生育保险费由用人单位", "按照", "规定", "缴纳，职工不缴纳生育保险费", .direct⟩
theorem rule_afcbd31cdcbd_9 (e : Evidence) :
    review check_afcbd31cdcbd_9 e = success check_afcbd31cdcbd_9.mode ↔
    e.scope check_afcbd31cdcbd_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_afcbd31cdcbd_9.authority = .yes ∧ e.version check_afcbd31cdcbd_9.authority = .yes ∧
    route check_afcbd31cdcbd_9 e = .yes ∧ e.performed check_afcbd31cdcbd_9.act = .yes ∧
    e.conformity check_afcbd31cdcbd_9.authority check_afcbd31cdcbd_9.act = .yes :=
  success_iff check_afcbd31cdcbd_9 e
example : tests check_afcbd31cdcbd_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十三条（节选）　建设项目占用土地，涉及未利用地转为建设用地的，参照农用地转用的规定办理审批手续。
按参照援引核对办理
-/
def check_c35184502caf_33 : Rule :=
  ⟨"建设项目占用土地，涉及未利用地转为建设用地的，", "参照", "农用地转用的规定", "办理审批手续", .analogous⟩
theorem rule_c35184502caf_33 (e : Evidence) :
    review check_c35184502caf_33 e = success check_c35184502caf_33.mode ↔
    e.scope check_c35184502caf_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c35184502caf_33.authority = .yes ∧ e.version check_c35184502caf_33.authority = .yes ∧
    route check_c35184502caf_33 e = .yes ∧ e.performed check_c35184502caf_33.act = .yes ∧
    e.conformity check_c35184502caf_33.authority check_c35184502caf_33.act = .yes :=
  success_iff check_c35184502caf_33 e
example : tests check_c35184502caf_33 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十六条（节选）　征收农用地的土地补偿费、安置补助费标准，按照省人民政府制定公布的区片综合地价的规定执行。
按明文援引核对办理
-/
def check_c35184502caf_36 : Rule :=
  ⟨"征收农用地的土地补偿费、安置补助费标准，", "按照", "省人民政府制定公布的区片综合地价的规定", "执行", .direct⟩
theorem rule_c35184502caf_36 (e : Evidence) :
    review check_c35184502caf_36 e = success check_c35184502caf_36.mode ↔
    e.scope check_c35184502caf_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c35184502caf_36.authority = .yes ∧ e.version check_c35184502caf_36.authority = .yes ∧
    route check_c35184502caf_36 e = .yes ∧ e.performed check_c35184502caf_36.act = .yes ∧
    e.conformity check_c35184502caf_36.authority check_c35184502caf_36.act = .yes :=
  success_iff check_c35184502caf_36 e
example : tests check_c35184502caf_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十七条（节选）　征收农用地以外的其他土地、地上附着物和青苗等的补偿标准，按照省人民政府制定公布的区片综合地价的规定执行。
按明文援引核对办理
-/
def check_c35184502caf_37 : Rule :=
  ⟨"征收农用地以外的其他土地、地上附着物和青苗等的补偿标准，", "按照", "省人民政府制定公布的区片综合地价的规定", "执行", .direct⟩
theorem rule_c35184502caf_37 (e : Evidence) :
    review check_c35184502caf_37 e = success check_c35184502caf_37.mode ↔
    e.scope check_c35184502caf_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c35184502caf_37.authority = .yes ∧ e.version check_c35184502caf_37.authority = .yes ∧
    route check_c35184502caf_37 e = .yes ∧ e.performed check_c35184502caf_37.act = .yes ∧
    e.conformity check_c35184502caf_37.authority check_c35184502caf_37.act = .yes :=
  success_iff check_c35184502caf_37 e
example : tests check_c35184502caf_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第二十八条（节选）　宗教活动场所接收常住或者暂住人员应当严格把关、核查身份，按照有关规定申报办理户口登记或者居住登记，并建立本场所常住人员档案，记录留存暂住人员基本情况信息。
按明文援引核对办理
-/
def check_38e54e2cbd06_28 : Rule :=
  ⟨"宗教活动场所接收常住或者暂住人员应当严格把关、核查身份，", "按照", "有关规定", "申报办理户口登记或者居住登记，并建立本场所常住人员档案，记录留存暂住人员基本情况信息", .direct⟩
theorem rule_38e54e2cbd06_28 (e : Evidence) :
    review check_38e54e2cbd06_28 e = success check_38e54e2cbd06_28.mode ↔
    e.scope check_38e54e2cbd06_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_38e54e2cbd06_28.authority = .yes ∧ e.version check_38e54e2cbd06_28.authority = .yes ∧
    route check_38e54e2cbd06_28 e = .yes ∧ e.performed check_38e54e2cbd06_28.act = .yes ∧
    e.conformity check_38e54e2cbd06_28.authority check_38e54e2cbd06_28.act = .yes :=
  success_iff check_38e54e2cbd06_28 e
example : tests check_38e54e2cbd06_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第七十二条（节选）　常务委员会对上级国家机关在其行政区域内设立的实行垂直管理的机关，参照本办法的规定实施监督。
按参照援引核对办理
-/
def check_4c1bc09cc0a7_72 : Rule :=
  ⟨"常务委员会对上级国家机关在其行政区域内设立的实行垂直管理的机关，", "参照", "本办法的规定", "实施监督", .analogous⟩
theorem rule_4c1bc09cc0a7_72 (e : Evidence) :
    review check_4c1bc09cc0a7_72 e = success check_4c1bc09cc0a7_72.mode ↔
    e.scope check_4c1bc09cc0a7_72.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4c1bc09cc0a7_72.authority = .yes ∧ e.version check_4c1bc09cc0a7_72.authority = .yes ∧
    route check_4c1bc09cc0a7_72 e = .yes ∧ e.performed check_4c1bc09cc0a7_72.act = .yes ∧
    e.conformity check_4c1bc09cc0a7_72.authority check_4c1bc09cc0a7_72.act = .yes :=
  success_iff check_4c1bc09cc0a7_72 e
example : tests check_4c1bc09cc0a7_72 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第七十三条（节选）　规范性文件的备案审查按照《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》的规定执行。
按明文援引核对办理
-/
def check_4c1bc09cc0a7_73 : Rule :=
  ⟨"规范性文件的备案审查", "按照", "《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》的规定", "执行", .direct⟩
theorem rule_4c1bc09cc0a7_73 (e : Evidence) :
    review check_4c1bc09cc0a7_73 e = success check_4c1bc09cc0a7_73.mode ↔
    e.scope check_4c1bc09cc0a7_73.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4c1bc09cc0a7_73.authority = .yes ∧ e.version check_4c1bc09cc0a7_73.authority = .yes ∧
    route check_4c1bc09cc0a7_73 e = .yes ∧ e.performed check_4c1bc09cc0a7_73.act = .yes ∧
    e.conformity check_4c1bc09cc0a7_73.authority check_4c1bc09cc0a7_73.act = .yes :=
  success_iff check_4c1bc09cc0a7_73 e
example : tests check_4c1bc09cc0a7_73 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第十三条（节选）　气象台站应当依照有关规定及时送检气象计量器具。
按明文援引核对办理
-/
def check_7e0b5c96dda3_13 : Rule :=
  ⟨"气象台站应当", "依照", "有关规定", "及时送检气象计量器具", .direct⟩
theorem rule_7e0b5c96dda3_13 (e : Evidence) :
    review check_7e0b5c96dda3_13 e = success check_7e0b5c96dda3_13.mode ↔
    e.scope check_7e0b5c96dda3_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7e0b5c96dda3_13.authority = .yes ∧ e.version check_7e0b5c96dda3_13.authority = .yes ∧
    route check_7e0b5c96dda3_13 e = .yes ∧ e.performed check_7e0b5c96dda3_13.act = .yes ∧
    e.conformity check_7e0b5c96dda3_13.authority check_7e0b5c96dda3_13.act = .yes :=
  success_iff check_7e0b5c96dda3_13 e
example : tests check_7e0b5c96dda3_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第十四条（节选）　营利性民办学校的举办者可以取得办学收益，学校的办学结余依照公司法等有关法律、行政法规的规定处理。
按明文援引核对办理
-/
def check_22f965fc617c_14 : Rule :=
  ⟨"营利性民办学校的举办者可以取得办学收益，学校的办学结余", "依照", "公司法等有关法律、行政法规的规定", "处理", .direct⟩
theorem rule_22f965fc617c_14 (e : Evidence) :
    review check_22f965fc617c_14 e = success check_22f965fc617c_14.mode ↔
    e.scope check_22f965fc617c_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_22f965fc617c_14.authority = .yes ∧ e.version check_22f965fc617c_14.authority = .yes ∧
    route check_22f965fc617c_14 e = .yes ∧ e.performed check_22f965fc617c_14.act = .yes ∧
    e.conformity check_22f965fc617c_14.authority check_22f965fc617c_14.act = .yes :=
  success_iff check_22f965fc617c_14 e
example : tests check_22f965fc617c_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第十五条（节选）　政府采购的采购人、相关代理机构以及依法应当进行招标项目的招标人，应当按照有关规定及时公开发布政府采购项目、招标项目等信息，提高政府采购、招标工作的透明度。
按明文援引核对办理
-/
def check_ed5cd00fb3b2_15 : Rule :=
  ⟨"政府采购的采购人、相关代理机构以及依法应当进行招标项目的招标人，应当", "按照", "有关规定", "及时公开发布政府采购项目、招标项目等信息，提高政府采购、招标工作的透明度", .direct⟩
theorem rule_ed5cd00fb3b2_15 (e : Evidence) :
    review check_ed5cd00fb3b2_15 e = success check_ed5cd00fb3b2_15.mode ↔
    e.scope check_ed5cd00fb3b2_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ed5cd00fb3b2_15.authority = .yes ∧ e.version check_ed5cd00fb3b2_15.authority = .yes ∧
    route check_ed5cd00fb3b2_15 e = .yes ∧ e.performed check_ed5cd00fb3b2_15.act = .yes ∧
    e.conformity check_ed5cd00fb3b2_15.authority check_ed5cd00fb3b2_15.act = .yes :=
  success_iff check_ed5cd00fb3b2_15 e
example : tests check_ed5cd00fb3b2_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第十三条（节选）　未列入基础测绘年度计划，但国民经济和社会发展急需的基础测绘项目，由县级以上人民政府发展改革部门会同测绘地理信息主管部门报本级人民政府批准调整基础测绘年度计划，并按照前款规定备案。
按明文援引核对办理
-/
def check_e6885318f8d5_13 : Rule :=
  ⟨"未列入基础测绘年度计划，但国民经济和社会发展急需的基础测绘项目，由县级以上人民政府发展改革部门会同测绘地理信息主管部门报本级人民政府批准调整基础测绘年度计划，并", "按照", "前款规定", "备案", .direct⟩
theorem rule_e6885318f8d5_13 (e : Evidence) :
    review check_e6885318f8d5_13 e = success check_e6885318f8d5_13.mode ↔
    e.scope check_e6885318f8d5_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e6885318f8d5_13.authority = .yes ∧ e.version check_e6885318f8d5_13.authority = .yes ∧
    route check_e6885318f8d5_13 e = .yes ∧ e.performed check_e6885318f8d5_13.act = .yes ∧
    e.conformity check_e6885318f8d5_13.authority check_e6885318f8d5_13.act = .yes :=
  success_iff check_e6885318f8d5_13 e
example : tests check_e6885318f8d5_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第六十四条（节选）　市、县人民政府应当通过听证会等形式向公民广泛征求意见，按照本条例第六十三条的规定，制定收费标准和具体街路的收费停车泊位和免费停车泊位的施划方案，报同级人大常委会决定。
按明文援引核对办理
-/
def check_d3f68cd1e21b_64 : Rule :=
  ⟨"市、县人民政府应当通过听证会等形式向公民广泛征求意见，", "按照", "本条例第六十三条的规定", "制定收费标准和具体街路的收费停车泊位和免费停车泊位的施划方案，报同级人大常委会决定", .direct⟩
theorem rule_d3f68cd1e21b_64 (e : Evidence) :
    review check_d3f68cd1e21b_64 e = success check_d3f68cd1e21b_64.mode ↔
    e.scope check_d3f68cd1e21b_64.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d3f68cd1e21b_64.authority = .yes ∧ e.version check_d3f68cd1e21b_64.authority = .yes ∧
    route check_d3f68cd1e21b_64 e = .yes ∧ e.performed check_d3f68cd1e21b_64.act = .yes ∧
    e.conformity check_d3f68cd1e21b_64.authority check_d3f68cd1e21b_64.act = .yes :=
  success_iff check_d3f68cd1e21b_64 e
example : tests check_d3f68cd1e21b_64 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百三十六条（节选）　城市快速路参照前款规定执行。
按参照援引核对办理
-/
def check_d3f68cd1e21b_136 : Rule :=
  ⟨"城市快速路", "参照", "前款规定", "执行", .analogous⟩
theorem rule_d3f68cd1e21b_136 (e : Evidence) :
    review check_d3f68cd1e21b_136 e = success check_d3f68cd1e21b_136.mode ↔
    e.scope check_d3f68cd1e21b_136.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d3f68cd1e21b_136.authority = .yes ∧ e.version check_d3f68cd1e21b_136.authority = .yes ∧
    route check_d3f68cd1e21b_136 e = .yes ∧ e.performed check_d3f68cd1e21b_136.act = .yes ∧
    e.conformity check_d3f68cd1e21b_136.authority check_d3f68cd1e21b_136.act = .yes :=
  success_iff check_d3f68cd1e21b_136 e
example : tests check_d3f68cd1e21b_136 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第十八条（节选）　实行公交化营运的农村客运班线，站点、车辆、行驶线路、票价、财政补贴等参照城市公交客运的有关规定执行。
按参照援引核对办理
-/
def check_12453068b92d_18 : Rule :=
  ⟨"实行公交化营运的农村客运班线，站点、车辆、行驶线路、票价、财政补贴等", "参照", "城市公交客运的有关规定", "执行", .analogous⟩
theorem rule_12453068b92d_18 (e : Evidence) :
    review check_12453068b92d_18 e = success check_12453068b92d_18.mode ↔
    e.scope check_12453068b92d_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_12453068b92d_18.authority = .yes ∧ e.version check_12453068b92d_18.authority = .yes ∧
    route check_12453068b92d_18 e = .yes ∧ e.performed check_12453068b92d_18.act = .yes ∧
    e.conformity check_12453068b92d_18.authority check_12453068b92d_18.act = .yes :=
  success_iff check_12453068b92d_18 e
example : tests check_12453068b92d_18 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第十八条（节选）　因科学研究确需网捕、电子诱捕的按照国家规定执行。
按明文援引核对办理
-/
def check_1ee7c0d77968_18 : Rule :=
  ⟨"因科学研究确需网捕、电子诱捕的", "按照", "国家规定", "执行", .direct⟩
theorem rule_1ee7c0d77968_18 (e : Evidence) :
    review check_1ee7c0d77968_18 e = success check_1ee7c0d77968_18.mode ↔
    e.scope check_1ee7c0d77968_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1ee7c0d77968_18.authority = .yes ∧ e.version check_1ee7c0d77968_18.authority = .yes ∧
    route check_1ee7c0d77968_18 e = .yes ∧ e.performed check_1ee7c0d77968_18.act = .yes ∧
    e.conformity check_1ee7c0d77968_18.authority check_1ee7c0d77968_18.act = .yes :=
  success_iff check_1ee7c0d77968_18 e
example : tests check_1ee7c0d77968_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第四十九条（节选）　本省行政区域内的企业分支机构和民办非企业单位进行平等协商和签订、履行集体合同依照本条例的规定执行。
按明文援引核对办理
-/
def check_13379cd1c1cf_49 : Rule :=
  ⟨"本省行政区域内的企业分支机构和民办非企业单位进行平等协商和签订、履行集体合同", "依照", "本条例的规定", "执行", .direct⟩
theorem rule_13379cd1c1cf_49 (e : Evidence) :
    review check_13379cd1c1cf_49 e = success check_13379cd1c1cf_49.mode ↔
    e.scope check_13379cd1c1cf_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_13379cd1c1cf_49.authority = .yes ∧ e.version check_13379cd1c1cf_49.authority = .yes ∧
    route check_13379cd1c1cf_49 e = .yes ∧ e.performed check_13379cd1c1cf_49.act = .yes ∧
    e.conformity check_13379cd1c1cf_49.authority check_13379cd1c1cf_49.act = .yes :=
  success_iff check_13379cd1c1cf_49 e
example : tests check_13379cd1c1cf_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第五十二条（节选）　一级公路的收费、养护和路政管理依照本条例的规定执行。
按明文援引核对办理
-/
def check_41a05fc83c29_52 : Rule :=
  ⟨"一级公路的收费、养护和路政管理", "依照", "本条例的规定", "执行", .direct⟩
theorem rule_41a05fc83c29_52 (e : Evidence) :
    review check_41a05fc83c29_52 e = success check_41a05fc83c29_52.mode ↔
    e.scope check_41a05fc83c29_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_41a05fc83c29_52.authority = .yes ∧ e.version check_41a05fc83c29_52.authority = .yes ∧
    route check_41a05fc83c29_52 e = .yes ∧ e.performed check_41a05fc83c29_52.act = .yes ∧
    e.conformity check_41a05fc83c29_52.authority check_41a05fc83c29_52.act = .yes :=
  success_iff check_41a05fc83c29_52 e
example : tests check_41a05fc83c29_52 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
