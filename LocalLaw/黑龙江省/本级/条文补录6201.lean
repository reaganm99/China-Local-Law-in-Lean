import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十六条（节选）　常务委员会通过的地方性法规、决议、决定及其说明、修改情况的汇报、审议结果的报告，人事任免事项，发布的公告等，应当及时在常务委员会公报和黑龙江省人大常委会网站及其他省级网络媒体上全文刊载，
履行时间限定核对
-/
def check_7e6495edd671_56 : Rule :=
  ⟨"常务委员会通过的地方性法规、决议、决定及其说明、修改情况的汇报、审议结果的报告，人事任免事项，发布的公告等，应当", "在常务委员会公报和黑龙江省人大常委会网站及其他省级网络媒体上全文刊载", .timely, none⟩
theorem rule_7e6495edd671_56 (e : Evidence) :
    review check_7e6495edd671_56 e = .met ↔ fulfilled check_7e6495edd671_56 e :=
  met_iff check_7e6495edd671_56 e
example : tests check_7e6495edd671_56 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十条（节选）　县级以上人民政府及有关部门应当主动向上级主管部门争取处置未按期有效解决事项的政策支持，
履行方式限定核对
-/
def check_d525f3e32ae3_40 : Rule :=
  ⟨"县级以上人民政府及有关部门应当", "向上级主管部门争取处置未按期有效解决事项的政策支持", .proactive, none⟩
theorem rule_d525f3e32ae3_40 (e : Evidence) :
    review check_d525f3e32ae3_40 e = .met ↔ fulfilled check_d525f3e32ae3_40 e :=
  met_iff check_d525f3e32ae3_40 e
example : tests check_d525f3e32ae3_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第十五条（节选）　农村新建、改建、扩建农宅、公益设施、办公场所和农业生产经营场所等，应当优先采用太阳能利用技术、新型节能建筑材料、节能炉和燃池、节能炕灶等设施。
履行方式限定核对
-/
def check_fbffbd5cd8bd_15 : Rule :=
  ⟨"农村新建、改建、扩建农宅、公益设施、办公场所和农业生产经营场所等，应当", "采用太阳能利用技术、新型节能建筑材料、节能炉和燃池、节能炕灶等设施", .priority, none⟩
theorem rule_fbffbd5cd8bd_15 (e : Evidence) :
    review check_fbffbd5cd8bd_15 e = .met ↔ fulfilled check_fbffbd5cd8bd_15 e :=
  met_iff check_fbffbd5cd8bd_15 e
example : tests check_fbffbd5cd8bd_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十条（节选）　各级人民政府投入的农业综合开发、扶贫开发、农业产业化等建设项目，应当优先安排或者委托符合条件的农民专业合作社实施。
履行方式限定核对
-/
def check_6d6745983cbc_20 : Rule :=
  ⟨"各级人民政府投入的农业综合开发、扶贫开发、农业产业化等建设项目，应当", "安排或者委托符合条件的农民专业合作社实施", .priority, none⟩
theorem rule_6d6745983cbc_20 (e : Evidence) :
    review check_6d6745983cbc_20 e = .met ↔ fulfilled check_6d6745983cbc_20 e :=
  met_iff check_6d6745983cbc_20 e
example : tests check_6d6745983cbc_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十八条（节选）　列入人大常委会会议议程的议案或者报告，在交付表决前，提案机关或者提案人要求撤回的，应当书面说明理由，
履行方式限定核对
-/
def check_bfd7338bf585_18 : Rule :=
  ⟨"列入人大常委会会议议程的议案或者报告，在交付表决前，提案机关或者提案人要求撤回的，应当", "说明理由", .written, none⟩
theorem rule_bfd7338bf585_18 (e : Evidence) :
    review check_bfd7338bf585_18 e = .met ↔ fulfilled check_bfd7338bf585_18 e :=
  met_iff check_bfd7338bf585_18 e
example : tests check_bfd7338bf585_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第二条（节选）　全省各级人民代表大会及县级以上各级人民代表大会常务委员会选举、任命或者决定任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_eeac87be37d4_2 : Rule :=
  ⟨"全省各级人民代表大会及县级以上各级人民代表大会常务委员会选举、任命或者决定任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_eeac87be37d4_2 (e : Evidence) :
    review check_eeac87be37d4_2 e = .met ↔ fulfilled check_eeac87be37d4_2 e :=
  met_iff check_eeac87be37d4_2 e
example : tests check_eeac87be37d4_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十五条（节选）　任何组织和公民有权对重婚行为进行检举、控告，受理检举、控告的单位或者机关应当及时依法处理。
履行时间限定核对
-/
def check_2e9ac0e0265f_35 : Rule :=
  ⟨"任何组织和公民有权对重婚行为进行检举、控告，受理检举、控告的单位或者机关应当", "依法处理", .timely, none⟩
theorem rule_2e9ac0e0265f_35 (e : Evidence) :
    review check_2e9ac0e0265f_35 e = .met ↔ fulfilled check_2e9ac0e0265f_35 e :=
  met_iff check_2e9ac0e0265f_35 e
