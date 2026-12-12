import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第三条（节选）　炳灵寺石窟保护管理应当遵循保护为主、抢救第一、合理利用、加强管理的方针，维护炳灵寺石窟及其历史风貌和自然环境的真实性、完整性。
并列行动分别核对
-/
def check_7e3216d586dd_3 : Rule :=
  ⟨"炳灵寺石窟保护管理应当", "遵循保护为主、抢救第一、合理利用、加强管理的方针", "", "维护炳灵寺石窟及其历史风貌和自然环境的真实性、完整性", .must⟩
theorem rule_7e3216d586dd_3 (e : Evidence) :
    review check_7e3216d586dd_3 e = .met ↔ complete check_7e3216d586dd_3 e :=
  met_iff check_7e3216d586dd_3 e
example : tests check_7e3216d586dd_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第十八条（节选）　新建、扩建居民区应当按照学校设置规划和实施义务教育的需要设置相应规模的学校，并与住宅建设首期项目同步规划、同步建设、同步验收、同步投入交付使用。
同案两步履行核对
-/
def check_94d3dd12bdde_18 : Rule :=
  ⟨"新建、扩建居民区应当", "按照学校设置规划和实施义务教育的需要设置相应规模的学校", "并", "与住宅建设首期项目同步规划、同步建设、同步验收、同步投入交付使用", .must⟩
theorem rule_94d3dd12bdde_18 (e : Evidence) :
    review check_94d3dd12bdde_18 e = .met ↔ complete check_94d3dd12bdde_18 e :=
  met_iff check_94d3dd12bdde_18 e
example : tests check_94d3dd12bdde_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十三条（节选）　制定政府指导价、政府定价，应当综合考虑社会平均成本、市场供求状况、国民经济与社会发展要求、社会承受能力，并有利于促进资源节约、环境保护和市场公平竞争。
同案两步履行核对
-/
def check_1773282985a8_13 : Rule :=
  ⟨"制定政府指导价、政府定价，应当", "综合考虑社会平均成本、市场供求状况、国民经济与社会发展要求、社会承受能力", "并", "有利于促进资源节约、环境保护和市场公平竞争", .must⟩
theorem rule_1773282985a8_13 (e : Evidence) :
    review check_1773282985a8_13 e = .met ↔ complete check_1773282985a8_13 e :=
  met_iff check_1773282985a8_13 e
example : tests check_1773282985a8_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第二十一条（节选）　收费收入必须严格按照规定的范围开支，不得挪作他用。
同案履行及禁止核对
-/
def check_1773282985a8_21 : Rule :=
  ⟨"收费收入必须", "严格按照规定的范围开支", "不得", "挪作他用", .mustNot⟩
theorem rule_1773282985a8_21 (e : Evidence) :
    review check_1773282985a8_21 e = .met ↔ complete check_1773282985a8_21 e :=
  met_iff check_1773282985a8_21 e
example : tests check_1773282985a8_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第十条（节选）　公共资源交易应当依法平等对待各类所有制和不同地区的经营主体，不得通过设置登记、备案、资质验证、所有制或者组织形式、产品产地来源等不合理条件进行排斥或者限定。
同案履行及禁止核对
-/
def check_b04f1925291a_10 : Rule :=
  ⟨"公共资源交易应当", "依法平等对待各类所有制和不同地区的经营主体", "不得", "通过设置登记、备案、资质验证、所有制或者组织形式、产品产地来源等不合理条件进行排斥或者限定", .mustNot⟩
theorem rule_b04f1925291a_10 (e : Evidence) :
    review check_b04f1925291a_10 e = .met ↔ complete check_b04f1925291a_10 e :=
  met_iff check_b04f1925291a_10 e
example : tests check_b04f1925291a_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第五条（节选）　公众参与地方性法规制定活动，应当遵守法律法规，不得泄露国家秘密和商业秘密及个人隐私。
同案履行及禁止核对
-/
def check_cd1a8c50214a_5 : Rule :=
  ⟨"公众参与地方性法规制定活动，应当", "遵守法律法规", "不得", "泄露国家秘密和商业秘密及个人隐私", .mustNot⟩
theorem rule_cd1a8c50214a_5 (e : Evidence) :
    review check_cd1a8c50214a_5 e = .met ↔ complete check_cd1a8c50214a_5 e :=
  met_iff check_cd1a8c50214a_5 e
