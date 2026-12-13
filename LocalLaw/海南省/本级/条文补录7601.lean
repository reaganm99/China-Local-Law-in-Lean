import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第十二条（节选）　海南热带雨林国家公园保护应当尊重自然、顺应自然、保护自然，
正向行为及其限定核对
-/
def check_498efbd5e64d_12 : Rule :=
  ⟨"海南热带雨林国家公园保护", .duty, none, "尊重", "自然、顺应自然、保护自然"⟩
theorem rule_498efbd5e64d_12 (e : Evidence) :
    review check_498efbd5e64d_12 e = .fulfilled ∨ review check_498efbd5e64d_12 e = .exercised ∨
      review check_498efbd5e64d_12 e = .prohibited ↔ occurred check_498efbd5e64d_12 e :=
  event_iff check_498efbd5e64d_12 e
example : tests check_498efbd5e64d_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第五条（节选）　生产者对其产品应当实行严格的质量检验制度，
正向行为及其限定核对
-/
def check_817c99c75cae_5 : Rule :=
  ⟨"生产者对其产品", .duty, none, "实行", "严格的质量检验制度"⟩
theorem rule_817c99c75cae_5 (e : Evidence) :
    review check_817c99c75cae_5 e = .fulfilled ∨ review check_817c99c75cae_5 e = .exercised ∨
      review check_817c99c75cae_5 e = .prohibited ↔ occurred check_817c99c75cae_5 e :=
  event_iff check_817c99c75cae_5 e
example : tests check_817c99c75cae_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第二十三条（节选）　海南省各市、县（区）、自治县人大常委会任免国家机关工作人员，可以结合实际情况参照执行。
可选行为及其限定核对
-/
def check_172da9795a45_23 : Rule :=
  ⟨"海南省各市、县（区）、自治县人大常委会任免国家机关工作人员，", .option, none, "结合", "实际情况参照执行"⟩
theorem rule_172da9795a45_23 (e : Evidence) :
    review check_172da9795a45_23 e = .fulfilled ∨ review check_172da9795a45_23 e = .exercised ∨
      review check_172da9795a45_23 e = .prohibited ↔ occurred check_172da9795a45_23 e :=
  event_iff check_172da9795a45_23 e
example : tests check_172da9795a45_23 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第十三条（节选）　担任省人民代表大会专门委员会或者常委会工作机构职务的常委会组成人员，应当遵守专门委员会或者工作机构的工作规则和制度，
正向行为及其限定核对
-/
def check_b046d4df3410_13 : Rule :=
  ⟨"担任省人民代表大会专门委员会或者常委会工作机构职务的常委会组成人员，", .duty, none, "遵守", "专门委员会或者工作机构的工作规则和制度"⟩
theorem rule_b046d4df3410_13 (e : Evidence) :
    review check_b046d4df3410_13 e = .fulfilled ∨ review check_b046d4df3410_13 e = .exercised ∨
      review check_b046d4df3410_13 e = .prohibited ↔ occurred check_b046d4df3410_13 e :=
  event_iff check_b046d4df3410_13 e
example : tests check_b046d4df3410_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十三条（节选）　省人大常委会组成人员应当做好接待省人大代表的来信来访工作，
正向行为及其限定核对
-/
def check_fcd7e591397f_13 : Rule :=
  ⟨"省人大常委会组成人员", .duty, none, "做好", "接待省人大代表的来信来访工作"⟩
theorem rule_fcd7e591397f_13 (e : Evidence) :
    review check_fcd7e591397f_13 e = .fulfilled ∨ review check_fcd7e591397f_13 e = .exercised ∨
      review check_fcd7e591397f_13 e = .prohibited ↔ occurred check_fcd7e591397f_13 e :=
  event_iff check_fcd7e591397f_13 e
example : tests check_fcd7e591397f_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十四条（节选）　公司高级管理人员不得作为职工董事、职工监事候选人。
禁止行为与对象同案核对
-/
def check_3d9a3046d31d_34 : Rule :=
  ⟨"公司高级管理人员", .ban, none, "作为", "职工董事、职工监事候选人"⟩
theorem rule_3d9a3046d31d_34 (e : Evidence) :
    review check_3d9a3046d31d_34 e = .fulfilled ∨ review check_3d9a3046d31d_34 e = .exercised ∨
      review check_3d9a3046d31d_34 e = .prohibited ↔ occurred check_3d9a3046d31d_34 e :=
  event_iff check_3d9a3046d31d_34 e
example : tests check_3d9a3046d31d_34 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第十三条（节选）　公路绿化植物不得遮挡公路标志，
禁止行为与对象同案核对
-/
def check_d41770e9370c_13 : Rule :=
  ⟨"公路绿化植物", .ban, none, "遮挡", "公路标志"⟩
