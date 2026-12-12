import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第三十四条（节选）　乡镇人民代表大会依照法定程序选举、补选的乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，以及乡镇人民代表大会代表资格审查委员会主任委员、副主任委员、委员等，应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_1c91a4cc3275_34 : Rule :=
  ⟨"乡镇人民代表大会依照法定程序选举、补选的乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，以及乡镇人民代表大会代表资格审查委员会主任委员、副主任委员、委员等，应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_1c91a4cc3275_34 (e : Evidence) :
    review check_1c91a4cc3275_34 e = .met ↔ fulfilled check_1c91a4cc3275_34 e :=
  met_iff check_1c91a4cc3275_34 e
example : tests check_1c91a4cc3275_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十六条（节选）　听证陈述人发言偏离听证问题的，听证主持人应当及时提示，
履行时间限定核对
-/
def check_a407cbedce81_16 : Rule :=
  ⟨"听证陈述人发言偏离听证问题的，听证主持人应当", "提示", .timely, none⟩
theorem rule_a407cbedce81_16 (e : Evidence) :
    review check_a407cbedce81_16 e = .met ↔ fulfilled check_a407cbedce81_16 e :=
  met_iff check_a407cbedce81_16 e
example : tests check_a407cbedce81_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十一条（节选）　省人民代表大会选举产生或者表决通过的国家工作人员，应当公开进行宪法宣誓，
履行方式限定核对
-/
def check_12b985e4e692_41 : Rule :=
  ⟨"省人民代表大会选举产生或者表决通过的国家工作人员，应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_12b985e4e692_41 (e : Evidence) :
    review check_12b985e4e692_41 e = .met ↔ fulfilled check_12b985e4e692_41 e :=
  met_iff check_12b985e4e692_41 e
example : tests check_12b985e4e692_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十七条（节选）　电力用户有权对其擅自拉闸限电、停电催交费用和违规加价的行为向电力管理、住建、市场监管部门投诉，电力管理、住建、市场监管部门应当及时处理。
履行时间限定核对
-/
def check_ceb74e470c72_37 : Rule :=
  ⟨"电力用户有权对其擅自拉闸限电、停电催交费用和违规加价的行为向电力管理、住建、市场监管部门投诉，电力管理、住建、市场监管部门应当", "处理", .timely, none⟩
theorem rule_ceb74e470c72_37 (e : Evidence) :
    review check_ceb74e470c72_37 e = .met ↔ fulfilled check_ceb74e470c72_37 e :=
  met_iff check_ceb74e470c72_37 e
example : tests check_ceb74e470c72_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第十七条（节选）　各级人民政府对已经认定为脱贫但又返贫的扶贫对象，应当及时依照规定的条件、程序重新认定。
履行时间限定核对
-/
def check_d2f1038df957_17 : Rule :=
  ⟨"各级人民政府对已经认定为脱贫但又返贫的扶贫对象，应当", "依照规定的条件、程序重新认定", .timely, none⟩
theorem rule_d2f1038df957_17 (e : Evidence) :
    review check_d2f1038df957_17 e = .met ↔ fulfilled check_d2f1038df957_17 e :=
  met_iff check_d2f1038df957_17 e
example : tests check_d2f1038df957_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第十五条（节选）　农村新建、改建、扩建住宅、校舍、医院等建筑，应当优先采用建筑节能技术、太阳能利用技术、新型节能建筑材料、节能炉和节能炕灶等设施。
履行方式限定核对
-/
def check_81a17cc5c82d_15 : Rule :=
  ⟨"农村新建、改建、扩建住宅、校舍、医院等建筑，应当", "采用建筑节能技术、太阳能利用技术、新型节能建筑材料、节能炉和节能炕灶等设施", .priority, none⟩
theorem rule_81a17cc5c82d_15 (e : Evidence) :
    review check_81a17cc5c82d_15 e = .met ↔ fulfilled check_81a17cc5c82d_15 e :=
  met_iff check_81a17cc5c82d_15 e
