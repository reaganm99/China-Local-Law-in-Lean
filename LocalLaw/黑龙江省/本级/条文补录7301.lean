import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二条（节选）　本条例所称内部审计，是指独立监督和评价本单位及其所属单位财政收支、财务收支以及与其相关的经济活动的真实、合法和效益的行为。
定义的属类与限定语核对
-/
def check_b8a8b0246b34_2 : Rule :=
  ⟨"内部审计", "独立监督和评价本单位及其所属单位财政收支、财务收支以及与其相关的经济活动的真实、合法和效益", "行为", []⟩
theorem rule_b8a8b0246b34_2 (e : Evidence) :
    review check_b8a8b0246b34_2 e = .matched ↔ fits check_b8a8b0246b34_2 e :=
  matched_iff check_b8a8b0246b34_2 e
example : tests check_b8a8b0246b34_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第三条（节选）　本条例所称农村集体经济组织，是指在集体统一经营和家庭分散经营相结合的双层经营体制下，土地等生产资料归全体成员集体所有，具有公有制性质的农村社区性经济组织。
定义的属类与限定语核对
-/
def check_dfdb2f762c2a_3 : Rule :=
  ⟨"农村集体经济组织", "在集体统一经营和家庭分散经营相结合的双层经营体制下，土地等生产资料归全体成员集体所有，具有公有制性质", "农村社区性经济组织", []⟩
theorem rule_dfdb2f762c2a_3 (e : Evidence) :
    review check_dfdb2f762c2a_3 e = .matched ↔ fits check_dfdb2f762c2a_3 e :=
  matched_iff check_dfdb2f762c2a_3 e
example : tests check_dfdb2f762c2a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第三条（节选）　本条例所称窃电是指以不交或者少交电费为目的，非法使用电能的行为。
定义的属类与限定语核对
-/
def check_ad98c66443ab_3 : Rule :=
  ⟨"窃电", "以不交或者少交电费为目的，非法使用电能", "行为", []⟩
theorem rule_ad98c66443ab_3 (e : Evidence) :
    review check_ad98c66443ab_3 e = .matched ↔ fits check_ad98c66443ab_3 e :=
  matched_iff check_ad98c66443ab_3 e
example : tests check_ad98c66443ab_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第五十条（节选）　本条例所称供电企业，是指持有供电营业许可证，在依法划定的供电营业区内从事供电经营业务的具有法人资格的企业。
定义的属类与限定语核对
-/
def check_ad98c66443ab_50 : Rule :=
  ⟨"供电企业", "持有供电营业许可证，在依法划定的供电营业区内从事供电经营业务的具有法人资格", "企业", []⟩
theorem rule_ad98c66443ab_50 (e : Evidence) :
    review check_ad98c66443ab_50 e = .matched ↔ fits check_ad98c66443ab_50 e :=
  matched_iff check_ad98c66443ab_50 e
example : tests check_ad98c66443ab_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动。
定义的属类与限定语核对
-/
def check_a7757cac9279_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见", "活动", []⟩
theorem rule_a7757cac9279_3 (e : Evidence) :
    review check_a7757cac9279_3 e = .matched ↔ fits check_a7757cac9279_3 e :=
  matched_iff check_a7757cac9279_3 e
example : tests check_a7757cac9279_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第三条（节选）　本条例所称规范性文件，是指本行政区域内有关国家机关制定的涉及公民、法人和其他组织的权利义务，具有普遍约束力，在一定时期内可以反复适用的文件。
定义的属类与限定语核对
-/
def check_f488c3c61add_3 : Rule :=
  ⟨"规范性文件", "本行政区域内有关国家机关制定的涉及公民、法人和其他组织的权利义务，具有普遍约束力，在一定时期内可以反复适用", "文件", []⟩
theorem rule_f488c3c61add_3 (e : Evidence) :
    review check_f488c3c61add_3 e = .matched ↔ fits check_f488c3c61add_3 e :=
  matched_iff check_f488c3c61add_3 e
example : tests check_f488c3c61add_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第三条（节选）　本条例所称热源单位，是指为供热单位提供热能的单位。
定义的属类与限定语核对
-/
def check_4e963ceef32e_3 : Rule :=
  ⟨"热源单位", "为供热单位提供热能", "单位", []⟩
theorem rule_4e963ceef32e_3 (e : Evidence) :
    review check_4e963ceef32e_3 e = .matched ↔ fits check_4e963ceef32e_3 e :=
  matched_iff check_4e963ceef32e_3 e
