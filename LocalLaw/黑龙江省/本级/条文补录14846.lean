import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十一条（节选）　生产者不得生产国家明令淘汰的产品；销售者不得销售国家明令淘汰并停止销售的产品。
同句分段核对禁止与禁止
-/
def check_d5e72f3df432_21 : Rule :=
  ⟨⟨"生产者", .ban, "生产国家明令淘汰的产品"⟩, ⟨"销售者", .ban, "销售国家明令淘汰并停止销售的产品"⟩⟩
theorem rule_d5e72f3df432_21 (a b : Evidence) :
    review check_d5e72f3df432_21 a b =
      (interpret check_d5e72f3df432_21.first.mode .yes, interpret check_d5e72f3df432_21.second.mode .yes) ↔
      (a.applies check_d5e72f3df432_21.first = .yes ∧ a.occurrence check_d5e72f3df432_21.first = .yes) ∧
      (b.applies check_d5e72f3df432_21.second = .yes ∧ b.occurrence check_d5e72f3df432_21.second = .yes) :=
  review_iff check_d5e72f3df432_21 a b
example : tests check_d5e72f3df432_21 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十四条（节选）　任何组织和个人不得为生产、销售假冒伪劣产品提供场地、设施、运输、仓储、银行账户、票据、证明等便利条件，不得为以假充真的产品提供制假生产技术。
同句分段核对禁止与禁止
-/
def check_d5e72f3df432_24 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "为生产、销售假冒伪劣产品提供场地、设施、运输、仓储、银行账户、票据、证明等便利条件"⟩, ⟨"", .ban, "为以假充真的产品提供制假生产技术"⟩⟩
theorem rule_d5e72f3df432_24 (a b : Evidence) :
    review check_d5e72f3df432_24 a b =
      (interpret check_d5e72f3df432_24.first.mode .yes, interpret check_d5e72f3df432_24.second.mode .yes) ↔
      (a.applies check_d5e72f3df432_24.first = .yes ∧ a.occurrence check_d5e72f3df432_24.first = .yes) ∧
      (b.applies check_d5e72f3df432_24.second = .yes ∧ b.occurrence check_d5e72f3df432_24.second = .yes) :=
  review_iff check_d5e72f3df432_24 a b
example : tests check_d5e72f3df432_24 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第十条（节选）　公共体育场所和训练场所不得改变其使用性质，不得减少其使用面积。
同句分段核对禁止与禁止
-/
def check_c19d20ccd193_10 : Rule :=
  ⟨⟨"公共体育场所和训练场所", .ban, "改变其使用性质"⟩, ⟨"", .ban, "减少其使用面积"⟩⟩
theorem rule_c19d20ccd193_10 (a b : Evidence) :
    review check_c19d20ccd193_10 a b =
      (interpret check_c19d20ccd193_10.first.mode .yes, interpret check_c19d20ccd193_10.second.mode .yes) ↔
      (a.applies check_c19d20ccd193_10.first = .yes ∧ a.occurrence check_c19d20ccd193_10.first = .yes) ∧
      (b.applies check_c19d20ccd193_10.second = .yes ∧ b.occurrence check_c19d20ccd193_10.second = .yes) :=
  review_iff check_c19d20ccd193_10 a b
example : tests check_c19d20ccd193_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三十三条（节选）　选民登记可以设立登记站，也可以按户进行。
同句分段核对可选行为与可选行为
-/
def check_187968d4aeae_33 : Rule :=
  ⟨⟨"选民登记", .option, "设立登记站"⟩, ⟨"也", .option, "按户进行"⟩⟩
theorem rule_187968d4aeae_33 (a b : Evidence) :
    review check_187968d4aeae_33 a b =
      (interpret check_187968d4aeae_33.first.mode .yes, interpret check_187968d4aeae_33.second.mode .yes) ↔
      (a.applies check_187968d4aeae_33.first = .yes ∧ a.occurrence check_187968d4aeae_33.first = .yes) ∧
      (b.applies check_187968d4aeae_33.second = .yes ∧ b.occurrence check_187968d4aeae_33.second = .yes) :=
  review_iff check_187968d4aeae_33 a b
