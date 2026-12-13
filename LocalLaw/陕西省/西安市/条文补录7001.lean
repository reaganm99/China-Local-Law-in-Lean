import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第四十七条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_d27836e9ba4b_47 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_d27836e9ba4b_47 (e : Evidence) :
    (review check_d27836e9ba4b_47 e = .missing ∨ review check_d27836e9ba4b_47 e = .prohibited) ↔
    conflict check_d27836e9ba4b_47 e := conflict_iff check_d27836e9ba4b_47 e
example : tests check_d27836e9ba4b_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第十七条（节选）　租赁其他经营者的柜台或者场地从事经营活动的，承租者应当在醒目位置标明其真实名称和标记。
条件与规范方向核对
-/
def check_7193f0a2cdcc_17 : Rule :=
  ⟨"租赁其他经营者的柜台或者场地从事经营活动", .condition, "承租者", .duty, "在醒目位置标明其真实名称和标记"⟩
theorem rule_7193f0a2cdcc_17 (e : Evidence) :
    (review check_7193f0a2cdcc_17 e = .missing ∨ review check_7193f0a2cdcc_17 e = .prohibited) ↔
    conflict check_7193f0a2cdcc_17 e := conflict_iff check_7193f0a2cdcc_17 e
example : tests check_7193f0a2cdcc_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三十六条（节选）　经营者提供商品或者服务损害消费者权益的，应当按照《中华人民共和国消费者权益保护法》以及有关法律、法规和本条例的规定承担法律责任。
条件与规范方向核对
-/
def check_7193f0a2cdcc_36 : Rule :=
  ⟨"经营者提供商品或者服务损害消费者权益", .condition, "", .duty, "按照《中华人民共和国消费者权益保护法》以及有关法律、法规和本条例的规定承担法律责任"⟩
theorem rule_7193f0a2cdcc_36 (e : Evidence) :
    (review check_7193f0a2cdcc_36 e = .missing ∨ review check_7193f0a2cdcc_36 e = .prohibited) ↔
    conflict check_7193f0a2cdcc_36 e := conflict_iff check_7193f0a2cdcc_36 e
example : tests check_7193f0a2cdcc_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第十三条（节选）　承租人需要继续租用的，应当在租赁期满前三个月提出，经出租人同意，重新签订租赁合同。
条件与规范方向核对
-/
def check_43c3ff0b4ddb_13 : Rule :=
  ⟨"承租人需要继续租用", .condition, "", .duty, "在租赁期满前三个月提出，经出租人同意，重新签订租赁合同"⟩
theorem rule_43c3ff0b4ddb_13 (e : Evidence) :
    (review check_43c3ff0b4ddb_13 e = .missing ∨ review check_43c3ff0b4ddb_13 e = .prohibited) ↔
    conflict check_43c3ff0b4ddb_13 e := conflict_iff check_43c3ff0b4ddb_13 e
example : tests check_43c3ff0b4ddb_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第十六条（节选）　住宅用房在租赁期限内承租人死亡的，与其共同居住或者共同承租的其他人可以继续履行原租赁合同。
条件与规范方向核对
-/
def check_43c3ff0b4ddb_16 : Rule :=
  ⟨"住宅用房在租赁期限内承租人死亡", .condition, "与其共同居住或者共同承租的其他人", .option, "继续履行原租赁合同"⟩
theorem rule_43c3ff0b4ddb_16 (e : Evidence) :
    (review check_43c3ff0b4ddb_16 e = .missing ∨ review check_43c3ff0b4ddb_16 e = .prohibited) ↔
    conflict check_43c3ff0b4ddb_16 e := conflict_iff check_43c3ff0b4ddb_16 e
example : tests check_43c3ff0b4ddb_16 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十七条（节选）　有关开发区改革、发展的重大决策事项，涉及开发区内企业和其他经济组织或者个人利益的，决策者应当举行听证。
条件与规范方向核对
-/
def check_55d766e71e23_27 : Rule :=
  ⟨"有关开发区改革、发展的重大决策事项，涉及开发区内企业和其他经济组织或者个人利益", .condition, "决策者", .duty, "举行听证"⟩
theorem rule_55d766e71e23_27 (e : Evidence) :
    (review check_55d766e71e23_27 e = .missing ∨ review check_55d766e71e23_27 e = .prohibited) ↔
    conflict check_55d766e71e23_27 e := conflict_iff check_55d766e71e23_27 e
example : tests check_55d766e71e23_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二十九条（节选）　户外广告设置期限届满，需要继续设置的，设置权人应当于期限届满前三十日重新办理许可手续。
条件与规范方向核对
-/
def check_99a294d7202d_29 : Rule :=
  ⟨"户外广告设置期限届满，需要继续设置", .condition, "设置权人", .duty, "于期限届满前三十日重新办理许可手续"⟩