example : tests check_cd1a8c50214a_5 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十七条（节选）　公共图书馆应当妥善保护读者信息，不得出售或者以其他方式非法向他人提供读者的个人信息、借阅信息以及其他可能涉及读者隐私的信息。
同案履行及禁止核对
-/
def check_096982c4a34c_37 : Rule :=
  ⟨"公共图书馆应当", "妥善保护读者信息", "不得", "出售或者以其他方式非法向他人提供读者的个人信息、借阅信息以及其他可能涉及读者隐私的信息", .mustNot⟩
theorem rule_096982c4a34c_37 (e : Evidence) :
    review check_096982c4a34c_37 e = .met ↔ complete check_096982c4a34c_37 e :=
  met_iff check_096982c4a34c_37 e
example : tests check_096982c4a34c_37 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十一条（节选）　兰州、白银高新区管委会应当加强与金融监管部门、金融机构和企业的沟通协调，建立金融业务风险防范联动机制。
并列行动分别核对
-/
def check_32685eeb93e6_31 : Rule :=
  ⟨"兰州、白银高新区管委会应当", "加强与金融监管部门、金融机构和企业的沟通协调", "", "建立金融业务风险防范联动机制", .must⟩
theorem rule_32685eeb93e6_31 (e : Evidence) :
    review check_32685eeb93e6_31 e = .met ↔ complete check_32685eeb93e6_31 e :=
  met_iff check_32685eeb93e6_31 e
example : tests check_32685eeb93e6_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第十四条（节选）　老年人的子女及其他依法负有赡养、扶养义务的赡养人、扶养人，应当履行对老年人的赡养、扶养义务，尊重、关心和照料老年人。
并列行动分别核对
-/
def check_cc23b9ca1c1b_14 : Rule :=
  ⟨"老年人的子女及其他依法负有赡养、扶养义务的赡养人、扶养人，应当", "履行对老年人的赡养、扶养义务", "", "尊重、关心和照料老年人", .must⟩
theorem rule_cc23b9ca1c1b_14 (e : Evidence) :
    review check_cc23b9ca1c1b_14 e = .met ↔ complete check_cc23b9ca1c1b_14 e :=
  met_iff check_cc23b9ca1c1b_14 e
example : tests check_cc23b9ca1c1b_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第二十七条（节选）　经营者应当配合行业主管部门的监督检查，不得拒绝和阻挠。
同案履行及禁止核对
-/
def check_15dd48d27e6a_27 : Rule :=
  ⟨"经营者应当", "配合行业主管部门的监督检查", "不得", "拒绝和阻挠", .mustNot⟩
theorem rule_15dd48d27e6a_27 (e : Evidence) :
    review check_15dd48d27e6a_27 e = .met ↔ complete check_15dd48d27e6a_27 e :=
  met_iff check_15dd48d27e6a_27 e
example : tests check_15dd48d27e6a_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十九条（节选）　省人民代表大会各代表团或者常务委员会各组审议法规草案时，提案人应当派人听取意见，并根据代表团或者分团（组）会议的要求回答询问、介绍情况。
同案两步履行核对
-/
def check_32091514bb1a_49 : Rule :=
  ⟨"省人民代表大会各代表团或者常务委员会各组审议法规草案时，提案人应当", "派人听取意见", "并", "根据代表团或者分团（组）会议的要求回答询问、介绍情况", .must⟩
theorem rule_32091514bb1a_49 (e : Evidence) :
    review check_32091514bb1a_49 e = .met ↔ complete check_32091514bb1a_49 e :=
  met_iff check_32091514bb1a_49 e
example : tests check_32091514bb1a_49 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第四十七条（节选）　本省宗教教职人员应邀到省外，或者邀请省外宗教教职人员到本省主持宗教活动，应当经省宗教团体同意，并报省宗教事务部门备案。
同案两步履行核对
-/
def check_4bc68c1b298e_47 : Rule :=
  ⟨"本省宗教教职人员应邀到省外，或者邀请省外宗教教职人员到本省主持宗教活动，应当", "经省宗教团体同意", "并", "报省宗教事务部门备案", .must⟩
theorem rule_4bc68c1b298e_47 (e : Evidence) :
    review check_4bc68c1b298e_47 e = .met ↔ complete check_4bc68c1b298e_47 e :=
  met_iff check_4bc68c1b298e_47 e