example : tests check_187968d4aeae_33 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五十七条（节选）　补选出缺的代表时，代表候选人的名额可以多于应选代表的名额，也可以同应选代表名额相等。
同句分段核对可选行为与可选行为
-/
def check_187968d4aeae_57 : Rule :=
  ⟨⟨"补选出缺的代表时，代表候选人的名额", .option, "多于应选代表的名额"⟩, ⟨"也", .option, "同应选代表名额相等"⟩⟩
theorem rule_187968d4aeae_57 (a b : Evidence) :
    review check_187968d4aeae_57 a b =
      (interpret check_187968d4aeae_57.first.mode .yes, interpret check_187968d4aeae_57.second.mode .yes) ↔
      (a.applies check_187968d4aeae_57.first = .yes ∧ a.occurrence check_187968d4aeae_57.first = .yes) ∧
      (b.applies check_187968d4aeae_57.second = .yes ∧ b.occurrence check_187968d4aeae_57.second = .yes) :=
  review_iff check_187968d4aeae_57 a b
example : tests check_187968d4aeae_57 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第三十七条（节选）　用电户对供电企业用电检查行为有异议的，可以向电力行政管理部门投诉，电力行政管理部门应当依法受理。
同句分段核对可选行为与义务
-/
def check_ad98c66443ab_37 : Rule :=
  ⟨⟨"用电户对供电企业用电检查行为有异议的，", .option, "向电力行政管理部门投诉"⟩, ⟨"电力行政管理部门", .duty, "依法受理"⟩⟩
theorem rule_ad98c66443ab_37 (a b : Evidence) :
    review check_ad98c66443ab_37 a b =
      (interpret check_ad98c66443ab_37.first.mode .yes, interpret check_ad98c66443ab_37.second.mode .yes) ↔
      (a.applies check_ad98c66443ab_37.first = .yes ∧ a.occurrence check_ad98c66443ab_37.first = .yes) ∧
      (b.applies check_ad98c66443ab_37.second = .yes ∧ b.occurrence check_ad98c66443ab_37.second = .yes) :=
  review_iff check_ad98c66443ab_37 a b
example : tests check_ad98c66443ab_37 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第十六条（节选）　乡镇企业发展基金应当专门用于扶持乡镇企业发展，不得挪作他用。
同句分段核对义务与禁止
-/
def check_be3312706a53_16 : Rule :=
  ⟨⟨"乡镇企业发展基金", .duty, "专门用于扶持乡镇企业发展"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_be3312706a53_16 (a b : Evidence) :
    review check_be3312706a53_16 a b =
      (interpret check_be3312706a53_16.first.mode .yes, interpret check_be3312706a53_16.second.mode .yes) ↔
      (a.applies check_be3312706a53_16.first = .yes ∧ a.occurrence check_be3312706a53_16.first = .yes) ∧
      (b.applies check_be3312706a53_16.second = .yes ∧ b.occurrence check_be3312706a53_16.second = .yes) :=
  review_iff check_be3312706a53_16 a b
example : tests check_be3312706a53_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第九条（节选）　单位必须按照本单位工资总额的2%%缴纳失业保险费；个人必须按照本人工资的1%%缴纳失业保险费。
同句分段核对义务与义务
-/
def check_fe251720b6fc_9 : Rule :=
  ⟨⟨"单位", .duty, "按照本单位工资总额的2%%缴纳失业保险费"⟩, ⟨"个人", .duty, "按照本人工资的1%%缴纳失业保险费"⟩⟩
theorem rule_fe251720b6fc_9 (a b : Evidence) :
    review check_fe251720b6fc_9 a b =
      (interpret check_fe251720b6fc_9.first.mode .yes, interpret check_fe251720b6fc_9.second.mode .yes) ↔
      (a.applies check_fe251720b6fc_9.first = .yes ∧ a.occurrence check_fe251720b6fc_9.first = .yes) ∧
      (b.applies check_fe251720b6fc_9.second = .yes ∧ b.occurrence check_fe251720b6fc_9.second = .yes) :=
  review_iff check_fe251720b6fc_9 a b
example : tests check_fe251720b6fc_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十条（节选）　单位应当在规定期限内到社会保险经办机构办理失业保险登记，并按月申报应当缴纳的失业保险费数额。
同句分段核对义务与义务
-/
def check_fe251720b6fc_10 : Rule :=
  ⟨⟨"单位", .duty, "在规定期限内到社会保险经办机构办理失业保险登记"⟩, ⟨"并按月申报", .duty, "缴纳的失业保险费数额"⟩⟩