theorem rule_d41770e9370c_13 (e : Evidence) :
    review check_d41770e9370c_13 e = .fulfilled ∨ review check_d41770e9370c_13 e = .exercised ∨
      review check_d41770e9370c_13 e = .prohibited ↔ occurred check_d41770e9370c_13 e :=
  event_iff check_d41770e9370c_13 e
example : tests check_d41770e9370c_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第十四条（节选）　推广农业机械应当尊重农业生产者的意愿，
正向行为及其限定核对
-/
def check_3f7d5215997a_14 : Rule :=
  ⟨"推广农业机械", .duty, none, "尊重", "农业生产者的意愿"⟩
theorem rule_3f7d5215997a_14 (e : Evidence) :
    review check_3f7d5215997a_14 e = .fulfilled ∨ review check_3f7d5215997a_14 e = .exercised ∨
      review check_3f7d5215997a_14 e = .prohibited ↔ occurred check_3f7d5215997a_14 e :=
  event_iff check_3f7d5215997a_14 e
example : tests check_3f7d5215997a_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第十九条（节选）　从事农业机械作业服务，应当执行国家或者本省制定的作业质量标准，
正向行为及其限定核对
-/
def check_3f7d5215997a_19 : Rule :=
  ⟨"从事农业机械作业服务，", .duty, none, "执行", "国家或者本省制定的作业质量标准"⟩
theorem rule_3f7d5215997a_19 (e : Evidence) :
    review check_3f7d5215997a_19 e = .fulfilled ∨ review check_3f7d5215997a_19 e = .exercised ∨
      review check_3f7d5215997a_19 e = .prohibited ↔ occurred check_3f7d5215997a_19 e :=
  event_iff check_3f7d5215997a_19 e
example : tests check_3f7d5215997a_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_f96c7ddec92d_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_f96c7ddec92d_4 (e : Evidence) :
    review check_f96c7ddec92d_4 e = .fulfilled ∨ review check_f96c7ddec92d_4 e = .exercised ∨
      review check_f96c7ddec92d_4 e = .prohibited ↔ occurred check_f96c7ddec92d_4 e :=
  event_iff check_f96c7ddec92d_4 e
example : tests check_f96c7ddec92d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_f96c7ddec92d_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_f96c7ddec92d_5 (e : Evidence) :
    review check_f96c7ddec92d_5 e = .fulfilled ∨ review check_f96c7ddec92d_5 e = .exercised ∨
      review check_f96c7ddec92d_5 e = .prohibited ↔ occurred check_f96c7ddec92d_5 e :=
  event_iff check_f96c7ddec92d_5 e
example : tests check_f96c7ddec92d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十一条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_f96c7ddec92d_71 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_f96c7ddec92d_71 (e : Evidence) :
    review check_f96c7ddec92d_71 e = .fulfilled ∨ review check_f96c7ddec92d_71 e = .exercised ∨
      review check_f96c7ddec92d_71 e = .prohibited ↔ occurred check_f96c7ddec92d_71 e :=
  event_iff check_f96c7ddec92d_71 e
example : tests check_f96c7ddec92d_71 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第三条（节选）　华侨捐赠应当贯彻自愿和无偿的原则，
正向行为及其限定核对
-/
def check_cd9f468901c0_3 : Rule :=
  ⟨"华侨捐赠", .duty, none, "贯彻", "自愿和无偿的原则"⟩
theorem rule_cd9f468901c0_3 (e : Evidence) :
    review check_cd9f468901c0_3 e = .fulfilled ∨ review check_cd9f468901c0_3 e = .exercised ∨
      review check_cd9f468901c0_3 e = .prohibited ↔ occurred check_cd9f468901c0_3 e :=
  event_iff check_cd9f468901c0_3 e
example : tests check_cd9f468901c0_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第六条（节选）　各级归国华侨联合会应当宣传贯彻侨务法律法规和政策，
正向行为及其限定核对
-/
def check_ce186ae79d0c_6 : Rule :=
  ⟨"各级归国华侨联合会", .duty, none, "宣传", "贯彻侨务法律法规和政策"⟩
theorem rule_ce186ae79d0c_6 (e : Evidence) :
    review check_ce186ae79d0c_6 e = .fulfilled ∨ review check_ce186ae79d0c_6 e = .exercised ∨
      review check_ce186ae79d0c_6 e = .prohibited ↔ occurred check_ce186ae79d0c_6 e :=
  event_iff check_ce186ae79d0c_6 e
example : tests check_ce186ae79d0c_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第二十九条（节选）　华侨投资企业可以依法参加政府采购，
可选行为及其限定核对
-/
def check_ce186ae79d0c_29 : Rule :=
  ⟨"华侨投资企业", .option, (some "依法"), "参加", "政府采购"⟩
