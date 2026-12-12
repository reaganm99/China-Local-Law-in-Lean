import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第十七条（节选）　山林权属争议的当事人对处理决定不服的，应当先申请行政复议；
分句条件义务
-/
def check_a044e6e804ab_17 : Branch := ⟨.d, "山林权属争议的当事人对处理决定不服的", "", "先申请行政复议", ""⟩
theorem rule_a044e6e804ab_17 (e) :
    evaluate check_a044e6e804ab_17 e = .opposed ↔ Violated check_a044e6e804ab_17 e :=
  conflict_iff _ _
example : tests check_a044e6e804ab_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第三十一条（节选）　生产经营者对政府价格主管部门作出的处罚决定不服的，应当先依法申请行政复议；
分句条件义务
-/
def check_c771d5297f5d_31 : Branch := ⟨.d, "生产经营者对政府价格主管部门作出的处罚决定不服的", "", "先依法申请行政复议", ""⟩
theorem rule_c771d5297f5d_31 (e) :
    evaluate check_c771d5297f5d_31 e = .opposed ↔ Violated check_c771d5297f5d_31 e :=
  conflict_iff _ _
example : tests check_c771d5297f5d_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十四条（节选）　广播电台、电视台确需暂时停止播出的，应当经省人民政府广播电视行政部门同意；
分句条件义务
-/
def check_3c7c0a43d31e_14 : Branch := ⟨.d, "广播电台、电视台确需暂时停止播出的", "", "经省人民政府广播电视行政部门同意", ""⟩
theorem rule_3c7c0a43d31e_14 (e) :
    evaluate check_3c7c0a43d31e_14 e = .opposed ↔ Violated check_3c7c0a43d31e_14 e :=
  conflict_iff _ _
example : tests check_3c7c0a43d31e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十三条（节选）　需要采集风景区内的物种、地质标本、野生药材的，应当报县级以上人民政府有关部门根据国家有关规定批准，并在指定地点限量采集；
条件下的两项义务
-/
def check_7ccb75805a56_13 : Branch := ⟨.dd, "需要采集风景区内的物种、地质标本、野生药材的", "", "报县级以上人民政府有关部门根据国家有关规定批准", "在指定地点限量采集"⟩
theorem rule_7ccb75805a56_13 (e) :
    evaluate check_7ccb75805a56_13 e = .opposed ↔ Violated check_7ccb75805a56_13 e :=
  conflict_iff _ _
example : tests check_7ccb75805a56_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十一条（节选）　建筑工程发包单位应当将建筑工程发包给具有相应资质等级和经营范围的建筑工程承包单位，不得将建筑工程肢解发包。
义务与禁止
-/
def check_8d837087e819_11 : Branch := ⟨.db, "", "建筑工程发包单位", "将建筑工程发包给具有相应资质等级和经营范围的建筑工程承包单位", "将建筑工程肢解发包"⟩
theorem rule_8d837087e819_11 (e) :
    evaluate check_8d837087e819_11 e = .opposed ↔ Violated check_8d837087e819_11 e :=
  conflict_iff _ _
example : tests check_8d837087e819_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十二条（节选）　发包单位不得对承包单位压级压价，不得要求承包单位带资承包工程或者垫款施工。
两项禁止
-/
def check_8d837087e819_12 : Branch := ⟨.bb, "", "发包单位", "对承包单位压级压价", "要求承包单位带资承包工程或者垫款施工"⟩
theorem rule_8d837087e819_12 (e) :
    evaluate check_8d837087e819_12 e = .opposed ↔ Violated check_8d837087e819_12 e :=
  conflict_iff _ _
example : tests check_8d837087e819_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十五条（节选）　建设单位必须对实行监理的建筑工程通过竞争择优确定具有相应资质条件的监理单位，并应当与其委托的工程监理单位签订书面合同。
两项明确义务
-/
def check_8d837087e819_15 : Branch := ⟨.dd, "", "建设单位", "对实行监理的建筑工程通过竞争择优确定具有相应资质条件的监理单位", "与其委托的工程监理单位签订书面合同"⟩
theorem rule_8d837087e819_15 (e) :
    evaluate check_8d837087e819_15 e = .opposed ↔ Violated check_8d837087e819_15 e :=
  conflict_iff _ _
example : tests check_8d837087e819_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第三十二条（节选）　任何单位和个人不得扩大或者缩小工程计价的取费范围，不得抬高、压低计价标准或者附加不合理条件。
两项禁止
-/
def check_8d837087e819_32 : Branch := ⟨.bb, "", "任何单位和个人", "扩大或者缩小工程计价的取费范围", "抬高、压低计价标准或者附加不合理条件"⟩
theorem rule_8d837087e819_32 (e) :
    evaluate check_8d837087e819_32 e = .opposed ↔ Violated check_8d837087e819_32 e :=
  conflict_iff _ _
example : tests check_8d837087e819_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第四十条（节选）　不属于开发区管理机构职责范围内的，应当及时转送有关主管部门处理。
分句条件义务
-/
def check_6acfc96cd556_40 : Branch := ⟨.d, "不属于开发区管理机构职责范围内的", "", "及时转送有关主管部门处理", ""⟩
theorem rule_6acfc96cd556_40 (e) :
    evaluate check_6acfc96cd556_40 e = .opposed ↔ Violated check_6acfc96cd556_40 e :=
  conflict_iff _ _
example : tests check_6acfc96cd556_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第三条（节选）　涉及成片开发用地的，应当符合国务院自然资源主管部门规定的标准；
分句条件义务
-/
def check_d6a105acbdd2_3 : Branch := ⟨.d, "涉及成片开发用地的", "", "符合国务院自然资源主管部门规定的标准", ""⟩
theorem rule_d6a105acbdd2_3 (e) :
    evaluate check_d6a105acbdd2_3 e = .opposed ↔ Violated check_d6a105acbdd2_3 e :=
  conflict_iff _ _
example : tests check_d6a105acbdd2_3 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第十六条（节选）　对个别确实难以达成征地补偿安置协议的，设区的市、县（市、区）人民政府应当在申请征收土地时如实说明，并提出防范化解矛盾的措施。
条件下的两项义务
-/
def check_d6a105acbdd2_16 : Branch := ⟨.dd, "对个别确实难以达成征地补偿安置协议的", "设区的市、县（市、区）人民政府", "在申请征收土地时如实说明", "提出防范化解矛盾的措施"⟩
theorem rule_d6a105acbdd2_16 (e) :
    evaluate check_d6a105acbdd2_16 e = .opposed ↔ Violated check_d6a105acbdd2_16 e :=
  conflict_iff _ _
example : tests check_d6a105acbdd2_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第二十八条（节选）　被征收土地上存在与经济建设和群众生活密切相关的水源、渠道、涵闸、管道和道路等设施的，不得擅自阻断或者损坏；
分句条件禁止
-/
def check_d6a105acbdd2_28 : Branch := ⟨.b, "被征收土地上存在与经济建设和群众生活密切相关的水源、渠道、涵闸、管道和道路等设施的", "", "擅自阻断或者损坏", ""⟩
theorem rule_d6a105acbdd2_28 (e) :
    evaluate check_d6a105acbdd2_28 e = .opposed ↔ Violated check_d6a105acbdd2_28 e :=
  conflict_iff _ _
example : tests check_d6a105acbdd2_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二十七条（节选）　任何组织和个人不得强行指派志愿者、志愿服务组织提供服务，不得以志愿服务名义进行非法、营利、违背公序良俗以及与志愿服务无关的活动。
两项禁止
-/
def check_d543a621503f_27 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿者、志愿服务组织提供服务", "以志愿服务名义进行非法、营利、违背公序良俗以及与志愿服务无关的活动"⟩
theorem rule_d543a621503f_27 (e) :
    evaluate check_d543a621503f_27 e = .opposed ↔ Violated check_d543a621503f_27 e :=
  conflict_iff _ _
example : tests check_d543a621503f_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第十八条（节选）　广告内容违反法律、法规规定的，不得登记。
分句条件禁止
-/
def check_c1007b3c4dc5_18 : Branch := ⟨.b, "广告内容违反法律、法规规定的", "", "登记", ""⟩
theorem rule_c1007b3c4dc5_18 (e) :
    evaluate check_c1007b3c4dc5_18 e = .opposed ↔ Violated check_c1007b3c4dc5_18 e :=
  conflict_iff _ _
example : tests check_c1007b3c4dc5_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十二条（节选）　技术合同的价款中包含非技术性款项的，应当按国家有关规定分项计算，不得将非技术性款项收入计入技术贸易总额。
条件下的义务与禁止
-/
def check_36dcc2842532_22 : Branch := ⟨.db, "技术合同的价款中包含非技术性款项的", "", "按国家有关规定分项计算", "将非技术性款项收入计入技术贸易总额"⟩
theorem rule_36dcc2842532_22 (e) :
    evaluate check_36dcc2842532_22 e = .opposed ↔ Violated check_36dcc2842532_22 e :=
  conflict_iff _ _
example : tests check_36dcc2842532_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十四条（节选）　涉及其他有关部门的，应当提前通知有关部门。
分句条件义务
-/
def check_71cb889bf1d7_24 : Branch := ⟨.d, "涉及其他有关部门的", "", "提前通知有关部门", ""⟩
theorem rule_71cb889bf1d7_24 (e) :
    evaluate check_71cb889bf1d7_24 e = .opposed ↔ Violated check_71cb889bf1d7_24 e :=
  conflict_iff _ _
example : tests check_71cb889bf1d7_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十八条（节选）　特大干旱旱情缓解后，省人民政府防汛抗旱指挥机构应当以公告形式宣布结束紧急抗旱期，并及时报告国家防汛抗旱指挥机构。
条件下的两项义务
-/
def check_71cb889bf1d7_28 : Branch := ⟨.dd, "特大干旱旱情缓解后", "省人民政府防汛抗旱指挥机构", "以公告形式宣布结束紧急抗旱期", "及时报告国家防汛抗旱指挥机构"⟩
theorem rule_71cb889bf1d7_28 (e) :
    evaluate check_71cb889bf1d7_28 e = .opposed ↔ Violated check_71cb889bf1d7_28 e :=
  conflict_iff _ _
