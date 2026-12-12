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

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第十六条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对经营主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_6933ba02e798_16 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对经营主体因此受到的损失予以补偿"⟩
theorem rule_6933ba02e798_16 (e) :
    evaluate check_6933ba02e798_16 e = .opposed ↔ Violated check_6933ba02e798_16 e :=
  conflict_iff _ _
example : tests check_6933ba02e798_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第五十九条（节选）　对采用非强制性手段能够达到行政管理目的的，不得实施行政强制；
分句条件禁止
-/
def check_6933ba02e798_59 : Branch := ⟨.b, "对采用非强制性手段能够达到行政管理目的的", "", "实施行政强制", ""⟩
theorem rule_6933ba02e798_59 (e) :
    evaluate check_6933ba02e798_59 e = .opposed ↔ Violated check_6933ba02e798_59 e :=
  conflict_iff _ _
example : tests check_6933ba02e798_59 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第十一条（节选）　利用地下空间资源建设公共停车场的，应当符合国家、省、市有关建设标准和规范，不得影响广场、绿地、人防工程等原有设施的使用功能和安全。
条件下的义务与禁止
-/
def check_03b784ddc9c4_11 : Branch := ⟨.db, "利用地下空间资源建设公共停车场的", "", "符合国家、省、市有关建设标准和规范", "影响广场、绿地、人防工程等原有设施的使用功能和安全"⟩
theorem rule_03b784ddc9c4_11 (e) :
    evaluate check_03b784ddc9c4_11 e = .opposed ↔ Violated check_03b784ddc9c4_11 e :=
  conflict_iff _ _
example : tests check_03b784ddc9c4_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第二十三条（节选）　停车场经营管理者应当保障所获取的个人信息安全，不得侵害他人合法权益。
义务与禁止
-/
def check_03b784ddc9c4_23 : Branch := ⟨.db, "", "停车场经营管理者", "保障所获取的个人信息安全", "侵害他人合法权益"⟩
theorem rule_03b784ddc9c4_23 (e) :
    evaluate check_03b784ddc9c4_23 e = .opposed ↔ Violated check_03b784ddc9c4_23 e :=
  conflict_iff _ _
example : tests check_03b784ddc9c4_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第三十一条（节选）　违规停放的，物业服务人或者业主委员会应当及时劝阻、制止；
分句条件义务
-/
def check_03b784ddc9c4_31 : Branch := ⟨.d, "违规停放的", "物业服务人或者业主委员会", "及时劝阻、制止", ""⟩
theorem rule_03b784ddc9c4_31 (e) :
    evaluate check_03b784ddc9c4_31 e = .opposed ↔ Violated check_03b784ddc9c4_31 e :=
  conflict_iff _ _
example : tests check_03b784ddc9c4_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第六条（节选）　劝阻无效的，应当及时向有关主管部门报告。
分句条件义务
-/
def check_4fa7f10b09c5_6 : Branch := ⟨.d, "劝阻无效的", "", "及时向有关主管部门报告", ""⟩
theorem rule_4fa7f10b09c5_6 (e) :
    evaluate check_4fa7f10b09c5_6 e = .opposed ↔ Violated check_4fa7f10b09c5_6 e :=
  conflict_iff _ _
example : tests check_4fa7f10b09c5_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第八条（节选）　接到举报的部门和单位应当及时处理，不得泄露举报人相关信息。
义务与禁止
-/
def check_4fa7f10b09c5_8 : Branch := ⟨.db, "", "接到举报的部门和单位", "及时处理", "泄露举报人相关信息"⟩
theorem rule_4fa7f10b09c5_8 (e) :
    evaluate check_4fa7f10b09c5_8 e = .opposed ↔ Violated check_4fa7f10b09c5_8 e :=
  conflict_iff _ _