theorem rule_ce186ae79d0c_29 (e : Evidence) :
    review check_ce186ae79d0c_29 e = .fulfilled ∨ review check_ce186ae79d0c_29 e = .exercised ∨
      review check_ce186ae79d0c_29 e = .prohibited ↔ occurred check_ce186ae79d0c_29 e :=
  event_iff check_ce186ae79d0c_29 e
example : tests check_ce186ae79d0c_29 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第四十条（节选）　本省赴香港、澳门特别行政区定居人员在本省的合法权益保护，可以参照适用本条例。
可选行为及其限定核对
-/
def check_ce186ae79d0c_40 : Rule :=
  ⟨"本省赴香港、澳门特别行政区定居人员在本省的合法权益保护，", .option, none, "参照", "适用本条例"⟩
theorem rule_ce186ae79d0c_40 (e : Evidence) :
    review check_ce186ae79d0c_40 e = .fulfilled ∨ review check_ce186ae79d0c_40 e = .exercised ∨
      review check_ce186ae79d0c_40 e = .prohibited ↔ occurred check_ce186ae79d0c_40 e :=
  event_iff check_ce186ae79d0c_40 e
example : tests check_ce186ae79d0c_40 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第十四条（节选）　流域内的垃圾处理场、畜禽养殖场、屠宰场以及畜禽产品加工厂（场）等场所，应当设置废弃物的储存设施或者场所，
正向行为及其限定核对
-/
def check_85a1932dad39_14 : Rule :=
  ⟨"流域内的垃圾处理场、畜禽养殖场、屠宰场以及畜禽产品加工厂（场）等场所，", .duty, none, "设置", "废弃物的储存设施或者场所"⟩
theorem rule_85a1932dad39_14 (e : Evidence) :
    review check_85a1932dad39_14 e = .fulfilled ∨ review check_85a1932dad39_14 e = .exercised ∨
      review check_85a1932dad39_14 e = .prohibited ↔ occurred check_85a1932dad39_14 e :=
  event_iff check_85a1932dad39_14 e
example : tests check_85a1932dad39_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二十四条（节选）　国家安全机关应当严格执行内部监督和安全审查制度，
正向行为及其限定核对
-/
def check_6023e6f6b01e_24 : Rule :=
  ⟨"国家安全机关", .duty, (some "严格"), "执行", "内部监督和安全审查制度"⟩
theorem rule_6023e6f6b01e_24 (e : Evidence) :
    review check_6023e6f6b01e_24 e = .fulfilled ∨ review check_6023e6f6b01e_24 e = .exercised ∨
      review check_6023e6f6b01e_24 e = .prohibited ↔ occurred check_6023e6f6b01e_24 e :=
  event_iff check_6023e6f6b01e_24 e
example : tests check_6023e6f6b01e_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第十二条（节选）　具备条件的现有住宅小区的二次供水设施应当纳入老城区改造范围，
正向行为及其限定核对
-/
def check_f50b929bac03_12 : Rule :=
  ⟨"具备条件的现有住宅小区的二次供水设施", .duty, none, "纳入", "老城区改造范围"⟩
theorem rule_f50b929bac03_12 (e : Evidence) :
    review check_f50b929bac03_12 e = .fulfilled ∨ review check_f50b929bac03_12 e = .exercised ∨
      review check_f50b929bac03_12 e = .prohibited ↔ occurred check_f50b929bac03_12 e :=
  event_iff check_f50b929bac03_12 e
example : tests check_f50b929bac03_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第十二条（节选）　在城市道路及其他公共场所设置的交通、通讯、邮政、电力、互联网、有线电视、市政公用、环境卫生等各类设施和雕塑、街景艺术品，应当保持安全、整洁、完好，
正向行为及其限定核对
-/
def check_062b51c15ee9_12 : Rule :=
  ⟨"在城市道路及其他公共场所设置的交通、通讯、邮政、电力、互联网、有线电视、市政公用、环境卫生等各类设施和雕塑、街景艺术品，", .duty, none, "保持", "安全、整洁、完好"⟩
theorem rule_062b51c15ee9_12 (e : Evidence) :
    review check_062b51c15ee9_12 e = .fulfilled ∨ review check_062b51c15ee9_12 e = .exercised ∨
      review check_062b51c15ee9_12 e = .prohibited ↔ occurred check_062b51c15ee9_12 e :=
  event_iff check_062b51c15ee9_12 e
example : tests check_062b51c15ee9_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第三十条（节选）　新建的公共厕所应当符合国家标准，
正向行为及其限定核对
-/
def check_062b51c15ee9_30 : Rule :=
  ⟨"新建的公共厕所", .duty, none, "符合", "国家标准"⟩
theorem rule_062b51c15ee9_30 (e : Evidence) :
    review check_062b51c15ee9_30 e = .fulfilled ∨ review check_062b51c15ee9_30 e = .exercised ∨
      review check_062b51c15ee9_30 e = .prohibited ↔ occurred check_062b51c15ee9_30 e :=
  event_iff check_062b51c15ee9_30 e