example : tests check_71cb889bf1d7_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二十五条（节选）　县级以上人民政府财政主管部门应当按照收入级次和规定的预算科目及时将政府非税收入财政专户内应缴国库的资金解缴国库，不得拖延和滞留。
义务与禁止
-/
def check_1034aad14dff_25 : Branch := ⟨.db, "", "县级以上人民政府财政主管部门", "按照收入级次和规定的预算科目及时将政府非税收入财政专户内应缴国库的资金解缴国库", "拖延和滞留"⟩
theorem rule_1034aad14dff_25 (e) :
    evaluate check_1034aad14dff_25 e = .opposed ↔ Violated check_1034aad14dff_25 e :=
  conflict_iff _ _
example : tests check_1034aad14dff_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第十条（节选）　数据处理者委托他人代为处理数据的，应当依法订立数据安全保护协议，明确双方数据安全保护责任。
分句条件义务
-/
def check_bd71bb2d39e5_10 : Branch := ⟨.d, "数据处理者委托他人代为处理数据的", "", "依法订立数据安全保护协议，明确双方数据安全保护责任", ""⟩
theorem rule_bd71bb2d39e5_10 (e) :
    evaluate check_bd71bb2d39e5_10 e = .opposed ↔ Violated check_bd71bb2d39e5_10 e :=
  conflict_iff _ _
example : tests check_bd71bb2d39e5_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第十二条（节选）　已经建成的，应当按照国家和省有关规定与全省大数据资源平台实现对接。
分句条件义务
-/
def check_bd71bb2d39e5_12 : Branch := ⟨.d, "已经建成的", "", "按照国家和省有关规定与全省大数据资源平台实现对接", ""⟩
theorem rule_bd71bb2d39e5_12 (e) :
    evaluate check_bd71bb2d39e5_12 e = .opposed ↔ Violated check_bd71bb2d39e5_12 e :=
  conflict_iff _ _
example : tests check_bd71bb2d39e5_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第十八条（节选）　自然人、法人和非法人组织申请获取有条件开放类公共数据时，应当按照国家和省有关规定采取安全保障措施；
分句条件义务
-/
def check_bd71bb2d39e5_18 : Branch := ⟨.d, "自然人、法人和非法人组织申请获取有条件开放类公共数据时", "", "按照国家和省有关规定采取安全保障措施", ""⟩
theorem rule_bd71bb2d39e5_18 (e) :
    evaluate check_bd71bb2d39e5_18 e = .opposed ↔ Violated check_bd71bb2d39e5_18 e :=
  conflict_iff _ _
example : tests check_bd71bb2d39e5_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十九条（节选）　不可移动文物的所有人、使用人或者管理人发生改变的，应当重新签订。
分句条件义务
-/
def check_bd47c9e6c64a_19 : Branch := ⟨.d, "不可移动文物的所有人、使用人或者管理人发生改变的", "", "重新签订", ""⟩
theorem rule_bd47c9e6c64a_19 (e) :
    evaluate check_bd47c9e6c64a_19 e = .opposed ↔ Violated check_bd47c9e6c64a_19 e :=
  conflict_iff _ _
example : tests check_bd47c9e6c64a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第三十四条（节选）　所有单位和个人不得买卖、出租、出借和以其他形式转让文物销售专用标识，不得涂改、伪造、变造文物销售专用标识。
两项禁止
-/
def check_bd47c9e6c64a_34 : Branch := ⟨.bb, "", "所有单位和个人", "买卖、出租、出借和以其他形式转让文物销售专用标识", "涂改、伪造、变造文物销售专用标识"⟩
theorem rule_bd47c9e6c64a_34 (e) :
    evaluate check_bd47c9e6c64a_34 e = .opposed ↔ Violated check_bd47c9e6c64a_34 e :=
  conflict_iff _ _
example : tests check_bd47c9e6c64a_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第三十九条（节选）　陈列、展览中使用复制品、仿制品和辅助品的，应当予以明示。
分句条件义务
-/
def check_bd47c9e6c64a_39 : Branch := ⟨.d, "陈列、展览中使用复制品、仿制品和辅助品的", "", "予以明示", ""⟩
theorem rule_bd47c9e6c64a_39 (e) :
    evaluate check_bd47c9e6c64a_39 e = .opposed ↔ Violated check_bd47c9e6c64a_39 e :=
  conflict_iff _ _
example : tests check_bd47c9e6c64a_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第四十一条（节选）　旅行社安排导游为旅游者提供旅游服务的，不得要求导游垫付或者向导游收取任何费用，不得以购物或者自付费项目回扣等非法收入代替导游服务费。
条件下的两项禁止
-/
def check_d2e73a7c2a80_41 : Branch := ⟨.bb, "旅行社安排导游为旅游者提供旅游服务的", "", "要求导游垫付或者向导游收取任何费用", "以购物或者自付费项目回扣等非法收入代替导游服务费"⟩
theorem rule_d2e73a7c2a80_41 (e) :
    evaluate check_d2e73a7c2a80_41 e = .opposed ↔ Violated check_d2e73a7c2a80_41 e :=
  conflict_iff _ _
example : tests check_d2e73a7c2a80_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第四十六条（节选）　在旅游景区景点内从事旅游商品销售等服务活动的，应当经旅游景区景点管理机构同意，并接受统一管理。
条件下的两项义务
-/
def check_d2e73a7c2a80_46 : Branch := ⟨.dd, "在旅游景区景点内从事旅游商品销售等服务活动的", "", "经旅游景区景点管理机构同意", "接受统一管理"⟩
theorem rule_d2e73a7c2a80_46 (e) :
    evaluate check_d2e73a7c2a80_46 e = .opposed ↔ Violated check_d2e73a7c2a80_46 e :=
  conflict_iff _ _
example : tests check_d2e73a7c2a80_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第四十九条（节选）　旅游营业性演出和其他旅游娱乐活动经营者应当遵守国家和本省有关娱乐场所管理规定，不得从事迷信、淫秽、赌博、涉毒等违反法律法规或者违背社会公德、损害民族尊严、违反民族风俗的活动。
义务与禁止
-/
def check_d2e73a7c2a80_49 : Branch := ⟨.db, "", "旅游营业性演出和其他旅游娱乐活动经营者", "遵守国家和本省有关娱乐场所管理规定", "从事迷信、淫秽、赌博、涉毒等违反法律法规或者违背社会公德、损害民族尊严、违反民族风俗的活动"⟩
theorem rule_d2e73a7c2a80_49 (e) :
    evaluate check_d2e73a7c2a80_49 e = .opposed ↔ Violated check_d2e73a7c2a80_49 e :=
  conflict_iff _ _
example : tests check_d2e73a7c2a80_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十八条（节选）　旅游过程中，导游、领队人员不得诱导、欺骗、胁迫或者变相胁迫旅游者购物，不得擅自变更旅游线路、增减景点；
条件下的两项禁止
-/
def check_eaf6eb99cbef_18 : Branch := ⟨.bb, "旅游过程中", "导游、领队人员", "诱导、欺骗、胁迫或者变相胁迫旅游者购物", "擅自变更旅游线路、增减景点"⟩
theorem rule_eaf6eb99cbef_18 (e) :
    evaluate check_eaf6eb99cbef_18 e = .opposed ↔ Violated check_eaf6eb99cbef_18 e :=
  conflict_iff _ _
example : tests check_eaf6eb99cbef_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十三条（节选）　从事旅游民宿、家庭旅馆经营的，应当办理注册登记，并符合法律法规和国家规定对治安、消防、食品安全、卫生等方面的相关要求。
条件下的两项义务
-/
def check_eaf6eb99cbef_23 : Branch := ⟨.dd, "从事旅游民宿、家庭旅馆经营的", "", "办理注册登记", "符合法律法规和国家规定对治安、消防、食品安全、卫生等方面的相关要求"⟩
theorem rule_eaf6eb99cbef_23 (e) :
    evaluate check_eaf6eb99cbef_23 e = .opposed ↔ Violated check_eaf6eb99cbef_23 e :=
  conflict_iff _ _
example : tests check_eaf6eb99cbef_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第三十二条（节选）　发现旅游经营者严重违法行为的，应当立即停止对其提供网络交易平台服务，并报告其注册地文化和旅游主管部门。
条件下的两项义务
-/
def check_eaf6eb99cbef_32 : Branch := ⟨.dd, "发现旅游经营者严重违法行为的", "", "立即停止对其提供网络交易平台服务", "报告其注册地文化和旅游主管部门"⟩
theorem rule_eaf6eb99cbef_32 (e) :
    evaluate check_eaf6eb99cbef_32 e = .opposed ↔ Violated check_eaf6eb99cbef_32 e :=
  conflict_iff _ _
example : tests check_eaf6eb99cbef_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第四十五条（节选）　网络交易第三方平台提供者作出更有利于旅游者的承诺的，应当履行承诺。
分句条件义务
-/
def check_eaf6eb99cbef_45 : Branch := ⟨.d, "网络交易第三方平台提供者作出更有利于旅游者的承诺的", "", "履行承诺", ""⟩
theorem rule_eaf6eb99cbef_45 (e) :
    evaluate check_eaf6eb99cbef_45 e = .opposed ↔ Violated check_eaf6eb99cbef_45 e :=
  conflict_iff _ _
example : tests check_eaf6eb99cbef_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十八条（节选）　使用无线电台（站）的单位或者个人不得故意收发无线电台执照许可事项之外的无线电信号，不得传播、公布或者利用无意接收的信息。
两项禁止
-/
def check_7afb6123e475_18 : Branch := ⟨.bb, "", "使用无线电台（站）的单位或者个人", "故意收发无线电台执照许可事项之外的无线电信号", "传播、公布或者利用无意接收的信息"⟩
theorem rule_7afb6123e475_18 (e) :
    evaluate check_7afb6123e475_18 e = .opposed ↔ Violated check_7afb6123e475_18 e :=
  conflict_iff _ _