example : tests check_4e963ceef32e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二条（节选）　本条例所称房地产开发，是指在城市规划区内取得国有土地使用权的土地上进行基础设施、房屋建设的行为。
定义的属类与限定语核对
-/
def check_cd1a5c8936f2_2 : Rule :=
  ⟨"房地产开发", "在城市规划区内取得国有土地使用权的土地上进行基础设施、房屋建设", "行为", []⟩
theorem rule_cd1a5c8936f2_2 (e : Evidence) :
    review check_cd1a5c8936f2_2 e = .matched ↔ fits check_cd1a5c8936f2_2 e :=
  matched_iff check_cd1a5c8936f2_2 e
example : tests check_cd1a5c8936f2_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第三条（节选）　本条例所称质量行为，是指建设工程项目在建设过程中各责任主体履行法定质量责任和义务的行为。
定义的属类与限定语核对
-/
def check_751d72f078e2_3 : Rule :=
  ⟨"质量行为", "建设工程项目在建设过程中各责任主体履行法定质量责任和义务", "行为", []⟩
theorem rule_751d72f078e2_3 (e : Evidence) :
    review check_751d72f078e2_3 e = .matched ↔ fits check_751d72f078e2_3 e :=
  matched_iff check_751d72f078e2_3 e
example : tests check_751d72f078e2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十条（节选）　本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
定义的属类与限定语核对
-/
def check_73d48fc7b4ed_10 : Rule :=
  ⟨"志愿者", "以自己的时间、知识、技能、体力等从事志愿服务", "自然人", []⟩
theorem rule_73d48fc7b4ed_10 (e : Evidence) :
    review check_73d48fc7b4ed_10 e = .matched ↔ fits check_73d48fc7b4ed_10 e :=
  matched_iff check_73d48fc7b4ed_10 e
example : tests check_73d48fc7b4ed_10 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十八条（节选）　本条例所称志愿服务组织，是指依法成立，以开展志愿服务为宗旨的非营利性组织。
定义的属类与限定语核对
-/
def check_73d48fc7b4ed_18 : Rule :=
  ⟨"志愿服务组织", "依法成立，以开展志愿服务为宗旨", "非营利性组织", []⟩
theorem rule_73d48fc7b4ed_18 (e : Evidence) :
    review check_73d48fc7b4ed_18 e = .matched ↔ fits check_73d48fc7b4ed_18 e :=
  matched_iff check_73d48fc7b4ed_18 e
example : tests check_73d48fc7b4ed_18 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第三条（节选）　本条例所称高标准农田，是指由县级以上人民政府建设的土地平整、集中连片、设施完善、农电配套、土壤肥沃、生态良好、抗灾能力强，与现代农业生产和经营方式相适应的旱涝保收、高产稳产，划定为永久基本农田的耕地。
定义的属类与限定语核对
-/
def check_cb770fcd9e39_3 : Rule :=
  ⟨"高标准农田", "由县级以上人民政府建设的土地平整、集中连片、设施完善、农电配套、土壤肥沃、生态良好、抗灾能力强，与现代农业生产和经营方式相适应的旱涝保收、高产稳产，划定为永久基本农田", "耕地", []⟩
theorem rule_cb770fcd9e39_3 (e : Evidence) :
    review check_cb770fcd9e39_3 e = .matched ↔ fits check_cb770fcd9e39_3 e :=
  matched_iff check_cb770fcd9e39_3 e
example : tests check_cb770fcd9e39_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第四十二条（节选）　本条例所称的行政执法机关，是指依法行使行政执法职权的行政机关和法律、法规授予行政执法职权的具有管理公共事务职能的组织。
定义的属类与限定语核对
-/
def check_ab04127999c6_42 : Rule :=
  ⟨"行政执法机关", "依法行使行政执法职权的行政机关和法律、法规授予行政执法职权的具有管理公共事务职能", "组织", []⟩
theorem rule_ab04127999c6_42 (e : Evidence) :
    review check_ab04127999c6_42 e = .matched ↔ fits check_ab04127999c6_42 e :=
  matched_iff check_ab04127999c6_42 e