example : tests check_062b51c15ee9_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第四条（节选）　市政设施必须实行统一规划、配套建设、适度超前和建设、养护、管理并重的原则。
正向行为及其限定核对
-/
def check_814bb514de71_4 : Rule :=
  ⟨"市政设施", .duty, none, "实行", "统一规划、配套建设、适度超前和建设、养护、管理并重的原则"⟩
theorem rule_814bb514de71_4 (e : Evidence) :
    review check_814bb514de71_4 e = .fulfilled ∨ review check_814bb514de71_4 e = .exercised ∨
      review check_814bb514de71_4 e = .prohibited ↔ occurred check_814bb514de71_4 e :=
  event_iff check_814bb514de71_4 e
example : tests check_814bb514de71_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十一条（节选）　从事城镇园林绿化工程设计、监理的单位，应当依法取得相应的资质，
正向行为及其限定核对
-/
def check_aeadc4615c3a_21 : Rule :=
  ⟨"从事城镇园林绿化工程设计、监理的单位，", .duty, (some "依法"), "取得", "相应的资质"⟩
theorem rule_aeadc4615c3a_21 (e : Evidence) :
    review check_aeadc4615c3a_21 e = .fulfilled ∨ review check_aeadc4615c3a_21 e = .exercised ∨
      review check_aeadc4615c3a_21 e = .prohibited ↔ occurred check_aeadc4615c3a_21 e :=
  event_iff check_aeadc4615c3a_21 e
example : tests check_aeadc4615c3a_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第十条（节选）　本省信仰伊斯兰教的公民前往国外朝觐，由省伊斯兰教协会协助中国伊斯兰教协会组织进行，其他任何组织或者个人不得组织朝觐活动。
禁止行为与对象同案核对
-/
def check_01f12d90b26e_10 : Rule :=
  ⟨"本省信仰伊斯兰教的公民前往国外朝觐，由省伊斯兰教协会协助中国伊斯兰教协会组织进行，其他任何组织或者个人", .ban, none, "组织", "朝觐活动"⟩
theorem rule_01f12d90b26e_10 (e : Evidence) :
    review check_01f12d90b26e_10 e = .fulfilled ∨ review check_01f12d90b26e_10 e = .exercised ∨
      review check_01f12d90b26e_10 e = .prohibited ↔ occurred check_01f12d90b26e_10 e :=
  event_iff check_01f12d90b26e_10 e
example : tests check_01f12d90b26e_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第十一条（节选）　人民调解员应当具备《中华人民共和国人民调解法》规定的任职条件。
正向行为及其限定核对
-/
def check_78e0ec4873ab_11 : Rule :=
  ⟨"人民调解员", .duty, none, "具备", "《中华人民共和国人民调解法》规定的任职条件"⟩
theorem rule_78e0ec4873ab_11 (e : Evidence) :
    review check_78e0ec4873ab_11 e = .fulfilled ∨ review check_78e0ec4873ab_11 e = .exercised ∨
      review check_78e0ec4873ab_11 e = .prohibited ↔ occurred check_78e0ec4873ab_11 e :=
  event_iff check_78e0ec4873ab_11 e
example : tests check_78e0ec4873ab_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第二条（节选）　国家所有依法由农民集体使用的土地应当取得国有土地使用权证书。
正向行为及其限定核对
-/
def check_12f4262db827_2 : Rule :=
  ⟨"国家所有依法由农民集体使用的土地", .duty, none, "取得", "国有土地使用权证书"⟩
theorem rule_12f4262db827_2 (e : Evidence) :
    review check_12f4262db827_2 e = .fulfilled ∨ review check_12f4262db827_2 e = .exercised ∨
      review check_12f4262db827_2 e = .prohibited ↔ occurred check_12f4262db827_2 e :=
  event_iff check_12f4262db827_2 e
example : tests check_12f4262db827_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十三条（节选）　广告用字不得使用错别字、繁体字和已经废止的异体字、简化字，
禁止行为与对象同案核对
-/
def check_93a2bf78f879_13 : Rule :=
  ⟨"广告用字", .ban, none, "使用", "错别字、繁体字和已经废止的异体字、简化字"⟩
theorem rule_93a2bf78f879_13 (e : Evidence) :
    review check_93a2bf78f879_13 e = .fulfilled ∨ review check_93a2bf78f879_13 e = .exercised ∨
      review check_93a2bf78f879_13 e = .prohibited ↔ occurred check_93a2bf78f879_13 e :=
  event_iff check_93a2bf78f879_13 e
example : tests check_93a2bf78f879_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第六条（节选）　父母或者其他监护人应当承担对未成年人实施家庭教育的主体责任，
正向行为及其限定核对
-/
def check_99cf8c9b3150_6 : Rule :=
  ⟨"父母或者其他监护人", .duty, none, "承担", "对未成年人实施家庭教育的主体责任"⟩