example : tests check_7afb6123e475_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第二十二条（节选）　任何单位和个人不得利用无线电台（站）进行违法犯罪活动，不得为非法设置、使用的无线电台（站）提供场所、设备、电源等便利条件。
两项禁止
-/
def check_7afb6123e475_22 : Branch := ⟨.bb, "", "任何单位和个人", "利用无线电台（站）进行违法犯罪活动", "为非法设置、使用的无线电台（站）提供场所、设备、电源等便利条件"⟩
theorem rule_7afb6123e475_22 (e) :
    evaluate check_7afb6123e475_22 e = .opposed ↔ Violated check_7afb6123e475_22 e :=
  conflict_iff _ _
example : tests check_7afb6123e475_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第十五条（节选）　对拒不改正的，应当向有关行政主管部门报告。
分句条件义务
-/
def check_5a223fca4f85_15 : Branch := ⟨.d, "对拒不改正的", "", "向有关行政主管部门报告", ""⟩
theorem rule_5a223fca4f85_15 (e) :
    evaluate check_5a223fca4f85_15 e = .opposed ↔ Violated check_5a223fca4f85_15 e :=
  conflict_iff _ _
example : tests check_5a223fca4f85_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第九条（节选）　发现涉嫌引诱、胁迫、教唆或者利用未成年人实施违法犯罪的，应当立即向公安机关报告。
分句条件义务
-/
def check_83579ad42747_9 : Branch := ⟨.d, "发现涉嫌引诱、胁迫、教唆或者利用未成年人实施违法犯罪的", "", "立即向公安机关报告", ""⟩
theorem rule_83579ad42747_9 (e) :
    evaluate check_83579ad42747_9 e = .opposed ↔ Violated check_83579ad42747_9 e :=
  conflict_iff _ _
example : tests check_83579ad42747_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第十六条（节选）　学校应当保障未成年学生受教育的权利，不得违反国家规定开除、变相开除未成年学生。
义务与禁止
-/
def check_83579ad42747_16 : Branch := ⟨.db, "", "学校", "保障未成年学生受教育的权利", "违反国家规定开除、变相开除未成年学生"⟩
theorem rule_83579ad42747_16 (e) :
    evaluate check_83579ad42747_16 e = .opposed ↔ Violated check_83579ad42747_16 e :=
  conflict_iff _ _
example : tests check_83579ad42747_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第十八条（节选）　未成年人提前离开校（园）的，应当及时通知其父母或者其他监护人。
分句条件义务
-/
def check_83579ad42747_18 : Branch := ⟨.d, "未成年人提前离开校（园）的", "", "及时通知其父母或者其他监护人", ""⟩
theorem rule_83579ad42747_18 (e) :
    evaluate check_83579ad42747_18 e = .opposed ↔ Violated check_83579ad42747_18 e :=
  conflict_iff _ _
example : tests check_83579ad42747_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十二条（节选）　发生自然灾害、事故灾难、公共卫生事件等突发事件时，应当优先救护未成年人，不得组织或者安排未成年人参与突发事件应急救援工作。
条件下的义务与禁止
-/
def check_83579ad42747_32 : Branch := ⟨.db, "发生自然灾害、事故灾难、公共卫生事件等突发事件时", "", "优先救护未成年人", "组织或者安排未成年人参与突发事件应急救援工作"⟩
theorem rule_83579ad42747_32 (e) :
    evaluate check_83579ad42747_32 e = .opposed ↔ Violated check_83579ad42747_32 e :=
  conflict_iff _ _
example : tests check_83579ad42747_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十六条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_83579ad42747_36 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_83579ad42747_36 (e) :
    evaluate check_83579ad42747_36 e = .opposed ↔ Violated check_83579ad42747_36 e :=
  conflict_iff _ _
example : tests check_83579ad42747_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第三十九条（节选）　密切接触未成年人的单位招聘工作人员时，应当向户籍所在地的公安机关、人民检察院查询应聘者是否具有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录；
分句条件义务
-/
def check_83579ad42747_39 : Branch := ⟨.d, "密切接触未成年人的单位招聘工作人员时", "", "向户籍所在地的公安机关、人民检察院查询应聘者是否具有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录", ""⟩
theorem rule_83579ad42747_39 (e) :
    evaluate check_83579ad42747_39 e = .opposed ↔ Violated check_83579ad42747_39 e :=
  conflict_iff _ _
example : tests check_83579ad42747_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十四条（节选）　发现未成年学生进入互联网上网服务营业场所时，应当及时予以制止、教育；
分句条件义务
-/
def check_83579ad42747_44 : Branch := ⟨.d, "发现未成年学生进入互联网上网服务营业场所时", "", "及时予以制止、教育", ""⟩
theorem rule_83579ad42747_44 (e) :
    evaluate check_83579ad42747_44 e = .opposed ↔ Violated check_83579ad42747_44 e :=
  conflict_iff _ _
example : tests check_83579ad42747_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十七条（节选）　已经为其提供服务的，应当立即停止服务，并加强个人信息保护。
条件下的两项义务
-/
def check_83579ad42747_47 : Branch := ⟨.dd, "已经为其提供服务的", "", "立即停止服务", "加强个人信息保护"⟩
theorem rule_83579ad42747_47 (e) :
    evaluate check_83579ad42747_47 e = .opposed ↔ Violated check_83579ad42747_47 e :=
  conflict_iff _ _
example : tests check_83579ad42747_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第七十二条（节选）　未成年人的父母或者其他监护人因外出务工等原因在一定期限内不能完全履行监护职责的，应当委托具有照护能力的完全民事行为能力人代为照护，并及时将委托照护情况书面告知未成年人所在学校、幼儿园和实际居住地的居民委员会、村民委员会。
条件下的两项义务
-/
def check_83579ad42747_72 : Branch := ⟨.dd, "未成年人的父母或者其他监护人因外出务工等原因在一定期限内不能完全履行监护职责的", "", "委托具有照护能力的完全民事行为能力人代为照护", "及时将委托照护情况书面告知未成年人所在学校、幼儿园和实际居住地的居民委员会、村民委员会"⟩
theorem rule_83579ad42747_72 (e) :
    evaluate check_83579ad42747_72 e = .opposed ↔ Violated check_83579ad42747_72 e :=
  conflict_iff _ _
example : tests check_83579ad42747_72 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第七十三条（节选）　存在未成年人监护缺失情形的，应当及时向未成年人居住地的民政主管部门通报；
分句条件义务
-/
def check_83579ad42747_73 : Branch := ⟨.d, "存在未成年人监护缺失情形的", "", "及时向未成年人居住地的民政主管部门通报", ""⟩
theorem rule_83579ad42747_73 (e) :
    evaluate check_83579ad42747_73 e = .opposed ↔ Violated check_83579ad42747_73 e :=
  conflict_iff _ _
example : tests check_83579ad42747_73 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第八十条（节选）　情节严重的，居民委员会、村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_83579ad42747_80 : Branch := ⟨.d, "情节严重的", "居民委员会、村民委员会", "及时向公安机关报告", ""⟩
theorem rule_83579ad42747_80 (e) :
    evaluate check_83579ad42747_80 e = .opposed ↔ Violated check_83579ad42747_80 e :=
  conflict_iff _ _
example : tests check_83579ad42747_80 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第十八条（节选）　机动车所有人或者驾驶人应当保证机动车排气污染控制装置的正常使用，不得拆除或者擅自改装。
义务与禁止
-/
def check_3ba297b75882_18 : Branch := ⟨.db, "", "机动车所有人或者驾驶人", "保证机动车排气污染控制装置的正常使用", "拆除或者擅自改装"⟩
theorem rule_3ba297b75882_18 (e) :
    evaluate check_3ba297b75882_18 e = .opposed ↔ Violated check_3ba297b75882_18 e :=
  conflict_iff _ _
example : tests check_3ba297b75882_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第二十八条（节选）　县级以上生态环境主管部门或者其他依法行使监督管理权的部门不得推销或者指定使用机动车排气污染治理的产品，不得指定承担机动车排气污染治理的维修单位。
两项禁止
-/
def check_3ba297b75882_28 : Branch := ⟨.bb, "", "县级以上生态环境主管部门或者其他依法行使监督管理权的部门", "推销或者指定使用机动车排气污染治理的产品", "指定承担机动车排气污染治理的维修单位"⟩
theorem rule_3ba297b75882_28 (e) :
    evaluate check_3ba297b75882_28 e = .opposed ↔ Violated check_3ba297b75882_28 e :=
  conflict_iff _ _
example : tests check_3ba297b75882_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第九条（节选）　村民选举委员会产生后，村民委员会应当及时向村民公布名单，并报乡、民族乡、镇村民委员会选举工作指导小组备案。
条件下的两项义务
-/
def check_996a48c15d98_9 : Branch := ⟨.dd, "村民选举委员会产生后", "村民委员会", "及时向村民公布名单", "报乡、民族乡、镇村民委员会选举工作指导小组备案"⟩
theorem rule_996a48c15d98_9 (e) :
    evaluate check_996a48c15d98_9 e = .opposed ↔ Violated check_996a48c15d98_9 e :=
  conflict_iff _ _
example : tests check_996a48c15d98_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第二十五条（节选）　正式投票前，村民选举委员会应当在选举大会会场将唱票人、计票人和监票人人选，交由登记参加选举的村民举手表决通过。
分句条件义务
-/
def check_996a48c15d98_25 : Branch := ⟨.d, "正式投票前", "村民选举委员会", "在选举大会会场将唱票人、计票人和监票人人选，交由登记参加选举的村民举手表决通过", ""⟩
theorem rule_996a48c15d98_25 (e) :
    evaluate check_996a48c15d98_25 e = .opposed ↔ Violated check_996a48c15d98_25 e :=
  conflict_iff _ _
example : tests check_996a48c15d98_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第四十四条（节选）　造成村集体财产损失的，直接责任人应当依法承担赔偿责任。
分句条件义务
-/
def check_996a48c15d98_44 : Branch := ⟨.d, "造成村集体财产损失的", "直接责任人", "依法承担赔偿责任", ""⟩
theorem rule_996a48c15d98_44 (e) :
    evaluate check_996a48c15d98_44 e = .opposed ↔ Violated check_996a48c15d98_44 e :=
  conflict_iff _ _