example : tests check_4bc68c1b298e_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十六条（节选）　宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当用于与其宗旨相符的活动以及公益慈善事业，不得用于分配。
同案履行及禁止核对
-/
def check_4bc68c1b298e_66 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当", "用于与其宗旨相符的活动以及公益慈善事业", "不得", "用于分配", .mustNot⟩
theorem rule_4bc68c1b298e_66 (e : Evidence) :
    review check_4bc68c1b298e_66 e = .met ↔ complete check_4bc68c1b298e_66 e :=
  met_iff check_4bc68c1b298e_66 e
example : tests check_4bc68c1b298e_66 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第四十条（节选）　自然资源主管部门在监督检查工作中发现非法占用土地、毁损或者妨害永久基本农田和其他耕地、闲置土地、开发土地造成土地荒漠化以及不履行土地复垦义务等违法行为，应当予以制止，并依法作出处罚。
同案两步履行核对
-/
def check_b31370d62281_40 : Rule :=
  ⟨"自然资源主管部门在监督检查工作中发现非法占用土地、毁损或者妨害永久基本农田和其他耕地、闲置土地、开发土地造成土地荒漠化以及不履行土地复垦义务等违法行为，应当", "予以制止", "并", "依法作出处罚", .must⟩
theorem rule_b31370d62281_40 (e : Evidence) :
    review check_b31370d62281_40 e = .met ↔ complete check_b31370d62281_40 e :=
  met_iff check_b31370d62281_40 e
example : tests check_b31370d62281_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第十六条（节选）　县级以上人民政府确定的应急避难场所，应当设置明显标识和导引图，并向社会公布。
同案两步履行核对
-/
def check_3d2631f4608e_16 : Rule :=
  ⟨"县级以上人民政府确定的应急避难场所，应当", "设置明显标识和导引图", "并", "向社会公布", .must⟩
theorem rule_3d2631f4608e_16 (e : Evidence) :
    review check_3d2631f4608e_16 e = .met ↔ complete check_3d2631f4608e_16 e :=
  met_iff check_3d2631f4608e_16 e
example : tests check_3d2631f4608e_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十八条（节选）　对沙化土地封禁保护区范围内的农牧民，县级以上人民政府应当有计划地组织迁出，并妥善安置。
同案两步履行核对
-/
def check_1355fee6d584_18 : Rule :=
  ⟨"对沙化土地封禁保护区范围内的农牧民，县级以上人民政府应当", "有计划地组织迁出", "并", "妥善安置", .must⟩
theorem rule_1355fee6d584_18 (e : Evidence) :
    review check_1355fee6d584_18 e = .met ↔ complete check_1355fee6d584_18 e :=
  met_iff check_1355fee6d584_18 e
example : tests check_1355fee6d584_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第十七条（节选）　县级以上人民政府在调整农村经济结构、推进小城镇建设中，应当引导、组织农村劳动力向非农产业和城镇转移就业，鼓励省内中小企业、民营企业就近就地吸纳农村劳动力；
并列行动分别核对
-/
def check_dfe0c77d9a1e_17 : Rule :=
  ⟨"县级以上人民政府在调整农村经济结构、推进小城镇建设中，应当", "引导、组织农村劳动力向非农产业和城镇转移就业", "", "鼓励省内中小企业、民营企业就近就地吸纳农村劳动力", .must⟩
theorem rule_dfe0c77d9a1e_17 (e : Evidence) :
    review check_dfe0c77d9a1e_17 e = .met ↔ complete check_dfe0c77d9a1e_17 e :=
  met_iff check_dfe0c77d9a1e_17 e
example : tests check_dfe0c77d9a1e_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十六条（节选）　保健食品广告中有关保健功能、产品功效成分、标志性成分及含量、适宜人群、食用量等的宣传，应当以国务院主管部门批准的说明书内容为准，不得任意改变。
同案履行及禁止核对
-/
def check_78669e779933_16 : Rule :=
  ⟨"保健食品广告中有关保健功能、产品功效成分、标志性成分及含量、适宜人群、食用量等的宣传，应当", "以国务院主管部门批准的说明书内容为准", "不得", "任意改变", .mustNot⟩
theorem rule_78669e779933_16 (e : Evidence) :
    review check_78669e779933_16 e = .met ↔ complete check_78669e779933_16 e :=
  met_iff check_78669e779933_16 e
