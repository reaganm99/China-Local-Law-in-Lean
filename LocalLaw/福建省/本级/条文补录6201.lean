import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第十九条（节选）　调解未达成协议或者调解书签收前当事人反悔的，仲裁庭应当及时裁决。
履行时间限定核对
-/
def check_5182caef76ce_19 : Rule :=
  ⟨"调解未达成协议或者调解书签收前当事人反悔的，仲裁庭应当", "裁决", .timely, none⟩
theorem rule_5182caef76ce_19 (e : Evidence) :
    review check_5182caef76ce_19 e = .met ↔ fulfilled check_5182caef76ce_19 e :=
  met_iff check_5182caef76ce_19 e
example : tests check_5182caef76ce_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第九条（节选）　新闻媒体应当及时、准确宣传优化营商环境的法律、法规、政策措施和成效，
履行双限定核对
-/
def check_4cd3ec951b68_9 : Rule :=
  ⟨"新闻媒体应当", "宣传优化营商环境的法律、法规、政策措施和成效", .timely, (some .accurate)⟩
theorem rule_4cd3ec951b68_9 (e : Evidence) :
    review check_4cd3ec951b68_9 e = .met ↔ fulfilled check_4cd3ec951b68_9 e :=
  met_iff check_4cd3ec951b68_9 e
example : tests check_4cd3ec951b68_9 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十二条（节选）　华侨因境外直系亲属病危、死亡或者处理境外财产等特殊情况急需出境，需要在本省办理相关手续的，出入境管理有关部门应当优先办理。
履行方式限定核对
-/
def check_adcfa1acd905_12 : Rule :=
  ⟨"华侨因境外直系亲属病危、死亡或者处理境外财产等特殊情况急需出境，需要在本省办理相关手续的，出入境管理有关部门应当", "办理", .priority, none⟩
theorem rule_adcfa1acd905_12 (e : Evidence) :
    review check_adcfa1acd905_12 e = .met ↔ fulfilled check_adcfa1acd905_12 e :=
  met_iff check_adcfa1acd905_12 e
example : tests check_adcfa1acd905_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第四条（节选）　台湾船舶因台风等不可抗力无法停靠停泊点的，可就近在避风点停泊，不可抗力解除，应当立即离港。
履行时间限定核对
-/
def check_bc1610477d42_4 : Rule :=
  ⟨"台湾船舶因台风等不可抗力无法停靠停泊点的，可就近在避风点停泊，不可抗力解除，应当", "离港", .immediate, none⟩
theorem rule_bc1610477d42_4 (e : Evidence) :
    review check_bc1610477d42_4 e = .met ↔ fulfilled check_bc1610477d42_4 e :=
  met_iff check_bc1610477d42_4 e
example : tests check_bc1610477d42_4 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第二十四条（节选）　农村集中供水工程建设用地应当优先安排，
履行方式限定核对
-/
def check_0188c5294eeb_24 : Rule :=
  ⟨"农村集中供水工程建设用地应当", "安排", .priority, none⟩
theorem rule_0188c5294eeb_24 (e : Evidence) :
    review check_0188c5294eeb_24 e = .met ↔ fulfilled check_0188c5294eeb_24 e :=
  met_iff check_0188c5294eeb_24 e
example : tests check_0188c5294eeb_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第十三条（节选）　侨务专项经费应当及时拨付，
履行时间限定核对
-/
def check_1d876f5b6e0a_13 : Rule :=
  ⟨"侨务专项经费应当", "拨付", .timely, none⟩
theorem rule_1d876f5b6e0a_13 (e : Evidence) :
    review check_1d876f5b6e0a_13 e = .met ↔ fulfilled check_1d876f5b6e0a_13 e :=
  met_iff check_1d876f5b6e0a_13 e
example : tests check_1d876f5b6e0a_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十二条（节选）　各级人民政府和有关部门在安排农田水利、农村饮水、地方公路、农业综合开发项目以及专项资金，开展以工代赈，提供产供销服务，进行对口支援和经济技术协作等方面，应当优先考虑少数民族地区。
履行方式限定核对
-/
def check_1c6b2fd5b196_12 : Rule :=
  ⟨"各级人民政府和有关部门在安排农田水利、农村饮水、地方公路、农业综合开发项目以及专项资金，开展以工代赈，提供产供销服务，进行对口支援和经济技术协作等方面，应当", "考虑少数民族地区", .priority, none⟩
theorem rule_1c6b2fd5b196_12 (e : Evidence) :
    review check_1c6b2fd5b196_12 e = .met ↔ fulfilled check_1c6b2fd5b196_12 e :=
  met_iff check_1c6b2fd5b196_12 e
example : tests check_1c6b2fd5b196_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十五条（节选）　国家安排给贫困地区的小额贷款，应当优先照顾少数民族贫困户。
履行方式限定核对
-/
def check_1c6b2fd5b196_15 : Rule :=
  ⟨"国家安排给贫困地区的小额贷款，应当", "照顾少数民族贫困户", .priority, none⟩