example : tests check_996a48c15d98_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十八条（节选）　确需变更的，必须经原审批发证单位按规划要求审查同意并办理变更手续；
分句条件义务
-/
def check_c1bc5351dba3_18 : Branch := ⟨.d, "确需变更的", "", "经原审批发证单位按规划要求审查同意并办理变更手续", ""⟩
theorem rule_c1bc5351dba3_18 (e) :
    evaluate check_c1bc5351dba3_18 e = .opposed ↔ Violated check_c1bc5351dba3_18 e :=
  conflict_iff _ _
example : tests check_c1bc5351dba3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十九条（节选）　不符合条件的，应当书面说明理由；
分句条件义务
-/
def check_c1bc5351dba3_19 : Branch := ⟨.d, "不符合条件的", "", "书面说明理由", ""⟩
theorem rule_c1bc5351dba3_19 (e) :
    evaluate check_c1bc5351dba3_19 e = .opposed ↔ Violated check_c1bc5351dba3_19 e :=
  conflict_iff _ _
example : tests check_c1bc5351dba3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第三十四条（节选）　对经检验检测合格的，应当出具检验检测合格证明，并随货附带。
条件下的两项义务
-/
def check_cf7acbb8e847_34 : Branch := ⟨.dd, "对经检验检测合格的", "", "出具检验检测合格证明", "随货附带"⟩
theorem rule_cf7acbb8e847_34 (e) :
    evaluate check_cf7acbb8e847_34 e = .opposed ↔ Violated check_cf7acbb8e847_34 e :=
  conflict_iff _ _
example : tests check_cf7acbb8e847_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_df63097d177b_23 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_df63097d177b_23 (e) :
    evaluate check_df63097d177b_23 e = .opposed ↔ Violated check_df63097d177b_23 e :=
  conflict_iff _ _
example : tests check_df63097d177b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第二十四条（节选）　任何单位和个人不得侵占、挪用档案馆的馆舍，不得擅自改变档案馆馆舍的功能和用途。
两项禁止
-/
def check_df63097d177b_24 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用档案馆的馆舍", "擅自改变档案馆馆舍的功能和用途"⟩
theorem rule_df63097d177b_24 (e) :
    evaluate check_df63097d177b_24 e = .opposed ↔ Violated check_df63097d177b_24 e :=
  conflict_iff _ _
example : tests check_df63097d177b_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第二十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织依法委托档案服务企业提供档案服务的，应当对受托方的服务进行全程指导和监督，确保档案安全和服务质量。
分句条件义务
-/
def check_df63097d177b_26 : Branch := ⟨.d, "档案馆和机关、团体、企业事业单位以及其他组织依法委托档案服务企业提供档案服务的", "", "对受托方的服务进行全程指导和监督，确保档案安全和服务质量", ""⟩
theorem rule_df63097d177b_26 (e) :
    evaluate check_df63097d177b_26 e = .opposed ↔ Violated check_df63097d177b_26 e :=
  conflict_iff _ _
example : tests check_df63097d177b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三十五条（节选）　没有约定的，应当征得档案所有者的同意。
分句条件义务
-/
def check_df63097d177b_35 : Branch := ⟨.d, "没有约定的", "", "征得档案所有者的同意", ""⟩
theorem rule_df63097d177b_35 (e) :
    evaluate check_df63097d177b_35 e = .opposed ↔ Violated check_df63097d177b_35 e :=
  conflict_iff _ _
example : tests check_df63097d177b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十条（节选）　发现红色档案可能损毁的，应当立即采取保护措施，并及时向同级档案主管部门和有关主管部门报告。
条件下的两项义务
-/
def check_df63097d177b_40 : Branch := ⟨.dd, "发现红色档案可能损毁的", "", "立即采取保护措施", "及时向同级档案主管部门和有关主管部门报告"⟩
theorem rule_df63097d177b_40 (e) :
    evaluate check_df63097d177b_40 e = .opposed ↔ Violated check_df63097d177b_40 e :=
  conflict_iff _ _
example : tests check_df63097d177b_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第五十三条（节选）　档案主管部门根据违法线索进行调查时，有关单位或者个人应当协助调查，不得阻挠。
条件下的义务与禁止
-/
def check_df63097d177b_53 : Branch := ⟨.db, "档案主管部门根据违法线索进行调查时", "有关单位或者个人", "协助调查", "阻挠"⟩
theorem rule_df63097d177b_53 (e) :
    evaluate check_df63097d177b_53 e = .opposed ↔ Violated check_df63097d177b_53 e :=
  conflict_iff _ _
example : tests check_df63097d177b_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第十八条（节选）　确需调整的，应当按照原编制程序修改。
分句条件义务
-/
def check_afc61c98027f_18 : Branch := ⟨.d, "确需调整的", "", "按照原编制程序修改", ""⟩
theorem rule_afc61c98027f_18 (e) :
    evaluate check_afc61c98027f_18 e = .opposed ↔ Violated check_afc61c98027f_18 e :=
  conflict_iff _ _
example : tests check_afc61c98027f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第十条（节选）　确需调整或者变更的，应当经原批准机关批准，并报上一级人民政府备案。
条件下的两项义务
-/
def check_793c1186639c_10 : Branch := ⟨.dd, "确需调整或者变更的", "", "经原批准机关批准", "报上一级人民政府备案"⟩
theorem rule_793c1186639c_10 (e) :
    evaluate check_793c1186639c_10 e = .opposed ↔ Violated check_793c1186639c_10 e :=
  conflict_iff _ _
example : tests check_793c1186639c_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三十七条（节选）　需要采伐其他公益林中的毛竹或者非天然阔叶林的，应当报设区的市或者县级人民政府林业主管部门审批。
分句条件义务
-/
def check_793c1186639c_37 : Branch := ⟨.d, "需要采伐其他公益林中的毛竹或者非天然阔叶林的", "", "报设区的市或者县级人民政府林业主管部门审批", ""⟩
theorem rule_793c1186639c_37 (e) :
    evaluate check_793c1186639c_37 e = .opposed ↔ Violated check_793c1186639c_37 e :=
  conflict_iff _ _
example : tests check_793c1186639c_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第五十四条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_793c1186639c_54 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_793c1186639c_54 (e) :
    evaluate check_793c1186639c_54 e = .opposed ↔ Violated check_793c1186639c_54 e :=
  conflict_iff _ _
example : tests check_793c1186639c_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第三十一条（节选）　森林火灾扑灭后，应当及时返还被征用的物资、设备和交通工具，并依照有关法律法规的规定给予补偿。
条件下的两项义务
-/
def check_06fceebdb4c2_31 : Branch := ⟨.dd, "森林火灾扑灭后", "", "及时返还被征用的物资、设备和交通工具", "依照有关法律法规的规定给予补偿"⟩
theorem rule_06fceebdb4c2_31 (e) :
    evaluate check_06fceebdb4c2_31 e = .opposed ↔ Violated check_06fceebdb4c2_31 e :=
  conflict_iff _ _
example : tests check_06fceebdb4c2_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第十二条（节选）　需要占用或者拆迁区域农业有害生物监测预报站点的，应当征求省农业农村部门的意见。
分句条件义务
-/
def check_57b3eac4a48f_12 : Branch := ⟨.d, "需要占用或者拆迁区域农业有害生物监测预报站点的", "", "征求省农业农村部门的意见", ""⟩
theorem rule_57b3eac4a48f_12 (e) :
    evaluate check_57b3eac4a48f_12 e = .opposed ↔ Violated check_57b3eac4a48f_12 e :=
  conflict_iff _ _
example : tests check_57b3eac4a48f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第三十一条（节选）　对符合条件的残疾人申请小额担保贷款的，政府担保机构和金融机构应当优先为其提供担保和贷款。
分句条件义务
-/
def check_2d81521eaaf1_31 : Branch := ⟨.d, "对符合条件的残疾人申请小额担保贷款的", "政府担保机构和金融机构", "优先为其提供担保和贷款", ""⟩
theorem rule_2d81521eaaf1_31 (e) :
    evaluate check_2d81521eaaf1_31 e = .opposed ↔ Violated check_2d81521eaaf1_31 e :=
  conflict_iff _ _
example : tests check_2d81521eaaf1_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十三条（节选）　农业户口的，当地人民政府应当将其纳入农村五保供养范围。
分句条件义务
-/
def check_2d81521eaaf1_43 : Branch := ⟨.d, "农业户口的", "当地人民政府", "将其纳入农村五保供养范围", ""⟩
theorem rule_2d81521eaaf1_43 (e) :
    evaluate check_2d81521eaaf1_43 e = .opposed ↔ Violated check_2d81521eaaf1_43 e :=
  conflict_iff _ _
example : tests check_2d81521eaaf1_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第二十五条（节选）　民办学校受教育者退学、转学的，学校应当根据实际情况，按照国家和省有关规定退还费用。
分句条件义务
-/
def check_f367c1328ca0_25 : Branch := ⟨.d, "民办学校受教育者退学、转学的", "学校", "根据实际情况，按照国家和省有关规定退还费用", ""⟩
theorem rule_f367c1328ca0_25 (e) :
    evaluate check_f367c1328ca0_25 e = .opposed ↔ Violated check_f367c1328ca0_25 e :=
  conflict_iff _ _
example : tests check_f367c1328ca0_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第五十四条（节选）　各级人民政府及有关部门应当履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约。
义务与禁止
-/
def check_5d38638ae8f6_54 : Branch := ⟨.db, "", "各级人民政府及有关部门", "履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约"⟩
theorem rule_5d38638ae8f6_54 (e) :
    evaluate check_5d38638ae8f6_54 e = .opposed ↔ Violated check_5d38638ae8f6_54 e :=
  conflict_iff _ _
example : tests check_5d38638ae8f6_54 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第二十七条（节选）　可能发生气象灾害时，气象灾害监测有关单位应当增加监测时次；
分句条件义务
-/
def check_161f3c56700e_27 : Branch := ⟨.d, "可能发生气象灾害时", "气象灾害监测有关单位", "增加监测时次", ""⟩
theorem rule_161f3c56700e_27 (e) :
    evaluate check_161f3c56700e_27 e = .opposed ↔ Violated check_161f3c56700e_27 e :=
  conflict_iff _ _