example : tests check_4fa7f10b09c5_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十七条（节选）　已建成的住宅小区无养老服务用房或者养老服务用房未达到规划要求和建设标准的，所在的县（市、区）人民政府应当通过新建、改建、购买、置换、租赁等方式，按照每百户不少于十五平方米的标准进行配置。
分句条件义务
-/
def check_b2f8fe3a0bd9_17 : Branch := ⟨.d, "已建成的住宅小区无养老服务用房或者养老服务用房未达到规划要求和建设标准的", "所在的县（市、区）人民政府", "通过新建、改建、购买、置换、租赁等方式，按照每百户不少于十五平方米的标准进行配置", ""⟩
theorem rule_b2f8fe3a0bd9_17 (e) :
    evaluate check_b2f8fe3a0bd9_17 e = .opposed ↔ Violated check_b2f8fe3a0bd9_17 e :=
  conflict_iff _ _
example : tests check_b2f8fe3a0bd9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第二十七条（节选）　老年人决定通过诉讼解决的，法律援助机构应当按照规定及时提供法律援助。
分句条件义务
-/
def check_b2f8fe3a0bd9_27 : Branch := ⟨.d, "老年人决定通过诉讼解决的", "法律援助机构", "按照规定及时提供法律援助", ""⟩
theorem rule_b2f8fe3a0bd9_27 (e) :
    evaluate check_b2f8fe3a0bd9_27 e = .opposed ↔ Violated check_b2f8fe3a0bd9_27 e :=
  conflict_iff _ _
example : tests check_b2f8fe3a0bd9_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十五条（节选）　医疗机构设立养老服务机构的，应当依法登记，并向民政部门备案。
条件下的两项义务
-/
def check_b2f8fe3a0bd9_45 : Branch := ⟨.dd, "医疗机构设立养老服务机构的", "", "依法登记", "向民政部门备案"⟩
theorem rule_b2f8fe3a0bd9_45 (e) :
    evaluate check_b2f8fe3a0bd9_45 e = .opposed ↔ Violated check_b2f8fe3a0bd9_45 e :=
  conflict_iff _ _
example : tests check_b2f8fe3a0bd9_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十五条（节选）　提出立法计划项目建议的，应当报送项目建议书和地方性法规建议稿。
分句条件义务
-/
def check_3cc0e546483a_15 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和地方性法规建议稿", ""⟩
theorem rule_3cc0e546483a_15 (e) :
    evaluate check_3cc0e546483a_15 e = .opposed ↔ Violated check_3cc0e546483a_15 e :=
  conflict_iff _ _
example : tests check_3cc0e546483a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十七条（节选）　承担其他城乡规划编制任务的，应当向市或者任务所在地的县（市）人民政府城乡规划主管部门备案。
分句条件义务
-/
def check_28c886dec12c_17 : Branch := ⟨.d, "承担其他城乡规划编制任务的", "", "向市或者任务所在地的县（市）人民政府城乡规划主管部门备案", ""⟩
theorem rule_28c886dec12c_17 (e) :
    evaluate check_28c886dec12c_17 e = .opposed ↔ Violated check_28c886dec12c_17 e :=
  conflict_iff _ _
example : tests check_28c886dec12c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第二十条（节选）　符合法定情形修改的，应当按照法律、法规规定的程序报批，并且向社会公布修改后的城乡规划。
条件下的两项义务
-/
def check_28c886dec12c_20 : Branch := ⟨.dd, "符合法定情形修改的", "", "按照法律、法规规定的程序报批", "向社会公布修改后的城乡规划"⟩
theorem rule_28c886dec12c_20 (e) :
    evaluate check_28c886dec12c_20 e = .opposed ↔ Violated check_28c886dec12c_20 e :=
  conflict_iff _ _
example : tests check_28c886dec12c_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第二十七条（节选）　城乡规划主管部门在核发建设用地规划许可证时，不得改变国有土地使用权出让合同中的规划条件；
分句条件禁止
-/
def check_28c886dec12c_27 : Branch := ⟨.b, "城乡规划主管部门在核发建设用地规划许可证时", "", "改变国有土地使用权出让合同中的规划条件", ""⟩
theorem rule_28c886dec12c_27 (e) :
    evaluate check_28c886dec12c_27 e = .opposed ↔ Violated check_28c886dec12c_27 e :=
  conflict_iff _ _