theorem rule_99cf8c9b3150_6 (e : Evidence) :
    review check_99cf8c9b3150_6 e = .fulfilled ∨ review check_99cf8c9b3150_6 e = .exercised ∨
      review check_99cf8c9b3150_6 e = .prohibited ↔ occurred check_99cf8c9b3150_6 e :=
  event_iff check_99cf8c9b3150_6 e
example : tests check_99cf8c9b3150_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第九条（节选）　职工人数不足二百人的企业、事业单位、社会组织的工会，可以配备专职或者兼职工会工作人员。
可选行为及其限定核对
-/
def check_b30070b3e33a_9 : Rule :=
  ⟨"职工人数不足二百人的企业、事业单位、社会组织的工会，", .option, none, "配备", "专职或者兼职工会工作人员"⟩
theorem rule_b30070b3e33a_9 (e : Evidence) :
    review check_b30070b3e33a_9 e = .fulfilled ∨ review check_b30070b3e33a_9 e = .exercised ∨
      review check_b30070b3e33a_9 e = .prohibited ↔ occurred check_b30070b3e33a_9 e :=
  event_iff check_b30070b3e33a_9 e
example : tests check_b30070b3e33a_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第四十七条（节选）　本省国有企业采购可以参照适用本办法。
可选行为及其限定核对
-/
def check_fcd4a79e07d1_47 : Rule :=
  ⟨"本省国有企业采购", .option, none, "参照", "适用本办法"⟩
theorem rule_fcd4a79e07d1_47 (e : Evidence) :
    review check_fcd4a79e07d1_47 e = .fulfilled ∨ review check_fcd4a79e07d1_47 e = .exercised ∨
      review check_fcd4a79e07d1_47 e = .prohibited ↔ occurred check_fcd4a79e07d1_47 e :=
  event_iff check_fcd4a79e07d1_47 e
example : tests check_fcd4a79e07d1_47 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十一条（节选）　各级人民政府及有关部门、各级各类学校和其他教育机构，应当保障退休、退职教师享受国家和地方规定的待遇。
正向行为及其限定核对
-/
def check_bc78baa2e6bb_21 : Rule :=
  ⟨"各级人民政府及有关部门、各级各类学校和其他教育机构，", .duty, none, "保障", "退休、退职教师享受国家和地方规定的待遇"⟩
theorem rule_bc78baa2e6bb_21 (e : Evidence) :
    review check_bc78baa2e6bb_21 e = .fulfilled ∨ review check_bc78baa2e6bb_21 e = .exercised ∨
      review check_bc78baa2e6bb_21 e = .prohibited ↔ occurred check_bc78baa2e6bb_21 e :=
  event_iff check_bc78baa2e6bb_21 e
example : tests check_bc78baa2e6bb_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十三条（节选）　教育、人力资源和社会保障等行政部门应当保障民办学校教师在职务评聘、教龄和工龄计算、业务培训、表彰奖励、科研立项和课题申报、职业技能鉴定、社会活动等方面，
正向行为及其限定核对
-/
def check_bc78baa2e6bb_23 : Rule :=
  ⟨"教育、人力资源和社会保障等行政部门", .duty, none, "保障", "民办学校教师在职务评聘、教龄和工龄计算、业务培训、表彰奖励、科研立项和课题申报、职业技能鉴定、社会活动等方面"⟩
theorem rule_bc78baa2e6bb_23 (e : Evidence) :
    review check_bc78baa2e6bb_23 e = .fulfilled ∨ review check_bc78baa2e6bb_23 e = .exercised ∨
      review check_bc78baa2e6bb_23 e = .prohibited ↔ occurred check_bc78baa2e6bb_23 e :=
  event_iff check_bc78baa2e6bb_23 e
example : tests check_bc78baa2e6bb_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第十七条（节选）　在已经按照水土保持方案报告书完成场地平整的区域内，开办涉及土石方开挖、填筑或者堆放、排弃等生产建设项目，可以填写水土保持登记表，
可选行为及其限定核对
-/
def check_1a0fea2e80a9_17 : Rule :=
  ⟨"在已经按照水土保持方案报告书完成场地平整的区域内，开办涉及土石方开挖、填筑或者堆放、排弃等生产建设项目，", .option, none, "填写", "水土保持登记表"⟩
theorem rule_1a0fea2e80a9_17 (e : Evidence) :
    review check_1a0fea2e80a9_17 e = .fulfilled ∨ review check_1a0fea2e80a9_17 e = .exercised ∨
      review check_1a0fea2e80a9_17 e = .prohibited ↔ occurred check_1a0fea2e80a9_17 e :=
  event_iff check_1a0fea2e80a9_17 e