theorem rule_99a294d7202d_29 (e : Evidence) :
    (review check_99a294d7202d_29 e = .missing ∨ review check_99a294d7202d_29 e = .prohibited) ↔
    conflict check_99a294d7202d_29 e := conflict_iff check_99a294d7202d_29 e
example : tests check_99a294d7202d_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三十九条（节选）　遇有大风、暴雨或者其他恶劣天气时，设置权人应当对户外广告设施及时采取加固、断电等安全防护措施。
事项发生阶段核对
-/
def check_99a294d7202d_39 : Rule :=
  ⟨"遇有大风、暴雨或者其他恶劣天气", .during, "设置权人", .duty, "对户外广告设施及时采取加固、断电等安全防护措施"⟩
theorem rule_99a294d7202d_39 (e : Evidence) :
    (review check_99a294d7202d_39 e = .missing ∨ review check_99a294d7202d_39 e = .prohibited) ↔
    conflict check_99a294d7202d_39 e := conflict_iff check_99a294d7202d_39 e
example : tests check_99a294d7202d_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第二十一条（节选）　依照本条例规定对当事人处三万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_dda4074896c1_21 : Rule :=
  ⟨"依照本条例规定对当事人处三万元以上罚款", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_dda4074896c1_21 (e : Evidence) :
    (review check_dda4074896c1_21 e = .missing ∨ review check_dda4074896c1_21 e = .prohibited) ↔
    conflict check_dda4074896c1_21 e := conflict_iff check_dda4074896c1_21 e
example : tests check_dda4074896c1_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第五十二条（节选）　违反本条例第十三条第二款规定，在本市建成区内新建、改建、扩建的民用建筑工程及其附属建筑、临时设施，使用粘土实心砖的，应当予拆除；
条件与规范方向核对
-/
def check_954c46650cc6_52 : Rule :=
  ⟨"违反本条例第十三条第二款规定，在本市建成区内新建、改建、扩建的民用建筑工程及其附属建筑、临时设施，使用粘土实心砖", .condition, "", .duty, "予拆除"⟩
theorem rule_954c46650cc6_52 (e : Evidence) :
    (review check_954c46650cc6_52 e = .missing ∨ review check_954c46650cc6_52 e = .prohibited) ↔
    conflict check_954c46650cc6_52 e := conflict_iff check_954c46650cc6_52 e
example : tests check_954c46650cc6_52 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第三十四条（节选）　依照本条例规定对当事人处3万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_d54a50f9525d_34 : Rule :=
  ⟨"依照本条例规定对当事人处3万元以上罚款", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_d54a50f9525d_34 (e : Evidence) :
    (review check_d54a50f9525d_34 e = .missing ∨ review check_d54a50f9525d_34 e = .prohibited) ↔
    conflict check_d54a50f9525d_34 e := conflict_iff check_d54a50f9525d_34 e
example : tests check_d54a50f9525d_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第三十二条（节选）　违反本条例第十七条规定，流动人口未按规定期限交验婚育证明的，现居住地的镇人民政府或者街道办事处应当通知其在三个月内补办；
条件与规范方向核对
-/
def check_4c967de3368c_32 : Rule :=
  ⟨"违反本条例第十七条规定，流动人口未按规定期限交验婚育证明", .condition, "现居住地的镇人民政府或者街道办事处", .duty, "通知其在三个月内补办"⟩
theorem rule_4c967de3368c_32 (e : Evidence) :
    (review check_4c967de3368c_32 e = .missing ∨ review check_4c967de3368c_32 e = .prohibited) ↔
    conflict check_4c967de3368c_32 e := conflict_iff check_4c967de3368c_32 e
example : tests check_4c967de3368c_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第十五条（节选）　划分为一个物业管理区域的分期开发建设项目，先期开发部分符合本条例第十条第一款规定条件的，可以召开首次业主大会会议，选举产生业主委员会。
条件与规范方向核对
-/
def check_299bd6a0a564_15 : Rule :=
  ⟨"划分为一个物业管理区域的分期开发建设项目，先期开发部分符合本条例第十条第一款规定条件", .condition, "", .option, "召开首次业主大会会议，选举产生业主委员会"⟩
theorem rule_299bd6a0a564_15 (e : Evidence) :
    (review check_299bd6a0a564_15 e = .missing ∨ review check_299bd6a0a564_15 e = .prohibited) ↔
    conflict check_299bd6a0a564_15 e := conflict_iff check_299bd6a0a564_15 e