example : tests check_28c886dec12c_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第三十条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当取得市或者县（市）人民政府城乡规划主管部门核发的建设工程规划许可证；
分句条件义务
-/
def check_28c886dec12c_30 : Branch := ⟨.d, "在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的", "建设单位或者个人", "取得市或者县（市）人民政府城乡规划主管部门核发的建设工程规划许可证", ""⟩
theorem rule_28c886dec12c_30 (e) :
    evaluate check_28c886dec12c_30 e = .opposed ↔ Violated check_28c886dec12c_30 e :=
  conflict_iff _ _
example : tests check_28c886dec12c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第十八条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_7cea6337b33b_18 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_7cea6337b33b_18 (e) :
    evaluate check_7cea6337b33b_18 e = .opposed ↔ Violated check_7cea6337b33b_18 e :=
  conflict_iff _ _
example : tests check_7cea6337b33b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第三十八条（节选）　因施工不当损坏公共排水设施的，建设单位、施工单位应当协助公共排水设施维护运营单位进行抢修，并承担相应费用。
条件下的两项义务
-/
def check_3f62efd9da1e_38 : Branch := ⟨.dd, "因施工不当损坏公共排水设施的", "建设单位、施工单位", "协助公共排水设施维护运营单位进行抢修", "承担相应费用"⟩
theorem rule_3f62efd9da1e_38 (e) :
    evaluate check_3f62efd9da1e_38 e = .opposed ↔ Violated check_3f62efd9da1e_38 e :=
  conflict_iff _ _
example : tests check_3f62efd9da1e_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十六条（节选）　遇有警车、消防车、救护车、工程救险车等执行紧急任务时，应当主动让行；
分句条件义务
-/
def check_cee220edd7db_16 : Branch := ⟨.d, "遇有警车、消防车、救护车、工程救险车等执行紧急任务时", "", "主动让行", ""⟩
theorem rule_cee220edd7db_16 (e) :
    evaluate check_cee220edd7db_16 e = .opposed ↔ Violated check_cee220edd7db_16 e :=
  conflict_iff _ _
example : tests check_cee220edd7db_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第四十三条（节选）　劝阻、制止无效的，应当及时向有关部门报告并协助取证。
分句条件义务
-/
def check_cee220edd7db_43 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向有关部门报告并协助取证", ""⟩
theorem rule_cee220edd7db_43 (e) :
    evaluate check_cee220edd7db_43 e = .opposed ↔ Violated check_cee220edd7db_43 e :=
  conflict_iff _ _
example : tests check_cee220edd7db_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十六条（节选）　任何组织和个人不得随意侵占景区内的土地、设施，不得破坏景观、污染环境、妨碍游览。
两项禁止
-/
def check_823df23ae0bf_16 : Branch := ⟨.bb, "", "任何组织和个人", "随意侵占景区内的土地、设施", "破坏景观、污染环境、妨碍游览"⟩
theorem rule_823df23ae0bf_16 (e) :
    evaluate check_823df23ae0bf_16 e = .opposed ↔ Violated check_823df23ae0bf_16 e :=
  conflict_iff _ _
example : tests check_823df23ae0bf_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第三条（节选）　任何组织和个人不得歧视残疾人，不得侵害残疾人的公民权利和人格尊严。
两项禁止
-/
def check_2b8fd40a3316_3 : Branch := ⟨.bb, "", "任何组织和个人", "歧视残疾人", "侵害残疾人的公民权利和人格尊严"⟩
theorem rule_2b8fd40a3316_3 (e) :
    evaluate check_2b8fd40a3316_3 e = .opposed ↔ Violated check_2b8fd40a3316_3 e :=
  conflict_iff _ _
example : tests check_2b8fd40a3316_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十八条（节选）　商户营业时间不一致的，应当为营业商户保留符合规定的疏散通道、安全出口。
分句条件义务
-/
def check_95551916b0be_18 : Branch := ⟨.d, "商户营业时间不一致的", "", "为营业商户保留符合规定的疏散通道、安全出口", ""⟩
theorem rule_95551916b0be_18 (e) :
    evaluate check_95551916b0be_18 e = .opposed ↔ Violated check_95551916b0be_18 e :=
  conflict_iff _ _