example : tests check_161f3c56700e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第九条（节选）　没有国家标准或者行业标准的，应当制定相应的地方标准。
分句条件义务
-/
def check_e4d6dc9cb056_9 : Branch := ⟨.d, "没有国家标准或者行业标准的", "", "制定相应的地方标准", ""⟩
theorem rule_e4d6dc9cb056_9 (e) :
    evaluate check_e4d6dc9cb056_9 e = .opposed ↔ Violated check_e4d6dc9cb056_9 e :=
  conflict_iff _ _
example : tests check_e4d6dc9cb056_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第十八条（节选）　需要变更生产品种的，应当办理变更手续；
分句条件义务
-/
def check_e4d6dc9cb056_18 : Branch := ⟨.d, "需要变更生产品种的", "", "办理变更手续", ""⟩
theorem rule_e4d6dc9cb056_18 (e) :
    evaluate check_e4d6dc9cb056_18 e = .opposed ↔ Violated check_e4d6dc9cb056_18 e :=
  conflict_iff _ _
example : tests check_e4d6dc9cb056_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第二十一条（节选）　水产种苗生产单位和个人在出售种苗前，必须对种苗进行检验，并为合格种苗出具质量合格证（以下简称合格证）。
条件下的两项义务
-/
def check_e4d6dc9cb056_21 : Branch := ⟨.dd, "水产种苗生产单位和个人在出售种苗前", "", "对种苗进行检验", "为合格种苗出具质量合格证（以下简称合格证）"⟩
theorem rule_e4d6dc9cb056_21 (e) :
    evaluate check_e4d6dc9cb056_21 e = .opposed ↔ Violated check_e4d6dc9cb056_21 e :=
  conflict_iff _ _
example : tests check_e4d6dc9cb056_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第三十三条（节选）　因违法行政给当事人造成损失的，应当依法赔偿。
分句条件义务
-/
def check_e4d6dc9cb056_33 : Branch := ⟨.d, "因违法行政给当事人造成损失的", "", "依法赔偿", ""⟩
theorem rule_e4d6dc9cb056_33 (e) :
    evaluate check_e4d6dc9cb056_33 e = .opposed ↔ Violated check_e4d6dc9cb056_33 e :=
  conflict_iff _ _
example : tests check_e4d6dc9cb056_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第十九条（节选）　在鄱阳湖湿地区域内的草洲、洲滩限制机动车辆行驶的时段和区域驾驶机动车辆的，林业等湿地管理部门、公安机关应当责令立即驶离；
分句条件义务
-/
def check_a45a8e9afb35_19 : Branch := ⟨.d, "在鄱阳湖湿地区域内的草洲、洲滩限制机动车辆行驶的时段和区域驾驶机动车辆的", "林业等湿地管理部门、公安机关", "责令立即驶离", ""⟩
theorem rule_a45a8e9afb35_19 (e) :
    evaluate check_a45a8e9afb35_19 e = .opposed ↔ Violated check_a45a8e9afb35_19 e :=
  conflict_iff _ _
example : tests check_a45a8e9afb35_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第二十八条（节选）　确需填堵和废除的，建设单位应当采取工程或者非工程等量等效替代措施。
分句条件义务
-/
def check_a0bbe7789089_28 : Branch := ⟨.d, "确需填堵和废除的", "建设单位", "采取工程或者非工程等量等效替代措施", ""⟩
theorem rule_a0bbe7789089_28 (e) :
    evaluate check_a0bbe7789089_28 e = .opposed ↔ Violated check_a0bbe7789089_28 e :=
  conflict_iff _ _
example : tests check_a0bbe7789089_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第四十四条（节选）　用水量高于年度计划用水量的，县级以上人民政府水行政主管部门应当责令其限期改正；
分句条件义务
-/
def check_a0bbe7789089_44 : Branch := ⟨.d, "用水量高于年度计划用水量的", "县级以上人民政府水行政主管部门", "责令其限期改正", ""⟩
theorem rule_a0bbe7789089_44 (e) :
    evaluate check_a0bbe7789089_44 e = .opposed ↔ Violated check_a0bbe7789089_44 e :=
  conflict_iff _ _
example : tests check_a0bbe7789089_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第五十五条（节选）　接到投诉、举报后，应当及时处理，并将处理结果及时反馈投诉、举报人。
条件下的两项义务
-/
def check_a0bbe7789089_55 : Branch := ⟨.dd, "接到投诉、举报后", "", "及时处理", "将处理结果及时反馈投诉、举报人"⟩
theorem rule_a0bbe7789089_55 (e) :
    evaluate check_a0bbe7789089_55 e = .opposed ↔ Violated check_a0bbe7789089_55 e :=
  conflict_iff _ _
example : tests check_a0bbe7789089_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二十五条（节选）　港口经营人不得装载超过最大营运总质量的集装箱，不得超出船舶和车辆载货定额装载货物。
两项禁止
-/
def check_44737141bb83_25 : Branch := ⟨.bb, "", "港口经营人", "装载超过最大营运总质量的集装箱", "超出船舶和车辆载货定额装载货物"⟩
theorem rule_44737141bb83_25 (e) :
    evaluate check_44737141bb83_25 e = .opposed ↔ Violated check_44737141bb83_25 e :=
  conflict_iff _ _
example : tests check_44737141bb83_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第三十八条（节选）　需启动应急预案的，应当立即按应急预案采取措施，并依法报告。
条件下的两项义务
-/
def check_44737141bb83_38 : Branch := ⟨.dd, "需启动应急预案的", "", "立即按应急预案采取措施", "依法报告"⟩
theorem rule_44737141bb83_38 (e) :
    evaluate check_44737141bb83_38 e = .opposed ↔ Violated check_44737141bb83_38 e :=
  conflict_iff _ _
example : tests check_44737141bb83_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第四十条（节选）　在内河通航水域从事施工作业、体育竞赛、水上漂流、游乐活动以及其他可能影响通航安全的作业、活动的，建设单位、主办单位或者施工单位应当按规定设置交通安全警示标志，不得超越边界标志影响通航安全。
条件下的义务与禁止
-/
def check_44737141bb83_40 : Branch := ⟨.db, "在内河通航水域从事施工作业、体育竞赛、水上漂流、游乐活动以及其他可能影响通航安全的作业、活动的", "建设单位、主办单位或者施工单位", "按规定设置交通安全警示标志", "超越边界标志影响通航安全"⟩
theorem rule_44737141bb83_40 (e) :
    evaluate check_44737141bb83_40 e = .opposed ↔ Violated check_44737141bb83_40 e :=
  conflict_iff _ _
example : tests check_44737141bb83_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第九条（节选）　需要补充标记的，应当及时补充标记。
分句条件义务
-/
def check_323badb83ed1_9 : Branch := ⟨.d, "需要补充标记的", "", "及时补充标记", ""⟩
theorem rule_323badb83ed1_9 (e) :
    evaluate check_323badb83ed1_9 e = .opposed ↔ Violated check_323badb83ed1_9 e :=
  conflict_iff _ _
example : tests check_323badb83ed1_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二十三条（节选）　造成损害的，应当负责修复或者给予赔偿。
分句条件义务
-/
def check_228549236539_23 : Branch := ⟨.d, "造成损害的", "", "负责修复或者给予赔偿", ""⟩
theorem rule_228549236539_23 (e) :
    evaluate check_228549236539_23 e = .opposed ↔ Violated check_228549236539_23 e :=
  conflict_iff _ _
example : tests check_228549236539_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十四条（节选）　采伐护堤护岸林木的，应当依法办理采伐许可手续，并完成规定的更新补种任务。
条件下的两项义务
-/
def check_228549236539_34 : Branch := ⟨.dd, "采伐护堤护岸林木的", "", "依法办理采伐许可手续", "完成规定的更新补种任务"⟩
theorem rule_228549236539_34 (e) :
    evaluate check_228549236539_34 e = .opposed ↔ Violated check_228549236539_34 e :=
  conflict_iff _ _
example : tests check_228549236539_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十七条（节选）　确需利用堤顶、戗台或者水闸兼作公路的，必须经过科学论证，并按河道管理权限经河道主管机关审查批准。
条件下的两项义务
-/
def check_228549236539_37 : Branch := ⟨.dd, "确需利用堤顶、戗台或者水闸兼作公路的", "", "经过科学论证", "按河道管理权限经河道主管机关审查批准"⟩
theorem rule_228549236539_37 (e) :
    evaluate check_228549236539_37 e = .opposed ↔ Violated check_228549236539_37 e :=
  conflict_iff _ _
example : tests check_228549236539_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第八条（节选）　国家工作人员不得违反国家规定参与河道采砂经营活动，不得纵容、包庇河道采砂违法行为。
两项禁止
-/
def check_7414f8ad09ff_8 : Branch := ⟨.bb, "", "国家工作人员", "违反国家规定参与河道采砂经营活动", "纵容、包庇河道采砂违法行为"⟩
theorem rule_7414f8ad09ff_8 (e) :
    evaluate check_7414f8ad09ff_8 e = .opposed ↔ Violated check_7414f8ad09ff_8 e :=
  conflict_iff _ _
example : tests check_7414f8ad09ff_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第九条（节选）　确需修改的，应当依照原批准程序报批。
分句条件义务
-/
def check_7414f8ad09ff_9 : Branch := ⟨.d, "确需修改的", "", "依照原批准程序报批", ""⟩
theorem rule_7414f8ad09ff_9 (e) :
    evaluate check_7414f8ad09ff_9 e = .opposed ↔ Violated check_7414f8ad09ff_9 e :=
  conflict_iff _ _
example : tests check_7414f8ad09ff_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第三十三条（节选）　任何单位和个人在河道采砂过程中发现水下文物的，应当立即停止作业、保护现场，并报告当地文物主管部门；
条件下的两项义务
-/
def check_7414f8ad09ff_33 : Branch := ⟨.dd, "任何单位和个人在河道采砂过程中发现水下文物的", "", "立即停止作业、保护现场", "报告当地文物主管部门"⟩
theorem rule_7414f8ad09ff_33 (e) :
    evaluate check_7414f8ad09ff_33 e = .opposed ↔ Violated check_7414f8ad09ff_33 e :=
  conflict_iff _ _