theorem rule_fe251720b6fc_10 (a b : Evidence) :
    review check_fe251720b6fc_10 a b =
      (interpret check_fe251720b6fc_10.first.mode .yes, interpret check_fe251720b6fc_10.second.mode .yes) ↔
      (a.applies check_fe251720b6fc_10.first = .yes ∧ a.occurrence check_fe251720b6fc_10.first = .yes) ∧
      (b.applies check_fe251720b6fc_10.second = .yes ∧ b.occurrence check_fe251720b6fc_10.second = .yes) :=
  review_iff check_fe251720b6fc_10 a b
example : tests check_fe251720b6fc_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第十六条（节选）　各级人民政府应当支持企业和个人投资建设奶源基地；农业发展资金应当支持奶牛生产基地建设。
同句分段核对义务与义务
-/
def check_0256bb63654b_16 : Rule :=
  ⟨⟨"各级人民政府", .duty, "支持企业和个人投资建设奶源基地"⟩, ⟨"农业发展资金", .duty, "支持奶牛生产基地建设"⟩⟩
theorem rule_0256bb63654b_16 (a b : Evidence) :
    review check_0256bb63654b_16 a b =
      (interpret check_0256bb63654b_16.first.mode .yes, interpret check_0256bb63654b_16.second.mode .yes) ↔
      (a.applies check_0256bb63654b_16.first = .yes ∧ a.occurrence check_0256bb63654b_16.first = .yes) ∧
      (b.applies check_0256bb63654b_16.second = .yes ∧ b.occurrence check_0256bb63654b_16.second = .yes) :=
  review_iff check_0256bb63654b_16 a b
example : tests check_0256bb63654b_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十二条（节选）　所得款物，应当全部用于救灾，民政部门应当会同有关管理部门对整个活动实施监督。
同句分段核对义务与义务
-/
def check_7cfc5bd2fa3b_22 : Rule :=
  ⟨⟨"所得款物，", .duty, "全部用于救灾"⟩, ⟨"民政部门", .duty, "会同有关管理部门对整个活动实施监督"⟩⟩
theorem rule_7cfc5bd2fa3b_22 (a b : Evidence) :
    review check_7cfc5bd2fa3b_22 a b =
      (interpret check_7cfc5bd2fa3b_22.first.mode .yes, interpret check_7cfc5bd2fa3b_22.second.mode .yes) ↔
      (a.applies check_7cfc5bd2fa3b_22.first = .yes ∧ a.occurrence check_7cfc5bd2fa3b_22.first = .yes) ∧
      (b.applies check_7cfc5bd2fa3b_22.second = .yes ∧ b.occurrence check_7cfc5bd2fa3b_22.second = .yes) :=
  review_iff check_7cfc5bd2fa3b_22 a b
example : tests check_7cfc5bd2fa3b_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十三条（节选）　对重要的公益性捐赠活动，新闻单位应当及时、准确地报道，不得收费或变相收费。
同句分段核对义务与禁止
-/
def check_7cfc5bd2fa3b_23 : Rule :=
  ⟨⟨"对重要的公益性捐赠活动，新闻单位", .duty, "及时、准确地报道"⟩, ⟨"", .ban, "收费或变相收费"⟩⟩
theorem rule_7cfc5bd2fa3b_23 (a b : Evidence) :
    review check_7cfc5bd2fa3b_23 a b =
      (interpret check_7cfc5bd2fa3b_23.first.mode .yes, interpret check_7cfc5bd2fa3b_23.second.mode .yes) ↔
      (a.applies check_7cfc5bd2fa3b_23.first = .yes ∧ a.occurrence check_7cfc5bd2fa3b_23.first = .yes) ∧
      (b.applies check_7cfc5bd2fa3b_23.second = .yes ∧ b.occurrence check_7cfc5bd2fa3b_23.second = .yes) :=
  review_iff check_7cfc5bd2fa3b_23 a b
example : tests check_7cfc5bd2fa3b_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三十二条（节选）　审计机关有权就审计事项的有关问题向有关单位和个人进行调查，有权查询、核实被审计单位在金融机构的存款。
同句分段核对权利与权利
-/
def check_b8b5bce993c6_32 : Rule :=
  ⟨⟨"审计机关", .right, "就审计事项的有关问题向有关单位和个人进行调查"⟩, ⟨"", .right, "查询、核实被审计单位在金融机构的存款"⟩⟩