example : tests check_ab04127999c6_42 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三条（节选）　本条例所称调解，是指依法成立的调解组织或者行政机关、司法机关，通过说服、劝导、解释、沟通、释法析理等方法，促使当事人在平等协商、互谅互让基础上自愿达成协议，解决纠纷的活动。
定义的属类与限定语核对
-/
def check_018ffe94b876_3 : Rule :=
  ⟨"调解", "依法成立的调解组织或者行政机关、司法机关，通过说服、劝导、解释、沟通、释法析理等方法，促使当事人在平等协商、互谅互让基础上自愿达成协议，解决纠纷", "活动", []⟩
theorem rule_018ffe94b876_3 (e : Evidence) :
    review check_018ffe94b876_3 e = .matched ↔ fits check_018ffe94b876_3 e :=
  matched_iff check_018ffe94b876_3 e
example : tests check_018ffe94b876_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第十四条（节选）　本条例所称人民调解，是指人民调解委员会通过说服、疏导等方法，促使当事人在平等协商、互谅互让基础上自愿达成调解协议，解决民间纠纷的活动。
定义的属类与限定语核对
-/
def check_018ffe94b876_14 : Rule :=
  ⟨"人民调解", "人民调解委员会通过说服、疏导等方法，促使当事人在平等协商、互谅互让基础上自愿达成调解协议，解决民间纠纷", "活动", []⟩
theorem rule_018ffe94b876_14 (e : Evidence) :
    review check_018ffe94b876_14 e = .matched ↔ fits check_018ffe94b876_14 e :=
  matched_iff check_018ffe94b876_14 e
example : tests check_018ffe94b876_14 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第十九条（节选）　本条例所称行业性专业性调解，是指依法成立的商事、律师、劳动人事争议等调解组织，通过说服、劝导等方法，促使当事人在平等协商、互谅互让基础上自愿达成调解协议，解决行业、专业领域纠纷的活动。
定义的属类与限定语核对
-/
def check_018ffe94b876_19 : Rule :=
  ⟨"行业性专业性调解", "依法成立的商事、律师、劳动人事争议等调解组织，通过说服、劝导等方法，促使当事人在平等协商、互谅互让基础上自愿达成调解协议，解决行业、专业领域纠纷", "活动", []⟩
theorem rule_018ffe94b876_19 (e : Evidence) :
    review check_018ffe94b876_19 e = .matched ↔ fits check_018ffe94b876_19 e :=
  matched_iff check_018ffe94b876_19 e
example : tests check_018ffe94b876_19 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第二十六条（节选）　本条例所称行政调解，是指行政机关依据法律、法规，通过解释、沟通等方法，促使当事人在平等协商、互谅互让基础上自愿达成调解协议，解决相关民事纠纷和行政争议的活动。
定义的属类与限定语核对
-/
def check_018ffe94b876_26 : Rule :=
  ⟨"行政调解", "行政机关依据法律、法规，通过解释、沟通等方法，促使当事人在平等协商、互谅互让基础上自愿达成调解协议，解决相关民事纠纷和行政争议", "活动", []⟩
theorem rule_018ffe94b876_26 (e : Evidence) :
    review check_018ffe94b876_26 e = .matched ↔ fits check_018ffe94b876_26 e :=
  matched_iff check_018ffe94b876_26 e
example : tests check_018ffe94b876_26 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十二条（节选）　本条例所称司法调解，是指司法机关在审理、办理有关案件过程中，通过释法析理等方法，依法指引当事人在平等协商、互谅互让基础上自愿达成调解协议，解决纠纷的活动。
定义的属类与限定语核对
-/
def check_018ffe94b876_32 : Rule :=
  ⟨"司法调解", "司法机关在审理、办理有关案件过程中，通过释法析理等方法，依法指引当事人在平等协商、互谅互让基础上自愿达成调解协议，解决纠纷", "活动", []⟩
theorem rule_018ffe94b876_32 (e : Evidence) :
    review check_018ffe94b876_32 e = .matched ↔ fits check_018ffe94b876_32 e :=
  matched_iff check_018ffe94b876_32 e
example : tests check_018ffe94b876_32 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第二条（节选）　本条例所称观测场是指按照技术要求安装气象仪器并进行观测的场地。
定义的属类与限定语核对
-/
def check_baa0f220def7_2 : Rule :=
  ⟨"观测场", "按照技术要求安装气象仪器并进行观测", "场地", []⟩
theorem rule_baa0f220def7_2 (e : Evidence) :
    review check_baa0f220def7_2 e = .matched ↔ fits check_baa0f220def7_2 e :=
  matched_iff check_baa0f220def7_2 e
example : tests check_baa0f220def7_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