example : tests check_78669e779933_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第三十三条（节选）　对检测过程中发现涉及结构安全和主要使用功能的检测结果不合格的情况，应当如实记录，并及时报告负责监督该工程的住房和城乡建设等主管部门或者建设工程质量安全监督机构；
同案两步履行核对
-/
def check_40eb5e28222a_33 : Rule :=
  ⟨"对检测过程中发现涉及结构安全和主要使用功能的检测结果不合格的情况，应当", "如实记录", "并", "及时报告负责监督该工程的住房和城乡建设等主管部门或者建设工程质量安全监督机构", .must⟩
theorem rule_40eb5e28222a_33 (e : Evidence) :
    review check_40eb5e28222a_33 e = .met ↔ complete check_40eb5e28222a_33 e :=
  met_iff check_40eb5e28222a_33 e
example : tests check_40eb5e28222a_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第十五条（节选）　(二)进入现场进行检查的，应当经执法机构负责人批准，并做好执法记录；
同案两步履行核对
-/
def check_92de523f6f46_15 : Rule :=
  ⟨"(二)进入现场进行检查的，应当", "经执法机构负责人批准", "并", "做好执法记录", .must⟩
theorem rule_92de523f6f46_15 (e : Evidence) :
    review check_92de523f6f46_15 e = .met ↔ complete check_92de523f6f46_15 e :=
  met_iff check_92de523f6f46_15 e
example : tests check_92de523f6f46_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第二十九条（节选）　普通高级中等学校、中等职业学校和高等院校，必须招收符合国家规定的录取要求的残疾考生入学，不得因其残疾而拒绝招收；
同案履行及禁止核对
-/
def check_f9605f80d088_29 : Rule :=
  ⟨"普通高级中等学校、中等职业学校和高等院校，必须", "招收符合国家规定的录取要求的残疾考生入学", "不得", "因其残疾而拒绝招收", .mustNot⟩
theorem rule_f9605f80d088_29 (e : Evidence) :
    review check_f9605f80d088_29 e = .met ↔ complete check_f9605f80d088_29 e :=
  met_iff check_f9605f80d088_29 e
example : tests check_f9605f80d088_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第二十五条（节选）　进行升放无人驾驶自由气球或者系留气球活动，应当经县级以上气象主管机构会同有关部门批准，不得影响航空飞行安全。
同案履行及禁止核对
-/
def check_5b1655f14cd9_25 : Rule :=
  ⟨"进行升放无人驾驶自由气球或者系留气球活动，应当", "经县级以上气象主管机构会同有关部门批准", "不得", "影响航空飞行安全", .mustNot⟩
theorem rule_5b1655f14cd9_25 (e : Evidence) :
    review check_5b1655f14cd9_25 e = .met ↔ complete check_5b1655f14cd9_25 e :=
  met_iff check_5b1655f14cd9_25 e
example : tests check_5b1655f14cd9_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第三十一条（节选）　从事气象探测的组织或者个人，应当执行全国统一的气象技术规范和行业标准，并接受同级气象主管机构的指导与监督。
同案两步履行核对
-/
def check_5b1655f14cd9_31 : Rule :=
  ⟨"从事气象探测的组织或者个人，应当", "执行全国统一的气象技术规范和行业标准", "并", "接受同级气象主管机构的指导与监督", .must⟩
theorem rule_5b1655f14cd9_31 (e : Evidence) :
    review check_5b1655f14cd9_31 e = .met ↔ complete check_5b1655f14cd9_31 e :=
  met_iff check_5b1655f14cd9_31 e
example : tests check_5b1655f14cd9_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第三十三条（节选）　任何组织和个人对当地人民政府及有关部门组织实施的应急救援措施应当予以配合，不得妨碍气象灾害救助活动。
同案履行及禁止核对
-/
def check_fbe069d32dbf_33 : Rule :=
  ⟨"任何组织和个人对当地人民政府及有关部门组织实施的应急救援措施应当", "予以配合", "不得", "妨碍气象灾害救助活动", .mustNot⟩
theorem rule_fbe069d32dbf_33 (e : Evidence) :
    review check_fbe069d32dbf_33 e = .met ↔ complete check_fbe069d32dbf_33 e :=
  met_iff check_fbe069d32dbf_33 e
example : tests check_fbe069d32dbf_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十一条（节选）　航道整治应当符合防洪安全、供水安全、生态安全要求，并将航道整治方案或者疏浚计划送有管辖权的水行政主管部门征求意见。
同案两步履行核对
-/
def check_e2029201b2bb_21 : Rule :=
  ⟨"航道整治应当", "符合防洪安全、供水安全、生态安全要求", "并", "将航道整治方案或者疏浚计划送有管辖权的水行政主管部门征求意见", .must⟩