theorem rule_b8b5bce993c6_32 (a b : Evidence) :
    review check_b8b5bce993c6_32 a b =
      (interpret check_b8b5bce993c6_32.first.mode .yes, interpret check_b8b5bce993c6_32.second.mode .yes) ↔
      (a.applies check_b8b5bce993c6_32.first = .yes ∧ a.occurrence check_b8b5bce993c6_32.first = .yes) ∧
      (b.applies check_b8b5bce993c6_32.second = .yes ∧ b.occurrence check_b8b5bce993c6_32.second = .yes) :=
  review_iff check_b8b5bce993c6_32 a b
example : tests check_b8b5bce993c6_32 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十条（节选）　单独设立的民族中小学校以县级人民政府管理为主，县级人民政府教育行政部门和乡(镇)人民政府应当组织和督促少数民族适龄儿童、少年入学，居民委员会和村民委员会应当协助政府督促少数民族适龄儿童、少年入学。
同句分段核对义务与义务
-/
def check_a82d1d841bfd_10 : Rule :=
  ⟨⟨"单独设立的民族中小学校以县级人民政府管理为主，县级人民政府教育行政部门和乡(镇)人民政府", .duty, "组织和督促少数民族适龄儿童、少年入学"⟩, ⟨"居民委员会和村民委员会", .duty, "协助政府督促少数民族适龄儿童、少年入学"⟩⟩
theorem rule_a82d1d841bfd_10 (a b : Evidence) :
    review check_a82d1d841bfd_10 a b =
      (interpret check_a82d1d841bfd_10.first.mode .yes, interpret check_a82d1d841bfd_10.second.mode .yes) ↔
      (a.applies check_a82d1d841bfd_10.first = .yes ∧ a.occurrence check_a82d1d841bfd_10.first = .yes) ∧
      (b.applies check_a82d1d841bfd_10.second = .yes ∧ b.occurrence check_a82d1d841bfd_10.second = .yes) :=
  review_iff check_a82d1d841bfd_10 a b
example : tests check_a82d1d841bfd_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第十四条（节选）　一般价格鉴证项目，价格鉴证机构应当在收到委托书的当日作出是否受理的决定；复杂或者疑难的价格鉴证项目，价格鉴证机构应当自收到委托书之日起二日内作出是否受理的决定。
同句分段核对义务与义务
-/
def check_70c73e77f330_14 : Rule :=
  ⟨⟨"一般价格鉴证项目，价格鉴证机构", .duty, "在收到委托书的当日作出是否受理的决定"⟩, ⟨"复杂或者疑难的价格鉴证项目，价格鉴证机构", .duty, "自收到委托书之日起二日内作出是否受理的决定"⟩⟩
theorem rule_70c73e77f330_14 (a b : Evidence) :
    review check_70c73e77f330_14 a b =
      (interpret check_70c73e77f330_14.first.mode .yes, interpret check_70c73e77f330_14.second.mode .yes) ↔
      (a.applies check_70c73e77f330_14.first = .yes ∧ a.occurrence check_70c73e77f330_14.first = .yes) ∧
      (b.applies check_70c73e77f330_14.second = .yes ∧ b.occurrence check_70c73e77f330_14.second = .yes) :=
  review_iff check_70c73e77f330_14 a b
example : tests check_70c73e77f330_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二十四条（节选）　印制企业或个体工商户，必须按照与印制委托人约定的数量印制包装物，废次包装物应当集中进行销毁。
同句分段核对义务与义务
-/
def check_b37d833d52df_24 : Rule :=
  ⟨⟨"印制企业或个体工商户，", .duty, "按照与印制委托人约定的数量印制包装物"⟩, ⟨"废次包装物", .duty, "集中进行销毁"⟩⟩
theorem rule_b37d833d52df_24 (a b : Evidence) :
    review check_b37d833d52df_24 a b =
      (interpret check_b37d833d52df_24.first.mode .yes, interpret check_b37d833d52df_24.second.mode .yes) ↔
      (a.applies check_b37d833d52df_24.first = .yes ∧ a.occurrence check_b37d833d52df_24.first = .yes) ∧
      (b.applies check_b37d833d52df_24.second = .yes ∧ b.occurrence check_b37d833d52df_24.second = .yes) :=
  review_iff check_b37d833d52df_24 a b
example : tests check_b37d833d52df_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