example : tests check_7414f8ad09ff_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第三十七条（节选）　因河道采砂发生纠纷的，当事人应当协商解决；
分句条件义务
-/
def check_7414f8ad09ff_37 : Branch := ⟨.d, "因河道采砂发生纠纷的", "当事人", "协商解决", ""⟩
theorem rule_7414f8ad09ff_37 (e) :
    evaluate check_7414f8ad09ff_37 e = .opposed ↔ Violated check_7414f8ad09ff_37 e :=
  conflict_iff _ _
example : tests check_7414f8ad09ff_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第四十七条（节选）　发现违法行为涉嫌犯罪的，应当依法移送司法机关追究刑事责任。
分句条件义务
-/
def check_7414f8ad09ff_47 : Branch := ⟨.d, "发现违法行为涉嫌犯罪的", "", "依法移送司法机关追究刑事责任", ""⟩
theorem rule_7414f8ad09ff_47 (e) :
    evaluate check_7414f8ad09ff_47 e = .opposed ↔ Violated check_7414f8ad09ff_47 e :=
  conflict_iff _ _
example : tests check_7414f8ad09ff_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第二十五条（节选）　人民法院已经提供司法救助的公民向法律援助机构申请法律援助的，法律援助机构应当提供法律援助；
分句条件义务
-/
def check_95320414b178_25 : Branch := ⟨.d, "人民法院已经提供司法救助的公民向法律援助机构申请法律援助的", "法律援助机构", "提供法律援助", ""⟩
theorem rule_95320414b178_25 (e) :
    evaluate check_95320414b178_25 e = .opposed ↔ Violated check_95320414b178_25 e :=
  conflict_iff _ _
example : tests check_95320414b178_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第二十九条（节选）　法律服务机构不得拒绝法律援助机构的指派，不得拖延安排本机构的法律援助人员提供法律援助。
两项禁止
-/
def check_95320414b178_29 : Branch := ⟨.bb, "", "法律服务机构", "拒绝法律援助机构的指派", "拖延安排本机构的法律援助人员提供法律援助"⟩
theorem rule_95320414b178_29 (e) :
    evaluate check_95320414b178_29 e = .opposed ↔ Violated check_95320414b178_29 e :=
  conflict_iff _ _
example : tests check_95320414b178_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第三十条（节选）　经审查确认后，法律援助机构应当重新安排法律援助人员为受援人提供法律援助。
分句条件义务
-/
def check_95320414b178_30 : Branch := ⟨.d, "经审查确认后", "法律援助机构", "重新安排法律援助人员为受援人提供法律援助", ""⟩
theorem rule_95320414b178_30 (e) :
    evaluate check_95320414b178_30 e = .opposed ↔ Violated check_95320414b178_30 e :=
  conflict_iff _ _
example : tests check_95320414b178_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第三十二条（节选）　法律援助人员办理法律援助案件需要查阅、复制有关档案资料的，国家机关、事业单位、社会团体及其他组织应当予以配合和协助，不得收取或者以其他名义变相收取档案资料查询费、调阅保护费、咨询服务费、复制费、证明费等利用档案资料费用。
条件下的义务与禁止
-/
def check_95320414b178_32 : Branch := ⟨.db, "法律援助人员办理法律援助案件需要查阅、复制有关档案资料的", "国家机关、事业单位、社会团体及其他组织", "予以配合和协助", "收取或者以其他名义变相收取档案资料查询费、调阅保护费、咨询服务费、复制费、证明费等利用档案资料费用"⟩
theorem rule_95320414b178_32 (e) :
    evaluate check_95320414b178_32 e = .opposed ↔ Violated check_95320414b178_32 e :=
  conflict_iff _ _
example : tests check_95320414b178_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第二十五条（节选）　属于基础测绘项目的，应当汇交成果副本；
分句条件义务
-/
def check_7233263cad29_25 : Branch := ⟨.d, "属于基础测绘项目的", "", "汇交成果副本", ""⟩
theorem rule_7233263cad29_25 (e) :
    evaluate check_7233263cad29_25 e = .opposed ↔ Violated check_7233263cad29_25 e :=
  conflict_iff _ _
example : tests check_7233263cad29_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第三十二条（节选）　任何单位和个人不得侵占、损毁、拆除、擅自移动测绘基础设施，不得从事危害测绘基础设施安全和使用效能的活动。
两项禁止
-/
def check_7233263cad29_32 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、拆除、擅自移动测绘基础设施", "从事危害测绘基础设施安全和使用效能的活动"⟩
theorem rule_7233263cad29_32 (e) :
    evaluate check_7233263cad29_32 e = .opposed ↔ Violated check_7233263cad29_32 e :=
  conflict_iff _ _
example : tests check_7233263cad29_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十条（节选）　特殊建设工程未经消防设计审查或者审查不合格的，建设单位、施工单位不得施工；
分句条件禁止
-/
def check_af7a4912421b_30 : Branch := ⟨.b, "特殊建设工程未经消防设计审查或者审查不合格的", "建设单位、施工单位", "施工", ""⟩
theorem rule_af7a4912421b_30 (e) :
    evaluate check_af7a4912421b_30 e = .opposed ↔ Violated check_af7a4912421b_30 e :=
  conflict_iff _ _
example : tests check_af7a4912421b_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十五条（节选）　没有国家标准的，应当符合行业标准。
分句条件义务
-/
def check_af7a4912421b_35 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_af7a4912421b_35 (e) :
    evaluate check_af7a4912421b_35 e = .opposed ↔ Violated check_af7a4912421b_35 e :=
  conflict_iff _ _
example : tests check_af7a4912421b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十六条（节选）　其他建设工程经依法抽查不合格的，应当停止使用。
分句条件义务
-/
def check_af7a4912421b_36 : Branch := ⟨.d, "其他建设工程经依法抽查不合格的", "", "停止使用", ""⟩
theorem rule_af7a4912421b_36 (e) :
    evaluate check_af7a4912421b_36 e = .opposed ↔ Violated check_af7a4912421b_36 e :=
  conflict_iff _ _
example : tests check_af7a4912421b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第四十七条（节选）　没有国家标准的，应当符合行业标准。
分句条件义务
-/
def check_af7a4912421b_47 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_af7a4912421b_47 (e) :
    evaluate check_af7a4912421b_47 e = .opposed ↔ Violated check_af7a4912421b_47 e :=
  conflict_iff _ _
example : tests check_af7a4912421b_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第七十一条（节选）　对属于消防救援机构管辖的，应当在受理后及时移送消防救援机构处理。
分句条件义务
-/
def check_af7a4912421b_71 : Branch := ⟨.d, "对属于消防救援机构管辖的", "", "在受理后及时移送消防救援机构处理", ""⟩
theorem rule_af7a4912421b_71 (e) :
    evaluate check_af7a4912421b_71 e = .opposed ↔ Violated check_af7a4912421b_71 e :=
  conflict_iff _ _
example : tests check_af7a4912421b_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第十条（节选）　委托涉案物品价格鉴证机构进行鉴证的，应当提交委托书；
分句条件义务
-/
def check_d005060d1f86_10 : Branch := ⟨.d, "委托涉案物品价格鉴证机构进行鉴证的", "", "提交委托书", ""⟩
theorem rule_d005060d1f86_10 (e) :
    evaluate check_d005060d1f86_10 e = .opposed ↔ Violated check_d005060d1f86_10 e :=
  conflict_iff _ _
example : tests check_d005060d1f86_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第十二条（节选）　涉案物品价格鉴证人员应当依法受理和完成委托事项，不得调换、损毁送鉴材料；
义务与禁止
-/
def check_d005060d1f86_12 : Branch := ⟨.db, "", "涉案物品价格鉴证人员", "依法受理和完成委托事项", "调换、损毁送鉴材料"⟩
theorem rule_d005060d1f86_12 (e) :
    evaluate check_d005060d1f86_12 e = .opposed ↔ Violated check_d005060d1f86_12 e :=
  conflict_iff _ _
example : tests check_d005060d1f86_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第十四条（节选）　涉案物品价格鉴证机构接受委托后，应当按照与委托单位约定的时限进行鉴证，出具鉴证结论书；
分句条件义务
-/
def check_d005060d1f86_14 : Branch := ⟨.d, "涉案物品价格鉴证机构接受委托后", "", "按照与委托单位约定的时限进行鉴证，出具鉴证结论书", ""⟩
theorem rule_d005060d1f86_14 (e) :
    evaluate check_d005060d1f86_14 e = .opposed ↔ Violated check_d005060d1f86_14 e :=
  conflict_iff _ _
example : tests check_d005060d1f86_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十九条（节选）　污染严重的，应当及时报告当地渔业主管部门。
分句条件义务
-/
def check_1aa3b7c3a431_39 : Branch := ⟨.d, "污染严重的", "", "及时报告当地渔业主管部门", ""⟩
theorem rule_1aa3b7c3a431_39 (e) :
    evaluate check_1aa3b7c3a431_39 e = .opposed ↔ Violated check_1aa3b7c3a431_39 e :=
  conflict_iff _ _
example : tests check_1aa3b7c3a431_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二十二条（节选）　实行承包经营的，必须明确规定安全责任；
分句条件义务
-/
def check_d7b5c707d80f_22 : Branch := ⟨.d, "实行承包经营的", "", "明确规定安全责任", ""⟩
theorem rule_d7b5c707d80f_22 (e) :
    evaluate check_d7b5c707d80f_22 e = .opposed ↔ Violated check_d7b5c707d80f_22 e :=
  conflict_iff _ _
example : tests check_d7b5c707d80f_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第十四条（节选）　有关部门编制各类专业规划涉及湖泊的，应当与湖泊保护规划相衔接，并征求湖泊保护主管部门的意见。
条件下的两项义务
-/
def check_9fd83f97aa05_14 : Branch := ⟨.dd, "有关部门编制各类专业规划涉及湖泊的", "", "与湖泊保护规划相衔接", "征求湖泊保护主管部门的意见"⟩
theorem rule_9fd83f97aa05_14 (e) :
    evaluate check_9fd83f97aa05_14 e = .opposed ↔ Violated check_9fd83f97aa05_14 e :=
  conflict_iff _ _