example : tests check_81a17cc5c82d_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十三条（节选）　对符合农村危房改造条件的见义勇为人员家庭应当优先安排。
履行方式限定核对
-/
def check_17d1838a5481_33 : Rule :=
  ⟨"对符合农村危房改造条件的见义勇为人员家庭应当", "安排", .priority, none⟩
theorem rule_17d1838a5481_33 (e : Evidence) :
    review check_17d1838a5481_33 e = .met ↔ fulfilled check_17d1838a5481_33 e :=
  met_iff check_17d1838a5481_33 e
example : tests check_17d1838a5481_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十三条（节选）　复垦的土地应当优先用于农业。
履行方式限定核对
-/
def check_b31370d62281_23 : Rule :=
  ⟨"复垦的土地应当", "用于农业", .priority, none⟩
theorem rule_b31370d62281_23 (e : Evidence) :
    review check_b31370d62281_23 e = .met ↔ fulfilled check_b31370d62281_23 e :=
  met_iff check_b31370d62281_23 e
example : tests check_b31370d62281_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十九条（节选）　对危害长城安全、破坏长城环境风貌的建筑物、构筑物，长城所在地县（市、区）或者嘉峪关市人民政府应当及时调查处理，
履行时间限定核对
-/
def check_3652e865cf0c_19 : Rule :=
  ⟨"对危害长城安全、破坏长城环境风貌的建筑物、构筑物，长城所在地县（市、区）或者嘉峪关市人民政府应当", "调查处理", .timely, none⟩
theorem rule_3652e865cf0c_19 (e : Evidence) :
    review check_3652e865cf0c_19 e = .met ↔ fulfilled check_3652e865cf0c_19 e :=
  met_iff check_3652e865cf0c_19 e
example : tests check_3652e865cf0c_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第四十四条（节选）　县级以上人民代表大会及其常委会有权就预算、决算中的重大事项或者特定问题组织调查，有关的政府、部门、单位和个人应当如实反映情况和提供必要的材料。
履行方式限定核对
-/
def check_82d8b8c1f167_44 : Rule :=
  ⟨"县级以上人民代表大会及其常委会有权就预算、决算中的重大事项或者特定问题组织调查，有关的政府、部门、单位和个人应当", "反映情况和提供必要的材料", .truthful, none⟩
theorem rule_82d8b8c1f167_44 (e : Evidence) :
    review check_82d8b8c1f167_44 e = .met ↔ fulfilled check_82d8b8c1f167_44 e :=
  met_iff check_82d8b8c1f167_44 e
example : tests check_82d8b8c1f167_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第二十四条（节选）　公众对风景名胜区管理和服务的建议和投诉，管委会应当及时受理，
履行时间限定核对
-/
def check_d24f97614274_24 : Rule :=
  ⟨"公众对风景名胜区管理和服务的建议和投诉，管委会应当", "受理", .timely, none⟩
theorem rule_d24f97614274_24 (e : Evidence) :
    review check_d24f97614274_24 e = .met ↔ fulfilled check_d24f97614274_24 e :=
  met_iff check_d24f97614274_24 e
example : tests check_d24f97614274_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第五十四条（节选）　黄河流域生态环境受到污染或者可能受到污染，发生或者可能发生危害人体健康和公共安全紧急情况的，黄河流域县级以上人民政府应当立即启动应急预案，
履行时间限定核对
-/
def check_480693c61ae8_54 : Rule :=
  ⟨"黄河流域生态环境受到污染或者可能受到污染，发生或者可能发生危害人体健康和公共安全紧急情况的，黄河流域县级以上人民政府应当", "启动应急预案", .immediate, none⟩
theorem rule_480693c61ae8_54 (e : Evidence) :
    review check_480693c61ae8_54 e = .met ↔ fulfilled check_480693c61ae8_54 e :=
  met_iff check_480693c61ae8_54 e
example : tests check_480693c61ae8_54 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