example : tests check_1a0fea2e80a9_17 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第七条（节选）　经营者应当自觉履行《中华人民共和国消费者权益保护法》和其他法律、法规以及本办法规定的各项义务。
正向行为及其限定核对
-/
def check_f748abf5ed92_7 : Rule :=
  ⟨"经营者", .duty, (some "自觉"), "履行", "《中华人民共和国消费者权益保护法》和其他法律、法规以及本办法规定的各项义务"⟩
theorem rule_f748abf5ed92_7 (e : Evidence) :
    review check_f748abf5ed92_7 e = .fulfilled ∨ review check_f748abf5ed92_7 e = .exercised ∨
      review check_f748abf5ed92_7 e = .prohibited ↔ occurred check_f748abf5ed92_7 e :=
  event_iff check_f748abf5ed92_7 e
example : tests check_f748abf5ed92_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第九条（节选）　经营者从事服务行业的，应当具备相应的技术、设备等条件，
正向行为及其限定核对
-/
def check_f748abf5ed92_9 : Rule :=
  ⟨"经营者从事服务行业的，", .duty, none, "具备", "相应的技术、设备等条件"⟩
theorem rule_f748abf5ed92_9 (e : Evidence) :
    review check_f748abf5ed92_9 e = .fulfilled ∨ review check_f748abf5ed92_9 e = .exercised ∨
      review check_f748abf5ed92_9 e = .prohibited ↔ occurred check_f748abf5ed92_9 e :=
  event_iff check_f748abf5ed92_9 e
example : tests check_f748abf5ed92_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第八条（节选）　职业教育应当适应当地经济发展和社会进步的需要，
正向行为及其限定核对
-/
def check_467d15cffff0_8 : Rule :=
  ⟨"职业教育", .duty, none, "适应", "当地经济发展和社会进步的需要"⟩
theorem rule_467d15cffff0_8 (e : Evidence) :
    review check_467d15cffff0_8 e = .fulfilled ∨ review check_467d15cffff0_8 e = .exercised ∨
      review check_467d15cffff0_8 e = .prohibited ↔ occurred check_467d15cffff0_8 e :=
  event_iff check_467d15cffff0_8 e
example : tests check_467d15cffff0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第三十九条（节选）　机动车载物应当符合核定的载质量，
正向行为及其限定核对
-/
def check_e83476478a4d_39 : Rule :=
  ⟨"机动车载物", .duty, none, "符合", "核定的载质量"⟩
theorem rule_e83476478a4d_39 (e : Evidence) :
    review check_e83476478a4d_39 e = .fulfilled ∨ review check_e83476478a4d_39 e = .exercised ∨
      review check_e83476478a4d_39 e = .prohibited ↔ occurred check_e83476478a4d_39 e :=
  event_iff check_e83476478a4d_39 e
example : tests check_e83476478a4d_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十三条（节选）　审计机关履行职责所需经费，应当列入财政预算，
正向行为及其限定核对
-/
def check_c1ad6430e66b_13 : Rule :=
  ⟨"审计机关履行职责所需经费，", .duty, none, "列入", "财政预算"⟩
theorem rule_c1ad6430e66b_13 (e : Evidence) :
    review check_c1ad6430e66b_13 e = .fulfilled ∨ review check_c1ad6430e66b_13 e = .exercised ∨
      review check_c1ad6430e66b_13 e = .prohibited ↔ occurred check_c1ad6430e66b_13 e :=
  event_iff check_c1ad6430e66b_13 e
example : tests check_c1ad6430e66b_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三条（节选）　无线电监督管理应当实行集中领导、统一规划，
正向行为及其限定核对
-/
def check_f42452526143_3 : Rule :=
  ⟨"无线电监督管理", .duty, none, "实行", "集中领导、统一规划"⟩
theorem rule_f42452526143_3 (e : Evidence) :
    review check_f42452526143_3 e = .fulfilled ∨ review check_f42452526143_3 e = .exercised ∨
      review check_f42452526143_3 e = .prohibited ↔ occurred check_f42452526143_3 e :=
  event_iff check_f42452526143_3 e
example : tests check_f42452526143_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第十七条（节选）　机场、火车站、长途汽车站、客运码头、图书馆、博物馆等公共服务场所应当提供轮椅等无障碍设备，
正向行为及其限定核对
-/
def check_a5a87b670d7f_17 : Rule :=
  ⟨"机场、火车站、长途汽车站、客运码头、图书馆、博物馆等公共服务场所", .duty, none, "提供", "轮椅等无障碍设备"⟩
theorem rule_a5a87b670d7f_17 (e : Evidence) :
    review check_a5a87b670d7f_17 e = .fulfilled ∨ review check_a5a87b670d7f_17 e = .exercised ∨
      review check_a5a87b670d7f_17 e = .prohibited ↔ occurred check_a5a87b670d7f_17 e :=
  event_iff check_a5a87b670d7f_17 e