theorem rule_e2029201b2bb_21 (e : Evidence) :
    review check_e2029201b2bb_21 e = .met ↔ complete check_e2029201b2bb_21 e :=
  met_iff check_e2029201b2bb_21 e
example : tests check_e2029201b2bb_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十七条（节选）　经营者应当向消费者真实介绍和说明提供的商品或者服务，并就消费者的询问作出真实的答复。
同案两步履行核对
-/
def check_f0d85173c229_17 : Rule :=
  ⟨"经营者应当", "向消费者真实介绍和说明提供的商品或者服务", "并", "就消费者的询问作出真实的答复", .must⟩
theorem rule_f0d85173c229_17 (e : Evidence) :
    review check_f0d85173c229_17 e = .met ↔ complete check_f0d85173c229_17 e :=
  met_iff check_f0d85173c229_17 e
example : tests check_f0d85173c229_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十四条（节选）　有关行政部门在各自的职责范围内，应当定期或者不定期对经营者提供的商品和服务进行抽查检验，并通过本部门政务信息网站等途径及时向社会公布抽查检验结果。
同案两步履行核对
-/
def check_f0d85173c229_54 : Rule :=
  ⟨"有关行政部门在各自的职责范围内，应当", "定期或者不定期对经营者提供的商品和服务进行抽查检验", "并", "通过本部门政务信息网站等途径及时向社会公布抽查检验结果", .must⟩
theorem rule_f0d85173c229_54 (e : Evidence) :
    review check_f0d85173c229_54 e = .met ↔ complete check_f0d85173c229_54 e :=
  met_iff check_f0d85173c229_54 e
example : tests check_f0d85173c229_54 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六十七条（节选）　国家综合性消防救援队和其他消防队执行火灾扑救或者应急救援任务的消防车、消防艇，在确保安全的前提下，不受行驶速度、行驶路线、行驶方向和道路交通信号限制，其他车辆、船舶及行人应当让行，不得穿插超越。
同案履行及禁止核对
-/
def check_94c68ecf1065_67 : Rule :=
  ⟨"国家综合性消防救援队和其他消防队执行火灾扑救或者应急救援任务的消防车、消防艇，在确保安全的前提下，不受行驶速度、行驶路线、行驶方向和道路交通信号限制，其他车辆、船舶及行人应当", "让行", "不得", "穿插超越", .mustNot⟩
theorem rule_94c68ecf1065_67 (e : Evidence) :
    review check_94c68ecf1065_67 e = .met ↔ complete check_94c68ecf1065_67 e :=
  met_iff check_94c68ecf1065_67 e
example : tests check_94c68ecf1065_67 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十六条（节选）　发电工程项目应当与电网配套工程同步纳入规划、合理安排核准和建设时序，同时投入使用。
同案两步履行核对
-/
def check_24a561237054_26 : Rule :=
  ⟨"发电工程项目应当", "与电网配套工程同步纳入规划、合理安排核准和建设时序", "同时", "投入使用", .must⟩
theorem rule_24a561237054_26 (e : Evidence) :
    review check_24a561237054_26 e = .met ↔ complete check_24a561237054_26 e :=
  met_iff check_24a561237054_26 e
example : tests check_24a561237054_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第六条（节选）　社会信用信息的记录、采集、归集、整理、加工、共享、披露、查询和使用等活动，应当遵循合法、正当、客观、及时、必要、安全的原则，不得侵犯国家秘密、商业秘密、个人隐私。
同案履行及禁止核对
-/
def check_8569de9331d4_6 : Rule :=
  ⟨"社会信用信息的记录、采集、归集、整理、加工、共享、披露、查询和使用等活动，应当", "遵循合法、正当、客观、及时、必要、安全的原则", "不得", "侵犯国家秘密、商业秘密、个人隐私", .mustNot⟩
theorem rule_8569de9331d4_6 (e : Evidence) :
    review check_8569de9331d4_6 e = .met ↔ complete check_8569de9331d4_6 e :=
  met_iff check_8569de9331d4_6 e
example : tests check_8569de9331d4_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第十一条（节选）　家庭成员应当关心老年人的精神需求，不得忽视、冷落老年人。
同案履行及禁止核对
-/
def check_7f384622ee36_11 : Rule :=
  ⟨"家庭成员应当", "关心老年人的精神需求", "不得", "忽视、冷落老年人", .mustNot⟩