example : tests check_9fd83f97aa05_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第十八条（节选）　确需向外调水的，应当由有管辖权的湖泊保护主管部门报经本级人民政府同意。
分句条件义务
-/
def check_9fd83f97aa05_18 : Branch := ⟨.d, "确需向外调水的", "", "由有管辖权的湖泊保护主管部门报经本级人民政府同意", ""⟩
theorem rule_9fd83f97aa05_18 (e) :
    evaluate check_9fd83f97aa05_18 e = .opposed ↔ Violated check_9fd83f97aa05_18 e :=
  conflict_iff _ _
example : tests check_9fd83f97aa05_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第三十一条（节选）　其工程建设方案未经有关水行政主管部门根据防洪要求审查同意的，建设单位不得开工建设。
分句条件禁止
-/
def check_9fd83f97aa05_31 : Branch := ⟨.b, "其工程建设方案未经有关水行政主管部门根据防洪要求审查同意的", "建设单位", "开工建设", ""⟩
theorem rule_9fd83f97aa05_31 (e) :
    evaluate check_9fd83f97aa05_31 e = .opposed ↔ Violated check_9fd83f97aa05_31 e :=
  conflict_iff _ _
example : tests check_9fd83f97aa05_31 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第十三条（节选）　确需修改的，应当按照原编制和批准程序办理。
分句条件义务
-/
def check_017f367cf7cb_13 : Branch := ⟨.d, "确需修改的", "", "按照原编制和批准程序办理", ""⟩
theorem rule_017f367cf7cb_13 (e) :
    evaluate check_017f367cf7cb_13 e = .opposed ↔ Violated check_017f367cf7cb_13 e :=
  conflict_iff _ _
example : tests check_017f367cf7cb_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四十二条（节选）　确需在洄游通道上修建水工程或者电力、航运等工程的，建设单位应当进行科学论证、评估，并征求农业农村和有关湿地主管部门的意见；
条件下的两项义务
-/
def check_017f367cf7cb_42 : Branch := ⟨.dd, "确需在洄游通道上修建水工程或者电力、航运等工程的", "建设单位", "进行科学论证、评估", "征求农业农村和有关湿地主管部门的意见"⟩
theorem rule_017f367cf7cb_42 (e) :
    evaluate check_017f367cf7cb_42 e = .opposed ↔ Violated check_017f367cf7cb_42 e :=
  conflict_iff _ _
example : tests check_017f367cf7cb_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门在制定、实施经济社会发展规划、重大政策、重大工程项目时，应当根据实际需要组织开展其对健康影响的评估，并吸纳健康影响评估的意见和建议。
条件下的两项义务
-/
def check_980be898e706_28 : Branch := ⟨.dd, "县级以上人民政府及其有关部门在制定、实施经济社会发展规划、重大政策、重大工程项目时", "", "根据实际需要组织开展其对健康影响的评估", "吸纳健康影响评估的意见和建议"⟩
theorem rule_980be898e706_28 (e) :
    evaluate check_980be898e706_28 e = .opposed ↔ Violated check_980be898e706_28 e :=
  conflict_iff _ _
example : tests check_980be898e706_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第三十六条（节选）　发现吸烟的，应当即时劝阻。
分句条件义务
-/
def check_980be898e706_36 : Branch := ⟨.d, "发现吸烟的", "", "即时劝阻", ""⟩
theorem rule_980be898e706_36 (e) :
    evaluate check_980be898e706_36 e = .opposed ↔ Violated check_980be898e706_36 e :=
  conflict_iff _ _
example : tests check_980be898e706_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第十一条（节选）　物业的配套设施设备共用的，应当划定为一个物业管理区域；
分句条件义务
-/
def check_6f620ce6e5e2_11 : Branch := ⟨.d, "物业的配套设施设备共用的", "", "划定为一个物业管理区域", ""⟩
theorem rule_6f620ce6e5e2_11 (e) :
    evaluate check_6f620ce6e5e2_11 e = .opposed ↔ Violated check_6f620ce6e5e2_11 e :=
  conflict_iff _ _
example : tests check_6f620ce6e5e2_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第十七条（节选）　业主代表参加业主大会会议前，应当事先征求其所代表的业主意见，并在业主大会会议上如实反映。
条件下的两项义务
-/
def check_6f620ce6e5e2_17 : Branch := ⟨.dd, "业主代表参加业主大会会议前", "", "事先征求其所代表的业主意见", "在业主大会会议上如实反映"⟩
theorem rule_6f620ce6e5e2_17 (e) :
    evaluate check_6f620ce6e5e2_17 e = .opposed ↔ Violated check_6f620ce6e5e2_17 e :=
  conflict_iff _ _
example : tests check_6f620ce6e5e2_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第十四条（节选）　出租、出借特种设备的，特种设备出租、出借单位应当提供特种设备使用登记证明、安全技术档案，并进行必要的指导和说明。
条件下的两项义务
-/
def check_b111b306bc3f_14 : Branch := ⟨.dd, "出租、出借特种设备的", "特种设备出租、出借单位", "提供特种设备使用登记证明、安全技术档案", "进行必要的指导和说明"⟩
theorem rule_b111b306bc3f_14 (e) :
    evaluate check_b111b306bc3f_14 e = .opposed ↔ Violated check_b111b306bc3f_14 e :=
  conflict_iff _ _
example : tests check_b111b306bc3f_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第十八条（节选）　特种设备在投入使用前，使用单位应当按照国家安全技术规范要求向县级以上人民政府特种设备安全监督管理部门办理使用登记，取得使用登记证书。
分句条件义务
-/
def check_b111b306bc3f_18 : Branch := ⟨.d, "特种设备在投入使用前", "使用单位", "按照国家安全技术规范要求向县级以上人民政府特种设备安全监督管理部门办理使用登记，取得使用登记证书", ""⟩
theorem rule_b111b306bc3f_18 (e) :
    evaluate check_b111b306bc3f_18 e = .opposed ↔ Violated check_b111b306bc3f_18 e :=
  conflict_iff _ _
example : tests check_b111b306bc3f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第二十一条（节选）　移装地跨原登记部门行政区域的，使用单位应当向原登记部门办理注销手续，向特种设备移装地的县级以上人民政府特种设备安全监督管理部门办理使用登记。
分句条件义务
-/
def check_b111b306bc3f_21 : Branch := ⟨.d, "移装地跨原登记部门行政区域的", "使用单位", "向原登记部门办理注销手续，向特种设备移装地的县级以上人民政府特种设备安全监督管理部门办理使用登记", ""⟩
theorem rule_b111b306bc3f_21 (e) :
    evaluate check_b111b306bc3f_21 e = .opposed ↔ Violated check_b111b306bc3f_21 e :=
  conflict_iff _ _
example : tests check_b111b306bc3f_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第二十四条（节选）　因气体质量原因致使移动式压力容器、气瓶存在危及安全的同一性缺陷的，应当立即停止充装；
分句条件义务
-/
def check_b111b306bc3f_24 : Branch := ⟨.d, "因气体质量原因致使移动式压力容器、气瓶存在危及安全的同一性缺陷的", "", "立即停止充装", ""⟩
theorem rule_b111b306bc3f_24 (e) :
    evaluate check_b111b306bc3f_24 e = .opposed ↔ Violated check_b111b306bc3f_24 e :=
  conflict_iff _ _
example : tests check_b111b306bc3f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第三十二条（节选）　已投入使用的，应当暂停使用。
分句条件义务
-/
def check_b111b306bc3f_32 : Branch := ⟨.d, "已投入使用的", "", "暂停使用", ""⟩
theorem rule_b111b306bc3f_32 (e) :
    evaluate check_b111b306bc3f_32 e = .opposed ↔ Violated check_b111b306bc3f_32 e :=
  conflict_iff _ _
example : tests check_b111b306bc3f_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第二十七条（节选）　医疗机构应当按照国家、本省规定的项目和标准收取临床用血费用，不得增加收费项目、提高收费标准。
义务与禁止
-/
def check_4cf6228e3d8f_27 : Branch := ⟨.db, "", "医疗机构", "按照国家、本省规定的项目和标准收取临床用血费用", "增加收费项目、提高收费标准"⟩
theorem rule_4cf6228e3d8f_27 (e) :
    evaluate check_4cf6228e3d8f_27 e = .opposed ↔ Violated check_4cf6228e3d8f_27 e :=
  conflict_iff _ _
example : tests check_4cf6228e3d8f_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第十三条（节选）　产生危险废物的，必须同时报送危险废物管理计划。
分句条件义务
-/
def check_d9d8aef24565_13 : Branch := ⟨.d, "产生危险废物的", "", "同时报送危险废物管理计划", ""⟩
theorem rule_d9d8aef24565_13 (e) :
    evaluate check_d9d8aef24565_13 e = .opposed ↔ Violated check_d9d8aef24565_13 e :=
  conflict_iff _ _
example : tests check_d9d8aef24565_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第十七条（节选）　在线监测设备出现故障的，应当立即向环保部门报告，并及时修复。
条件下的两项义务
-/
def check_d9d8aef24565_17 : Branch := ⟨.dd, "在线监测设备出现故障的", "", "立即向环保部门报告", "及时修复"⟩
theorem rule_d9d8aef24565_17 (e) :
    evaluate check_d9d8aef24565_17 e = .opposed ↔ Violated check_d9d8aef24565_17 e :=
  conflict_iff _ _
example : tests check_d9d8aef24565_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第四十条（节选）　电信业务经营者应当通过技术手段和合同约定等措施规范固定电话、移动电话、呼叫中心使用者的行为，不得为未取得电信业务经营许可的单位和个人提供用于经营电话外呼业务的网络或者接入服务。
义务与禁止
-/
def check_e12f1ac97a7b_40 : Branch := ⟨.db, "", "电信业务经营者", "通过技术手段和合同约定等措施规范固定电话、移动电话、呼叫中心使用者的行为", "为未取得电信业务经营许可的单位和个人提供用于经营电话外呼业务的网络或者接入服务"⟩
theorem rule_e12f1ac97a7b_40 (e) :
    evaluate check_e12f1ac97a7b_40 e = .opposed ↔ Violated check_e12f1ac97a7b_40 e :=
  conflict_iff _ _