example : tests check_2e9ac0e0265f_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十二条（节选）　对生活贫困的归侨、侨眷，各级人民政府应当优先扶持其摆脱贫困；
履行方式限定核对
-/
def check_4a7fc570db0b_12 : Rule :=
  ⟨"对生活贫困的归侨、侨眷，各级人民政府应当", "扶持其摆脱贫困", .priority, none⟩
theorem rule_4a7fc570db0b_12 (e : Evidence) :
    review check_4a7fc570db0b_12 e = .met ↔ fulfilled check_4a7fc570db0b_12 e :=
  met_iff check_4a7fc570db0b_12 e
example : tests check_4a7fc570db0b_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十五条（节选）　归侨、侨眷及其子女申请自费出国留学，符合国家规定的，有关部门应当优先审批。
履行方式限定核对
-/
def check_4a7fc570db0b_15 : Rule :=
  ⟨"归侨、侨眷及其子女申请自费出国留学，符合国家规定的，有关部门应当", "审批", .priority, none⟩
theorem rule_4a7fc570db0b_15 (e : Evidence) :
    review check_4a7fc570db0b_15 e = .met ↔ fulfilled check_4a7fc570db0b_15 e :=
  met_iff check_4a7fc570db0b_15 e
example : tests check_4a7fc570db0b_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三条（节选）　水上搜寻救助应当优先救助人命，
履行方式限定核对
-/
def check_918676760e8d_3 : Rule :=
  ⟨"水上搜寻救助应当", "救助人命", .priority, none⟩
theorem rule_918676760e8d_3 (e : Evidence) :
    review check_918676760e8d_3 e = .met ↔ fulfilled check_918676760e8d_3 e :=
  met_iff check_918676760e8d_3 e
example : tests check_918676760e8d_3 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十条（节选）　消费者协会应当无偿为消费者提供服务，
履行方式限定核对
-/
def check_5f56872ff003_50 : Rule :=
  ⟨"消费者协会应当", "为消费者提供服务", .free, none⟩
theorem rule_5f56872ff003_50 (e : Evidence) :
    review check_5f56872ff003_50 e = .met ↔ fulfilled check_5f56872ff003_50 e :=
  met_iff check_5f56872ff003_50 e
example : tests check_5f56872ff003_50 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第二十一条（节选）　其中公共机构和政府全额出资的企业所属建筑物以及政府投资为主的公共设施，应当无偿开放。
履行方式限定核对
-/
def check_dd381af9db56_21 : Rule :=
  ⟨"其中公共机构和政府全额出资的企业所属建筑物以及政府投资为主的公共设施，应当", "开放", .free, none⟩
theorem rule_dd381af9db56_21 (e : Evidence) :
    review check_dd381af9db56_21 e = .met ↔ fulfilled check_dd381af9db56_21 e :=
  met_iff check_dd381af9db56_21 e
example : tests check_dd381af9db56_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第六十二条（节选）　公民、法人和其他组织有权对侵犯老年人合法权益的行为向有关部门或者老龄工作机构投诉或者举报，有关部门或者老龄工作机构应当及时受理，
履行时间限定核对
-/
def check_73a0691bbe17_62 : Rule :=
  ⟨"公民、法人和其他组织有权对侵犯老年人合法权益的行为向有关部门或者老龄工作机构投诉或者举报，有关部门或者老龄工作机构应当", "受理", .timely, none⟩
theorem rule_73a0691bbe17_62 (e : Evidence) :
    review check_73a0691bbe17_62 e = .met ↔ fulfilled check_73a0691bbe17_62 e :=
  met_iff check_73a0691bbe17_62 e
example : tests check_73a0691bbe17_62 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第三十条（节选）　城镇园林绿化应当优先选种耐旱型花草、树木，
履行方式限定核对
-/
def check_98188cfec13d_30 : Rule :=
  ⟨"城镇园林绿化应当", "选种耐旱型花草、树木", .priority, none⟩
theorem rule_98188cfec13d_30 (e : Evidence) :
    review check_98188cfec13d_30 e = .met ↔ fulfilled check_98188cfec13d_30 e :=
  met_iff check_98188cfec13d_30 e
example : tests check_98188cfec13d_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第十三条（节选）　行政执法人员从事行政执法活动，应当主动出示行政执法证件，
履行方式限定核对
-/
def check_ab04127999c6_13 : Rule :=
  ⟨"行政执法人员从事行政执法活动，应当", "出示行政执法证件", .proactive, none⟩
theorem rule_ab04127999c6_13 (e : Evidence) :
    review check_ab04127999c6_13 e = .met ↔ fulfilled check_ab04127999c6_13 e :=
  met_iff check_ab04127999c6_13 e
example : tests check_ab04127999c6_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第二十四条（节选）　其中学校、托幼机构、医院、大型文体活动场所等人员密集场所的建筑物、构筑物，应当优先进行改造或者抗震加固。
履行方式限定核对
-/
def check_8120980145dc_24 : Rule :=
  ⟨"其中学校、托幼机构、医院、大型文体活动场所等人员密集场所的建筑物、构筑物，应当", "进行改造或者抗震加固", .priority, none⟩
theorem rule_8120980145dc_24 (e : Evidence) :
    review check_8120980145dc_24 e = .met ↔ fulfilled check_8120980145dc_24 e :=
  met_iff check_8120980145dc_24 e
example : tests check_8120980145dc_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