example : tests check_a5a87b670d7f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第十一条（节选）　在本省行政区域内行驶的机动车，应当符合本省执行的国家机动车大气污染物排放标准中相应阶段排放限值。
正向行为及其限定核对
-/
def check_020c32d3a2f5_11 : Rule :=
  ⟨"在本省行政区域内行驶的机动车，", .duty, none, "符合", "本省执行的国家机动车大气污染物排放标准中相应阶段排放限值"⟩
theorem rule_020c32d3a2f5_11 (e : Evidence) :
    review check_020c32d3a2f5_11 e = .fulfilled ∨ review check_020c32d3a2f5_11 e = .exercised ∨
      review check_020c32d3a2f5_11 e = .prohibited ↔ occurred check_020c32d3a2f5_11 e :=
  event_iff check_020c32d3a2f5_11 e
example : tests check_020c32d3a2f5_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十六条（节选）　松涛水库周边有关市、县、自治县人民政府所在城镇应当建设城镇生活污水处理厂，
正向行为及其限定核对
-/
def check_112288aac7f6_26 : Rule :=
  ⟨"松涛水库周边有关市、县、自治县人民政府所在城镇", .duty, none, "建设", "城镇生活污水处理厂"⟩
theorem rule_112288aac7f6_26 (e : Evidence) :
    review check_112288aac7f6_26 e = .fulfilled ∨ review check_112288aac7f6_26 e = .exercised ∨
      review check_112288aac7f6_26 e = .prohibited ↔ occurred check_112288aac7f6_26 e :=
  event_iff check_112288aac7f6_26 e
example : tests check_112288aac7f6_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第二十六条（节选）　通过信息网络销售林木种子的，电子商务经营者应当依法取得林木种子生产经营许可证，
正向行为及其限定核对
-/
def check_b74b4ce88ee8_26 : Rule :=
  ⟨"通过信息网络销售林木种子的，电子商务经营者", .duty, (some "依法"), "取得", "林木种子生产经营许可证"⟩
theorem rule_b74b4ce88ee8_26 (e : Evidence) :
    review check_b74b4ce88ee8_26 e = .fulfilled ∨ review check_b74b4ce88ee8_26 e = .exercised ∨
      review check_b74b4ce88ee8_26 e = .prohibited ↔ occurred check_b74b4ce88ee8_26 e :=
  event_iff check_b74b4ce88ee8_26 e
example : tests check_b74b4ce88ee8_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第三条（节选）　实施林长制应当遵循生态优先、保护为主，
正向行为及其限定核对
-/
def check_6da3d22aaf0e_3 : Rule :=
  ⟨"实施林长制", .duty, none, "遵循", "生态优先、保护为主"⟩
theorem rule_6da3d22aaf0e_3 (e : Evidence) :
    review check_6da3d22aaf0e_3 e = .fulfilled ∨ review check_6da3d22aaf0e_3 e = .exercised ∨
      review check_6da3d22aaf0e_3 e = .prohibited ↔ occurred check_6da3d22aaf0e_3 e :=
  event_iff check_6da3d22aaf0e_3 e
example : tests check_6da3d22aaf0e_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第二十条（节选）　各级人民政府对向国家捐赠重要档案、珍贵档案或者在档案工作中成绩显著的单位与个人应当给予表彰、奖励。
正向行为及其限定核对
-/
def check_68bc4ca3ed03_20 : Rule :=
  ⟨"各级人民政府对向国家捐赠重要档案、珍贵档案或者在档案工作中成绩显著的单位与个人", .duty, none, "给予", "表彰、奖励"⟩
theorem rule_68bc4ca3ed03_20 (e : Evidence) :
    review check_68bc4ca3ed03_20 e = .fulfilled ∨ review check_68bc4ca3ed03_20 e = .exercised ∨
      review check_68bc4ca3ed03_20 e = .prohibited ↔ occurred check_68bc4ca3ed03_20 e :=
  event_iff check_68bc4ca3ed03_20 e
example : tests check_68bc4ca3ed03_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第十二条（节选）　建筑物内的电信管线、配线设施和广播电视传输网络设施以及建设项目用地范围内的通信管道，应当纳入建设项目的设计文件，
正向行为及其限定核对
-/
def check_9cae984094d0_12 : Rule :=
  ⟨"建筑物内的电信管线、配线设施和广播电视传输网络设施以及建设项目用地范围内的通信管道，", .duty, none, "纳入", "建设项目的设计文件"⟩
theorem rule_9cae984094d0_12 (e : Evidence) :
    review check_9cae984094d0_12 e = .fulfilled ∨ review check_9cae984094d0_12 e = .exercised ∨
      review check_9cae984094d0_12 e = .prohibited ↔ occurred check_9cae984094d0_12 e :=
  event_iff check_9cae984094d0_12 e