example : tests check_299bd6a0a564_15 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第五十八条（节选）　前期物业管理期间，建设单位已经注销或者无法履行相关义务，但尚未成立业主大会的，物业服务企业应当于退出物业管理区域六个月前书面告知业主及物业所在地街道办事处、镇人民政府或者开发区管理委员会。
条件与规范方向核对
-/
def check_299bd6a0a564_58 : Rule :=
  ⟨"前期物业管理期间，建设单位已经注销或者无法履行相关义务，但尚未成立业主大会", .condition, "物业服务企业", .duty, "于退出物业管理区域六个月前书面告知业主及物业所在地街道办事处、镇人民政府或者开发区管理委员会"⟩
theorem rule_299bd6a0a564_58 (e : Evidence) :
    (review check_299bd6a0a564_58 e = .missing ∨ review check_299bd6a0a564_58 e = .prohibited) ↔
    conflict check_299bd6a0a564_58 e := conflict_iff check_299bd6a0a564_58 e
example : tests check_299bd6a0a564_58 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八十九条（节选）　业主转让物业的，住宅专项维修资金中的剩余部分应当结转受让人。
条件与规范方向核对
-/
def check_299bd6a0a564_89 : Rule :=
  ⟨"业主转让物业", .condition, "住宅专项维修资金中的剩余部分", .duty, "结转受让人"⟩
theorem rule_299bd6a0a564_89 (e : Evidence) :
    (review check_299bd6a0a564_89 e = .missing ∨ review check_299bd6a0a564_89 e = .prohibited) ↔
    conflict check_299bd6a0a564_89 e := conflict_iff check_299bd6a0a564_89 e
example : tests check_299bd6a0a564_89 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十九条（节选）　村民取得新的宅基地建设住宅的，原有宅基地应当在住宅建成后交回集体经济组织。
条件与规范方向核对
-/
def check_d3c2dd0ec7f5_69 : Rule :=
  ⟨"村民取得新的宅基地建设住宅", .condition, "原有宅基地", .duty, "在住宅建成后交回集体经济组织"⟩
theorem rule_d3c2dd0ec7f5_69 (e : Evidence) :
    (review check_d3c2dd0ec7f5_69 e = .missing ∨ review check_d3c2dd0ec7f5_69 e = .prohibited) ↔
    conflict check_d3c2dd0ec7f5_69 e := conflict_iff check_d3c2dd0ec7f5_69 e
example : tests check_d3c2dd0ec7f5_69 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第十七条（节选）　《养犬登记证》、犬牌损毁或者遗失的，养犬人应当到办证机构申请补发。
条件与规范方向核对
-/
def check_763c0c26e42b_17 : Rule :=
  ⟨"《养犬登记证》、犬牌损毁或者遗失", .condition, "养犬人", .duty, "到办证机构申请补发"⟩
theorem rule_763c0c26e42b_17 (e : Evidence) :
    (review check_763c0c26e42b_17 e = .missing ∨ review check_763c0c26e42b_17 e = .prohibited) ↔
    conflict check_763c0c26e42b_17 e := conflict_iff check_763c0c26e42b_17 e
example : tests check_763c0c26e42b_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第十四条（节选）　城市道路建有地下综合管廊的，供热管网应当纳入综合管廊。
条件与规范方向核对
-/
def check_e4c0864c3966_14 : Rule :=
  ⟨"城市道路建有地下综合管廊", .condition, "供热管网", .duty, "纳入综合管廊"⟩
theorem rule_e4c0864c3966_14 (e : Evidence) :
    (review check_e4c0864c3966_14 e = .missing ∨ review check_e4c0864c3966_14 e = .prohibited) ↔
    conflict check_e4c0864c3966_14 e := conflict_iff check_e4c0864c3966_14 e
example : tests check_e4c0864c3966_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第四十六条（节选）　供热企业应用户要求对室内供热设施维修时，应当事先向用户明示维修项目、收费标准、消耗材料等清单，经用户签字后实施维修。
事项发生阶段核对
-/
def check_e4c0864c3966_46 : Rule :=
  ⟨"供热企业应用户要求对室内供热设施维修", .during, "", .duty, "事先向用户明示维修项目、收费标准、消耗材料等清单，经用户签字后实施维修"⟩
theorem rule_e4c0864c3966_46 (e : Evidence) :
    (review check_e4c0864c3966_46 e = .missing ∨ review check_e4c0864c3966_46 e = .prohibited) ↔
    conflict check_e4c0864c3966_46 e := conflict_iff check_e4c0864c3966_46 e
example : tests check_e4c0864c3966_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