theorem rule_1c6b2fd5b196_15 (e : Evidence) :
    review check_1c6b2fd5b196_15 e = .met ↔ fulfilled check_1c6b2fd5b196_15 e :=
  met_iff check_1c6b2fd5b196_15 e
example : tests check_1c6b2fd5b196_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第四十四条（节选）　任何单位和个人有权就建设工程质量问题向县级以上地方人民政府建设行政主管部门或者交通、水利等其他有关行政主管部门检举、控告，受理部门应当及时处理。
履行时间限定核对
-/
def check_e9cdd2da3691_44 : Rule :=
  ⟨"任何单位和个人有权就建设工程质量问题向县级以上地方人民政府建设行政主管部门或者交通、水利等其他有关行政主管部门检举、控告，受理部门应当", "处理", .timely, none⟩
theorem rule_e9cdd2da3691_44 (e : Evidence) :
    review check_e9cdd2da3691_44 e = .met ↔ fulfilled check_e9cdd2da3691_44 e :=
  met_iff check_e9cdd2da3691_44 e
example : tests check_e9cdd2da3691_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第三条（节选）　村民委员会每届任期五年，届满应当及时选举，
履行时间限定核对
-/
def check_ef70b5ebcc81_3 : Rule :=
  ⟨"村民委员会每届任期五年，届满应当", "选举", .timely, none⟩
theorem rule_ef70b5ebcc81_3 (e : Evidence) :
    review check_ef70b5ebcc81_3 e = .met ↔ fulfilled check_ef70b5ebcc81_3 e :=
  met_iff check_ef70b5ebcc81_3 e
example : tests check_ef70b5ebcc81_3 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第八条（节选）　专项工作实施方案经批准后，应当及时公布，
履行时间限定核对
-/
def check_3111ea86d4ef_8 : Rule :=
  ⟨"专项工作实施方案经批准后，应当", "公布", .timely, none⟩
theorem rule_3111ea86d4ef_8 (e : Evidence) :
    review check_3111ea86d4ef_8 e = .met ↔ fulfilled check_3111ea86d4ef_8 e :=
  met_iff check_3111ea86d4ef_8 e
example : tests check_3111ea86d4ef_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六十九条（节选）　对利用互联网等渠道，编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害民营经济组织商业信誉、商品声誉等行为，网络服务提供者应当及时处置并报告，
履行时间限定核对
-/
def check_7598e0f34fdd_69 : Rule :=
  ⟨"对利用互联网等渠道，编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害民营经济组织商业信誉、商品声誉等行为，网络服务提供者应当", "处置并报告", .timely, none⟩
theorem rule_7598e0f34fdd_69 (e : Evidence) :
    review check_7598e0f34fdd_69 e = .met ↔ fulfilled check_7598e0f34fdd_69 e :=
  met_iff check_7598e0f34fdd_69 e
example : tests check_7598e0f34fdd_69 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二十三条（节选）　因堤防建设、河道治理、岸线调整等新增的可利用土地，应当优先用于河道设施建设及保护管理。
履行方式限定核对
-/
def check_798fa7fb70fa_23 : Rule :=
  ⟨"因堤防建设、河道治理、岸线调整等新增的可利用土地，应当", "用于河道设施建设及保护管理", .priority, none⟩
theorem rule_798fa7fb70fa_23 (e : Evidence) :
    review check_798fa7fb70fa_23 e = .met ↔ fulfilled check_798fa7fb70fa_23 e :=
  met_iff check_798fa7fb70fa_23 e
example : tests check_798fa7fb70fa_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第五十一条（节选）　房屋装饰装修产生的垃圾，业主或者物业使用人应当及时清理；
履行时间限定核对
-/
def check_52156570acf2_51 : Rule :=
  ⟨"房屋装饰装修产生的垃圾，业主或者物业使用人应当", "清理", .timely, none⟩
theorem rule_52156570acf2_51 (e : Evidence) :
    review check_52156570acf2_51 e = .met ↔ fulfilled check_52156570acf2_51 e :=
  met_iff check_52156570acf2_51 e
example : tests check_52156570acf2_51 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第四十一条（节选）　根据防洪规划进行河道整治新增的可利用土地，应当优先用于防洪工程设施的建设。
履行方式限定核对
-/
def check_f0948cd3f72e_41 : Rule :=
  ⟨"根据防洪规划进行河道整治新增的可利用土地，应当", "用于防洪工程设施的建设", .priority, none⟩
theorem rule_f0948cd3f72e_41 (e : Evidence) :
    review check_f0948cd3f72e_41 e = .met ↔ fulfilled check_f0948cd3f72e_41 e :=
  met_iff check_f0948cd3f72e_41 e
example : tests check_f0948cd3f72e_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