example : tests check_9cae984094d0_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第十八条（节选）　用户应当采取必要措施防止危害或者影响电网安全运行的事件发生。
正向行为及其限定核对
-/
def check_b939f600d908_18 : Rule :=
  ⟨"用户", .duty, none, "采取", "必要措施防止危害或者影响电网安全运行的事件发生"⟩
theorem rule_b939f600d908_18 (e : Evidence) :
    review check_b939f600d908_18 e = .fulfilled ∨ review check_b939f600d908_18 e = .exercised ∨
      review check_b939f600d908_18 e = .prohibited ↔ occurred check_b939f600d908_18 e :=
  event_iff check_b939f600d908_18 e
example : tests check_b939f600d908_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十条（节选）　科协可以接受国家机关或者有关单位的委托，
可选行为及其限定核对
-/
def check_6ad3129aa173_10 : Rule :=
  ⟨"科协", .option, none, "接受", "国家机关或者有关单位的委托"⟩
theorem rule_6ad3129aa173_10 (e : Evidence) :
    review check_6ad3129aa173_10 e = .fulfilled ∨ review check_6ad3129aa173_10 e = .exercised ∨
      review check_6ad3129aa173_10 e = .prohibited ↔ occurred check_6ad3129aa173_10 e :=
  event_iff check_6ad3129aa173_10 e
example : tests check_6ad3129aa173_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当宣传红十字法律、法规，
正向行为及其限定核对
-/
def check_71b23470f524_7 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", .duty, none, "宣传", "红十字法律、法规"⟩
theorem rule_71b23470f524_7 (e : Evidence) :
    review check_71b23470f524_7 e = .fulfilled ∨ review check_71b23470f524_7 e = .exercised ∨
      review check_71b23470f524_7 e = .prohibited ↔ occurred check_71b23470f524_7 e :=
  event_iff check_71b23470f524_7 e
example : tests check_71b23470f524_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第七条（节选）　省和红树林资源所在地市、县、自治县人民政府应当加强红树林资源的产权管理，
正向行为及其限定核对
-/
def check_81c924884f23_7 : Rule :=
  ⟨"省和红树林资源所在地市、县、自治县人民政府", .duty, none, "加强", "红树林资源的产权管理"⟩
theorem rule_81c924884f23_7 (e : Evidence) :
    review check_81c924884f23_7 e = .fulfilled ∨ review check_81c924884f23_7 e = .exercised ∨
      review check_81c924884f23_7 e = .prohibited ↔ occurred check_81c924884f23_7 e :=
  event_iff check_81c924884f23_7 e
example : tests check_81c924884f23_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第九条（节选）　任何单位和个人都应当依法履行节能义务，
正向行为及其限定核对
-/
def check_2eb23fab9946_9 : Rule :=
  ⟨"任何单位和个人都", .duty, (some "依法"), "履行", "节能义务"⟩
theorem rule_2eb23fab9946_9 (e : Evidence) :
    review check_2eb23fab9946_9 e = .fulfilled ∨ review check_2eb23fab9946_9 e = .exercised ∨
      review check_2eb23fab9946_9 e = .prohibited ↔ occurred check_2eb23fab9946_9 e :=
  event_iff check_2eb23fab9946_9 e
example : tests check_2eb23fab9946_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第二十八条（节选）　经双方协商代表协商一致形成的集体合同草案，应当提交职工大会或者职工代表大会讨论。
正向行为及其限定核对
-/
def check_c4ae13643224_28 : Rule :=
  ⟨"经双方协商代表协商一致形成的集体合同草案，", .duty, none, "提交", "职工大会或者职工代表大会讨论"⟩
theorem rule_c4ae13643224_28 (e : Evidence) :
    review check_c4ae13643224_28 e = .fulfilled ∨ review check_c4ae13643224_28 e = .exercised ∨
      review check_c4ae13643224_28 e = .prohibited ↔ occurred check_c4ae13643224_28 e :=
  event_iff check_c4ae13643224_28 e
example : tests check_c4ae13643224_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第四十六条（节选）　造成饮用水水源污染事故的单位和个人，应当承担治理责任；
正向行为及其限定核对
-/
def check_b5843ebd5bd0_46 : Rule :=
  ⟨"造成饮用水水源污染事故的单位和个人，", .duty, none, "承担", "治理责任"⟩
theorem rule_b5843ebd5bd0_46 (e : Evidence) :
    review check_b5843ebd5bd0_46 e = .fulfilled ∨ review check_b5843ebd5bd0_46 e = .exercised ∨
      review check_b5843ebd5bd0_46 e = .prohibited ↔ occurred check_b5843ebd5bd0_46 e :=
  event_iff check_b5843ebd5bd0_46 e
example : tests check_b5843ebd5bd0_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