example : tests check_95551916b0be_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第二十二条（节选）　使用瓶装燃气管道供气的，应当单独设置瓶装燃气间。
分句条件义务
-/
def check_95551916b0be_22 : Branch := ⟨.d, "使用瓶装燃气管道供气的", "", "单独设置瓶装燃气间", ""⟩
theorem rule_95551916b0be_22 (e) :
    evaluate check_95551916b0be_22 e = .opposed ↔ Violated check_95551916b0be_22 e :=
  conflict_iff _ _
example : tests check_95551916b0be_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第二十七条（节选）　承租人不得违反消防安全要求对厂房、仓库进行改造或者装修，不得在厂房、仓库内为电动自行车、电动汽车充电。
两项禁止
-/
def check_95551916b0be_27 : Branch := ⟨.bb, "", "承租人", "违反消防安全要求对厂房、仓库进行改造或者装修", "在厂房、仓库内为电动自行车、电动汽车充电"⟩
theorem rule_95551916b0be_27 (e) :
    evaluate check_95551916b0be_27 e = .opposed ↔ Violated check_95551916b0be_27 e :=
  conflict_iff _ _
example : tests check_95551916b0be_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第十一条（节选）　物业配套设施设备和相关场地共用的，应当划定为一个物业管理区域；
分句条件义务
-/
def check_f185a5f37f86_11 : Branch := ⟨.d, "物业配套设施设备和相关场地共用的", "", "划定为一个物业管理区域", ""⟩
theorem rule_f185a5f37f86_11 (e) :
    evaluate check_f185a5f37f86_11 e = .opposed ↔ Violated check_f185a5f37f86_11 e :=
  conflict_iff _ _
example : tests check_f185a5f37f86_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第十二条（节选）　新建物业出售前，建设单位应当将划定的物业管理区域向所在地的县（市、区）物业管理行政主管部门备案，并将经备案的物业管理区域在商品房买卖合同中明示。
条件下的两项义务
-/
def check_f185a5f37f86_12 : Branch := ⟨.dd, "新建物业出售前", "建设单位", "将划定的物业管理区域向所在地的县（市、区）物业管理行政主管部门备案", "将经备案的物业管理区域在商品房买卖合同中明示"⟩
theorem rule_f185a5f37f86_12 (e) :
    evaluate check_f185a5f37f86_12 e = .opposed ↔ Violated check_f185a5f37f86_12 e :=
  conflict_iff _ _
example : tests check_f185a5f37f86_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第二十二条（节选）　业主代表参加业主代表大会会议前，应当书面征求所代表的业主的意见；
分句条件义务
-/
def check_f185a5f37f86_22 : Branch := ⟨.d, "业主代表参加业主代表大会会议前", "", "书面征求所代表的业主的意见", ""⟩
theorem rule_f185a5f37f86_22 (e) :
    evaluate check_f185a5f37f86_22 e = .opposed ↔ Violated check_f185a5f37f86_22 e :=
  conflict_iff _ _
example : tests check_f185a5f37f86_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第五十一条（节选）　物业服务人不得违背业主或者物业使用人意愿指定装饰装修施工单位、物料供应单位、物料搬运人员，不得无故阻挠装饰装修施工人员、物料搬运人员进入物业管理区域。
两项禁止
-/
def check_f185a5f37f86_51 : Branch := ⟨.bb, "", "物业服务人", "违背业主或者物业使用人意愿指定装饰装修施工单位、物料供应单位、物料搬运人员", "无故阻挠装饰装修施工人员、物料搬运人员进入物业管理区域"⟩
theorem rule_f185a5f37f86_51 (e) :
    evaluate check_f185a5f37f86_51 e = .opposed ↔ Violated check_f185a5f37f86_51 e :=
  conflict_iff _ _