theorem rule_7f384622ee36_11 (e : Evidence) :
    review check_7f384622ee36_11 e = .met ↔ complete check_7f384622ee36_11 e :=
  met_iff check_7f384622ee36_11 e
example : tests check_7f384622ee36_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第十二条（节选）　子女以及其他亲属应当尊重老年人婚姻自由的权利，不得干涉老年人离婚、再婚及其婚后的生活。
同案履行及禁止核对
-/
def check_7f384622ee36_12 : Rule :=
  ⟨"子女以及其他亲属应当", "尊重老年人婚姻自由的权利", "不得", "干涉老年人离婚、再婚及其婚后的生活", .mustNot⟩
theorem rule_7f384622ee36_12 (e : Evidence) :
    review check_7f384622ee36_12 e = .met ↔ complete check_7f384622ee36_12 e :=
  met_iff check_7f384622ee36_12 e
example : tests check_7f384622ee36_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第五十条（节选）　人民法院和有关部门,对侵犯老年人合法权益的申诉、控告和检举,应当依法及时受理，不得推诿、拖延。
同案履行及禁止核对
-/
def check_7f384622ee36_50 : Rule :=
  ⟨"人民法院和有关部门,对侵犯老年人合法权益的申诉、控告和检举,应当", "依法及时受理", "不得", "推诿、拖延", .mustNot⟩
theorem rule_7f384622ee36_50 (e : Evidence) :
    review check_7f384622ee36_50 e = .met ↔ complete check_7f384622ee36_50 e :=
  met_iff check_7f384622ee36_50 e
example : tests check_7f384622ee36_50 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十四条（节选）　依法取得的划拨土地应当用于建设提供邮政普遍服务的邮政基础设施，不得改变土地用途。
同案履行及禁止核对
-/
def check_8bdce6e75612_14 : Rule :=
  ⟨"依法取得的划拨土地应当", "用于建设提供邮政普遍服务的邮政基础设施", "不得", "改变土地用途", .mustNot⟩
theorem rule_8bdce6e75612_14 (e : Evidence) :
    review check_8bdce6e75612_14 e = .met ↔ complete check_8bdce6e75612_14 e :=
  met_iff check_8bdce6e75612_14 e
example : tests check_8bdce6e75612_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第五十条（节选）　使用非物质文化遗产项目应当注明项目名称及所在地、所属民族等相关信息，不得进行虚假或者误导性宣传。
同案履行及禁止核对
-/
def check_3ff8b573fae6_50 : Rule :=
  ⟨"使用非物质文化遗产项目应当", "注明项目名称及所在地、所属民族等相关信息", "不得", "进行虚假或者误导性宣传", .mustNot⟩
theorem rule_3ff8b573fae6_50 (e : Evidence) :
    review check_3ff8b573fae6_50 e = .met ↔ complete check_3ff8b573fae6_50 e :=
  met_iff check_3ff8b573fae6_50 e
example : tests check_3ff8b573fae6_50 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第二十一条（节选）　风景名胜区内的林木严禁采伐，确需进行抚育和更新性质采伐的，应当征求风景名胜区管理机构的意见，并按照国家有关法律法规的规定办理审批手续。
同案两步履行核对
-/
def check_32153ea0e1b6_21 : Rule :=
  ⟨"风景名胜区内的林木严禁采伐，确需进行抚育和更新性质采伐的，应当", "征求风景名胜区管理机构的意见", "并", "按照国家有关法律法规的规定办理审批手续", .must⟩
theorem rule_32153ea0e1b6_21 (e : Evidence) :
    review check_32153ea0e1b6_21 e = .met ↔ complete check_32153ea0e1b6_21 e :=
  met_iff check_32153ea0e1b6_21 e
example : tests check_32153ea0e1b6_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第二十一条（节选）　进入风景名胜区的游客和其他人员，应当保护生态环境、自然资源、景观设施，自觉遵守风景名胜区有关游览、交通、安全等方面的管理规定。
并列行动分别核对
-/
def check_d24f97614274_21 : Rule :=
  ⟨"进入风景名胜区的游客和其他人员，应当", "保护生态环境、自然资源、景观设施", "", "自觉遵守风景名胜区有关游览、交通、安全等方面的管理规定", .must⟩
theorem rule_d24f97614274_21 (e : Evidence) :
    review check_d24f97614274_21 e = .met ↔ complete check_d24f97614274_21 e :=
  met_iff check_d24f97614274_21 e
example : tests check_d24f97614274_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