example : tests check_e12f1ac97a7b_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第四十四条（节选）　任何单位和个人不得窃取或者以其他非法方式获取电信用户个人信息，不得出售或者非法向他人提供电信用户个人信息。
两项禁止
-/
def check_e12f1ac97a7b_44 : Branch := ⟨.bb, "", "任何单位和个人", "窃取或者以其他非法方式获取电信用户个人信息", "出售或者非法向他人提供电信用户个人信息"⟩
theorem rule_e12f1ac97a7b_44 (e) :
    evaluate check_e12f1ac97a7b_44 e = .opposed ↔ Violated check_e12f1ac97a7b_44 e :=
  conflict_iff _ _
example : tests check_e12f1ac97a7b_44 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第八条（节选）　列入国家强制性产品认证目录的，应当经过认证并标注认证标志。
分句条件义务
-/
def check_f06651661462_8 : Branch := ⟨.d, "列入国家强制性产品认证目录的", "", "经过认证并标注认证标志", ""⟩
theorem rule_f06651661462_8 (e) :
    evaluate check_f06651661462_8 e = .opposed ↔ Violated check_f06651661462_8 e :=
  conflict_iff _ _
example : tests check_f06651661462_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二十九条（节选）　当事人自愿调解的，应当调解。
分句条件义务
-/
def check_0c592052d1b8_29 : Branch := ⟨.d, "当事人自愿调解的", "", "调解", ""⟩
theorem rule_0c592052d1b8_29 (e) :
    evaluate check_0c592052d1b8_29 e = .opposed ↔ Violated check_0c592052d1b8_29 e :=
  conflict_iff _ _
example : tests check_0c592052d1b8_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第四十二条（节选）　在开始勘查工作时，应当向勘查项目所在地的县级人民政府地质矿产主管部门报告，并向省人民政府地质矿产主管部门报告开工情况。
条件下的两项义务
-/
def check_bf45389dc0e3_42 : Branch := ⟨.dd, "在开始勘查工作时", "", "向勘查项目所在地的县级人民政府地质矿产主管部门报告", "向省人民政府地质矿产主管部门报告开工情况"⟩
theorem rule_bf45389dc0e3_42 (e) :
    evaluate check_bf45389dc0e3_42 e = .opposed ↔ Violated check_bf45389dc0e3_42 e :=
  conflict_iff _ _
example : tests check_bf45389dc0e3_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第五十一条（节选）　无矿山设计要求的，应当达到省人民政府地质矿产主管部门核定的指标。
分句条件义务
-/
def check_bf45389dc0e3_51 : Branch := ⟨.d, "无矿山设计要求的", "", "达到省人民政府地质矿产主管部门核定的指标", ""⟩
theorem rule_bf45389dc0e3_51 (e) :
    evaluate check_bf45389dc0e3_51 e = .opposed ↔ Violated check_bf45389dc0e3_51 e :=
  conflict_iff _ _
example : tests check_bf45389dc0e3_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第三条（节选）　任何组织和个人不得以社会科学普及的名义从事危害国家安全和利益、破坏民族团结、损害社会公共利益或者他人合法权益的活动，不得传播封建迷信和邪教。
两项禁止
-/
def check_3812f88f3c4d_3 : Branch := ⟨.bb, "", "任何组织和个人", "以社会科学普及的名义从事危害国家安全和利益、破坏民族团结、损害社会公共利益或者他人合法权益的活动", "传播封建迷信和邪教"⟩
theorem rule_3812f88f3c4d_3 (e) :
    evaluate check_3812f88f3c4d_3 e = .opposed ↔ Violated check_3812f88f3c4d_3 e :=
  conflict_iff _ _
example : tests check_3812f88f3c4d_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第十七条（节选）　将科技创新成果转化为已颁布实施的国际标准、国家标准、行业标准或者地方标准的，县级以上人民政府应当对在制定中起主导作用的企业、科学技术研究开发机构、高等学校、社会组织和个人给予奖励；
分句条件义务
-/
def check_c0971a342a03_17 : Branch := ⟨.d, "将科技创新成果转化为已颁布实施的国际标准、国家标准、行业标准或者地方标准的", "县级以上人民政府", "对在制定中起主导作用的企业、科学技术研究开发机构、高等学校、社会组织和个人给予奖励", ""⟩
theorem rule_c0971a342a03_17 (e) :
    evaluate check_c0971a342a03_17 e = .opposed ↔ Violated check_c0971a342a03_17 e :=
  conflict_iff _ _
example : tests check_c0971a342a03_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第五条（节选）　任何单位和个人不得作出同税收法律、行政法规相抵触的决定，不得干预、阻挠或者取代税务机关依法履行职责。
两项禁止
-/
def check_10edd4804f41_5 : Branch := ⟨.bb, "", "任何单位和个人", "作出同税收法律、行政法规相抵触的决定", "干预、阻挠或者取代税务机关依法履行职责"⟩
theorem rule_10edd4804f41_5 (e) :
    evaluate check_10edd4804f41_5 e = .opposed ↔ Violated check_10edd4804f41_5 e :=
  conflict_iff _ _
example : tests check_10edd4804f41_5 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第二十四条（节选）　办理土地、房屋等不动产权属登记时，应当依法查验与该土地、房屋等不动产权属登记相关的完税或者减免税信息；
分句条件义务
-/
def check_10edd4804f41_24 : Branch := ⟨.d, "办理土地、房屋等不动产权属登记时", "", "依法查验与该土地、房屋等不动产权属登记相关的完税或者减免税信息", ""⟩
theorem rule_10edd4804f41_24 (e) :
    evaluate check_10edd4804f41_24 e = .opposed ↔ Violated check_10edd4804f41_24 e :=
  conflict_iff _ _
example : tests check_10edd4804f41_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第二十六条（节选）　情况紧急的，应当立即组织群众开展自救与互救等先期处置工作。
分句条件义务
-/
def check_1732def05704_26 : Branch := ⟨.d, "情况紧急的", "", "立即组织群众开展自救与互救等先期处置工作", ""⟩
theorem rule_1732def05704_26 (e) :
    evaluate check_1732def05704_26 e = .opposed ↔ Violated check_1732def05704_26 e :=
  conflict_iff _ _
example : tests check_1732def05704_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第十一条（节选）　未经许可，任何单位和个人不得设立考核鉴定机构，不得从事考核鉴定活动。
条件下的两项禁止
-/
def check_1ca409835cf5_11 : Branch := ⟨.bb, "未经许可", "任何单位和个人", "设立考核鉴定机构", "从事考核鉴定活动"⟩
theorem rule_1ca409835cf5_11 (e) :
    evaluate check_1ca409835cf5_11 e = .opposed ↔ Violated check_1ca409835cf5_11 e :=
  conflict_iff _ _
example : tests check_1ca409835cf5_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十九条（节选）　原有企业改组为股份合作制的，应当吸收职工个人股，并逐步提高其比重。
条件下的两项义务
-/
def check_05dc7d1961b0_29 : Branch := ⟨.dd, "原有企业改组为股份合作制的", "", "吸收职工个人股", "逐步提高其比重"⟩
theorem rule_05dc7d1961b0_29 (e) :
    evaluate check_05dc7d1961b0_29 e = .opposed ↔ Violated check_05dc7d1961b0_29 e :=
  conflict_iff _ _
example : tests check_05dc7d1961b0_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四十三条（节选）　企业解散的，应当依法办理企业注销登记，报原审批部门备案。
分句条件义务
-/
def check_05dc7d1961b0_43 : Branch := ⟨.d, "企业解散的", "", "依法办理企业注销登记，报原审批部门备案", ""⟩
theorem rule_05dc7d1961b0_43 (e) :
    evaluate check_05dc7d1961b0_43 e = .opposed ↔ Violated check_05dc7d1961b0_43 e :=
  conflict_iff _ _
example : tests check_05dc7d1961b0_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第二十三条（节选）　施工期间，建设单位应当设专人负责工地上的血防工作；
分句条件义务
-/
def check_aa4bd11ffd86_23 : Branch := ⟨.d, "施工期间", "建设单位", "设专人负责工地上的血防工作", ""⟩
theorem rule_aa4bd11ffd86_23 (e) :
    evaluate check_aa4bd11ffd86_23 e = .opposed ↔ Violated check_aa4bd11ffd86_23 e :=
  conflict_iff _ _
example : tests check_aa4bd11ffd86_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十八条（节选）　法定计量检定机构、计量公正服务机构和经依法计量认证的检验、检测机构不得对未考核或者考核不合格的检定、校准、测试的项目出具检定、校准、测试数据，不得伪造检定、校准、测试数据。
两项禁止
-/
def check_43fb2cfbb66b_18 : Branch := ⟨.bb, "", "法定计量检定机构、计量公正服务机构和经依法计量认证的检验、检测机构", "对未考核或者考核不合格的检定、校准、测试的项目出具检定、校准、测试数据", "伪造检定、校准、测试数据"⟩
theorem rule_43fb2cfbb66b_18 (e) :
    evaluate check_43fb2cfbb66b_18 e = .opposed ↔ Violated check_43fb2cfbb66b_18 e :=
  conflict_iff _ _
example : tests check_43fb2cfbb66b_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第二十三条（节选）　县级以上人民政府财政主管部门在作出行政处罚决定之前，应当告知被监督对象作出行政处罚的事实、理由及依据，并告知被监督对象依法享有的权利。
条件下的两项义务
-/
def check_423aa4a7cf33_23 : Branch := ⟨.dd, "县级以上人民政府财政主管部门在作出行政处罚决定之前", "", "告知被监督对象作出行政处罚的事实、理由及依据", "告知被监督对象依法享有的权利"⟩
theorem rule_423aa4a7cf33_23 (e) :
    evaluate check_423aa4a7cf33_23 e = .opposed ↔ Violated check_423aa4a7cf33_23 e :=
  conflict_iff _ _
example : tests check_423aa4a7cf33_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