example : tests check_f185a5f37f86_51 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第三十九条（节选）　检验、检测机构及其从业人员不得从事或者参与有关电梯的生产、经营活动，不得推荐或者监制、监销电梯产品。
两项禁止
-/
def check_47ce0af61449_39 : Branch := ⟨.bb, "", "检验、检测机构及其从业人员", "从事或者参与有关电梯的生产、经营活动", "推荐或者监制、监销电梯产品"⟩
theorem rule_47ce0af61449_39 (e) :
    evaluate check_47ce0af61449_39 e = .opposed ↔ Violated check_47ce0af61449_39 e :=
  conflict_iff _ _
example : tests check_47ce0af61449_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第四十二条（节选）　接到困人故障报警后，应当立即通知维护保养单位并协助实施救援，并采取措施安抚被困人员、救助受伤人员。
条件下的两项义务
-/
def check_47ce0af61449_42 : Branch := ⟨.dd, "接到困人故障报警后", "", "立即通知维护保养单位并协助实施救援", "采取措施安抚被困人员、救助受伤人员"⟩
theorem rule_47ce0af61449_42 (e) :
    evaluate check_47ce0af61449_42 e = .opposed ↔ Violated check_47ce0af61449_42 e :=
  conflict_iff _ _
example : tests check_47ce0af61449_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第二十二条（节选）　将农田、园地、林地等用作消纳畜禽养殖废弃物的，应当配套建设储存池、输送管道、浇灌设施等设施设备，并保证其正常运行。
条件下的两项义务
-/
def check_7429da386683_22 : Branch := ⟨.dd, "将农田、园地、林地等用作消纳畜禽养殖废弃物的", "", "配套建设储存池、输送管道、浇灌设施等设施设备", "保证其正常运行"⟩
theorem rule_7429da386683_22 (e) :
    evaluate check_7429da386683_22 e = .opposed ↔ Violated check_7429da386683_22 e :=
  conflict_iff _ _
example : tests check_7429da386683_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第二十四条（节选）　未经批准的，不得开工建设。
分句条件禁止
-/
def check_5af94f86c7f5_24 : Branch := ⟨.b, "未经批准的", "", "开工建设", ""⟩
theorem rule_5af94f86c7f5_24 (e) :
    evaluate check_5af94f86c7f5_24 e = .opposed ↔ Violated check_5af94f86c7f5_24 e :=
  conflict_iff _ _
example : tests check_5af94f86c7f5_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三十六条（节选）　未经检验检测或者检验检测不合格的，不得投入使用。
分句条件禁止
-/
def check_10e8fa9cbdc0_36 : Branch := ⟨.b, "未经检验检测或者检验检测不合格的", "", "投入使用", ""⟩
theorem rule_10e8fa9cbdc0_36 (e) :
    evaluate check_10e8fa9cbdc0_36 e = .opposed ↔ Violated check_10e8fa9cbdc0_36 e :=
  conflict_iff _ _
example : tests check_10e8fa9cbdc0_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第四十七条（节选）　因施工导致供水管网损坏的，建设单位应当在规定时限内予以修复；
分句条件义务
-/
def check_10e8fa9cbdc0_47 : Branch := ⟨.d, "因施工导致供水管网损坏的", "建设单位", "在规定时限内予以修复", ""⟩
theorem rule_10e8fa9cbdc0_47 (e) :
    evaluate check_10e8fa9cbdc0_47 e = .opposed ↔ Violated check_10e8fa9cbdc0_47 e :=
  conflict_iff _ _
example : tests check_10e8fa9cbdc0_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第二十六条（节选）　在黄海湿地从事建设活动的，应当符合黄海湿地保护规划的要求，并依法进行生态环境影响评价。
条件下的两项义务
-/
def check_621d53efe274_26 : Branch := ⟨.dd, "在黄海湿地从事建设活动的", "", "符合黄海湿地保护规划的要求", "依法进行生态环境影响评价"⟩
theorem rule_621d53efe274_26 (e) :
    evaluate check_621d53efe274_26 e = .opposed ↔ Violated check_621d53efe274_26 e :=
  conflict_iff _ _
example : tests check_621d53efe274_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
