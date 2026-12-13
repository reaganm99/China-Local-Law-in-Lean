import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二十条（节选）　来电人应当自觉维护市民服务热线正常工作秩序，
正向行为及其限定核对
-/
def check_55188a4fd589_20 : Rule :=
  ⟨"来电人", .duty, (some "自觉"), "维护", "市民服务热线正常工作秩序"⟩
theorem rule_55188a4fd589_20 (e : Evidence) :
    review check_55188a4fd589_20 e = .fulfilled ∨ review check_55188a4fd589_20 e = .exercised ∨
      review check_55188a4fd589_20 e = .prohibited ↔ occurred check_55188a4fd589_20 e :=
  event_iff check_55188a4fd589_20 e
example : tests check_55188a4fd589_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第四十七条（节选）　集体合同草案应当提交职工代表大会或者职工大会讨论通过。
正向行为及其限定核对
-/
def check_441b8cf717e2_47 : Rule :=
  ⟨"集体合同草案", .duty, none, "提交", "职工代表大会或者职工大会讨论通过"⟩
theorem rule_441b8cf717e2_47 (e : Evidence) :
    review check_441b8cf717e2_47 e = .fulfilled ∨ review check_441b8cf717e2_47 e = .exercised ∨
      review check_441b8cf717e2_47 e = .prohibited ↔ occurred check_441b8cf717e2_47 e :=
  event_iff check_441b8cf717e2_47 e
example : tests check_441b8cf717e2_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十八条（节选）　办理政务服务事项应当实行当场办结、一次办结、限时办结，
正向行为及其限定核对
-/
def check_3f81740941e3_28 : Rule :=
  ⟨"办理政务服务事项", .duty, none, "实行", "当场办结、一次办结、限时办结"⟩
theorem rule_3f81740941e3_28 (e : Evidence) :
    review check_3f81740941e3_28 e = .fulfilled ∨ review check_3f81740941e3_28 e = .exercised ∨
      review check_3f81740941e3_28 e = .prohibited ↔ occurred check_3f81740941e3_28 e :=
  event_iff check_3f81740941e3_28 e
example : tests check_3f81740941e3_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第六条（节选）　各级人民政府对维护老年人合法权益和敬老、养老成绩显著的组织、家庭或者个人应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_a7c6648bb08a_6 : Rule :=
  ⟨"各级人民政府对维护老年人合法权益和敬老、养老成绩显著的组织、家庭或者个人", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_a7c6648bb08a_6 (e : Evidence) :
    review check_a7c6648bb08a_6 e = .fulfilled ∨ review check_a7c6648bb08a_6 e = .exercised ∨
      review check_a7c6648bb08a_6 e = .prohibited ↔ occurred check_a7c6648bb08a_6 e :=
  event_iff check_a7c6648bb08a_6 e
example : tests check_a7c6648bb08a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第三十二条（节选）　侵害老年人合法权益造成财产或者其他损害的侵权人，应当依法承担赔偿责任。
正向行为及其限定核对
-/
def check_a7c6648bb08a_32 : Rule :=
  ⟨"侵害老年人合法权益造成财产或者其他损害的侵权人，", .duty, (some "依法"), "承担", "赔偿责任"⟩
theorem rule_a7c6648bb08a_32 (e : Evidence) :
    review check_a7c6648bb08a_32 e = .fulfilled ∨ review check_a7c6648bb08a_32 e = .exercised ∨
      review check_a7c6648bb08a_32 e = .prohibited ↔ occurred check_a7c6648bb08a_32 e :=
  event_iff check_a7c6648bb08a_32 e
example : tests check_a7c6648bb08a_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第十四条（节选）　学校对兼职教师应当给予合理的报酬。
正向行为及其限定核对
-/
def check_90ac9de26bfd_14 : Rule :=
  ⟨"学校对兼职教师", .duty, none, "给予", "合理的报酬"⟩
theorem rule_90ac9de26bfd_14 (e : Evidence) :
    review check_90ac9de26bfd_14 e = .fulfilled ∨ review check_90ac9de26bfd_14 e = .exercised ∨
      review check_90ac9de26bfd_14 e = .prohibited ↔ occurred check_90ac9de26bfd_14 e :=
  event_iff check_90ac9de26bfd_14 e
example : tests check_90ac9de26bfd_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十四条（节选）　历史文化名城、名镇、名村和历史文化街区、传统风貌区的利用，应当保护优先、适度利用，
正向行为及其限定核对
-/
def check_bf198918c95b_44 : Rule :=
  ⟨"历史文化名城、名镇、名村和历史文化街区、传统风貌区的利用，", .duty, none, "保护", "优先、适度利用"⟩
theorem rule_bf198918c95b_44 (e : Evidence) :
    review check_bf198918c95b_44 e = .fulfilled ∨ review check_bf198918c95b_44 e = .exercised ∨
      review check_bf198918c95b_44 e = .prohibited ↔ occurred check_bf198918c95b_44 e :=
  event_iff check_bf198918c95b_44 e
example : tests check_bf198918c95b_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二十一条（节选）　在泉水补给区保护范围内，应当保护植被、涵养水源，
正向行为及其限定核对
-/
def check_c423a8a4710f_21 : Rule :=
  ⟨"在泉水补给区保护范围内，", .duty, none, "保护", "植被、涵养水源"⟩
theorem rule_c423a8a4710f_21 (e : Evidence) :
    review check_c423a8a4710f_21 e = .fulfilled ∨ review check_c423a8a4710f_21 e = .exercised ∨
      review check_c423a8a4710f_21 e = .prohibited ↔ occurred check_c423a8a4710f_21 e :=
  event_iff check_c423a8a4710f_21 e
example : tests check_c423a8a4710f_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第三十四条（节选）　有关区县名泉保护主管部门应当加强对建设项目泉水增渗促渗设施的日常维护，
正向行为及其限定核对
-/
def check_c423a8a4710f_34 : Rule :=
  ⟨"有关区县名泉保护主管部门", .duty, none, "加强", "对建设项目泉水增渗促渗设施的日常维护"⟩
theorem rule_c423a8a4710f_34 (e : Evidence) :
    review check_c423a8a4710f_34 e = .fulfilled ∨ review check_c423a8a4710f_34 e = .exercised ∨
      review check_c423a8a4710f_34 e = .prohibited ↔ occurred check_c423a8a4710f_34 e :=
  event_iff check_c423a8a4710f_34 e
example : tests check_c423a8a4710f_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第二十七条（节选）　公文、证件、报刊、书籍、地名志、地名词典、广播、影视、广告、标牌、网络等应当使用标准地名。
正向行为及其限定核对
-/
def check_d29f06259dff_27 : Rule :=
  ⟨"公文、证件、报刊、书籍、地名志、地名词典、广播、影视、广告、标牌、网络等", .duty, none, "使用", "标准地名"⟩
theorem rule_d29f06259dff_27 (e : Evidence) :
    review check_d29f06259dff_27 e = .fulfilled ∨ review check_d29f06259dff_27 e = .exercised ∨
      review check_d29f06259dff_27 e = .prohibited ↔ occurred check_d29f06259dff_27 e :=
  event_iff check_d29f06259dff_27 e
example : tests check_d29f06259dff_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_c6e29f0666d5_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_c6e29f0666d5_5 (e : Evidence) :
    review check_c6e29f0666d5_5 e = .fulfilled ∨ review check_c6e29f0666d5_5 e = .exercised ∨
      review check_c6e29f0666d5_5 e = .prohibited ↔ occurred check_c6e29f0666d5_5 e :=
  event_iff check_c6e29f0666d5_5 e
example : tests check_c6e29f0666d5_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第九条（节选）　地方立法应当适应经济社会发展和全面深化改革需要，
正向行为及其限定核对
-/
def check_c6e29f0666d5_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "经济社会发展和全面深化改革需要"⟩
theorem rule_c6e29f0666d5_9 (e : Evidence) :
    review check_c6e29f0666d5_9 e = .fulfilled ∨ review check_c6e29f0666d5_9 e = .exercised ∨
      review check_c6e29f0666d5_9 e = .prohibited ↔ occurred check_c6e29f0666d5_9 e :=
  event_iff check_c6e29f0666d5_9 e
example : tests check_c6e29f0666d5_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十五条（节选）　济南市城市旧区的改建，应当保护历史文化遗产和传统风貌，
正向行为及其限定核对
-/
def check_e171b07aa5df_75 : Rule :=
  ⟨"济南市城市旧区的改建，", .duty, none, "保护", "历史文化遗产和传统风貌"⟩
theorem rule_e171b07aa5df_75 (e : Evidence) :
    review check_e171b07aa5df_75 e = .fulfilled ∨ review check_e171b07aa5df_75 e = .exercised ∨
      review check_e171b07aa5df_75 e = .prohibited ↔ occurred check_e171b07aa5df_75 e :=
  event_iff check_e171b07aa5df_75 e
example : tests check_e171b07aa5df_75 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十二条（节选）　在城市公共供水管网覆盖范围内，禁止新建自备水源，
禁止行为与对象同案核对
-/
def check_9af1d8333214_12 : Rule :=
  ⟨"在城市公共供水管网覆盖范围内，", .ban, none, "新建", "自备水源"⟩
theorem rule_9af1d8333214_12 (e : Evidence) :
    review check_9af1d8333214_12 e = .fulfilled ∨ review check_9af1d8333214_12 e = .exercised ∨
      review check_9af1d8333214_12 e = .prohibited ↔ occurred check_9af1d8333214_12 e :=
  event_iff check_9af1d8333214_12 e
example : tests check_9af1d8333214_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第十一条（节选）　本市新建、改建、扩建大型公共场所、公共设施以及居住小区建设项目应当进行交通影响评价。
正向行为及其限定核对
-/
def check_480ef3e46de0_11 : Rule :=
  ⟨"本市新建、改建、扩建大型公共场所、公共设施以及居住小区建设项目", .duty, none, "进行", "交通影响评价"⟩
theorem rule_480ef3e46de0_11 (e : Evidence) :
    review check_480ef3e46de0_11 e = .fulfilled ∨ review check_480ef3e46de0_11 e = .exercised ∨
      review check_480ef3e46de0_11 e = .prohibited ↔ occurred check_480ef3e46de0_11 e :=
  event_iff check_480ef3e46de0_11 e
example : tests check_480ef3e46de0_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第十三条（节选）　新建、改建、扩建的建（构）筑物应当体现泉城特色风貌，
正向行为及其限定核对
-/
def check_62465ef20e47_13 : Rule :=
  ⟨"新建、改建、扩建的建（构）筑物", .duty, none, "体现", "泉城特色风貌"⟩
theorem rule_62465ef20e47_13 (e : Evidence) :
    review check_62465ef20e47_13 e = .fulfilled ∨ review check_62465ef20e47_13 e = .exercised ∨
      review check_62465ef20e47_13 e = .prohibited ↔ occurred check_62465ef20e47_13 e :=
  event_iff check_62465ef20e47_13 e
example : tests check_62465ef20e47_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第十六条（节选）　建（构）筑物应当保持外形完好整洁，
正向行为及其限定核对
-/
def check_62465ef20e47_16 : Rule :=
  ⟨"建（构）筑物", .duty, none, "保持", "外形完好整洁"⟩
theorem rule_62465ef20e47_16 (e : Evidence) :
    review check_62465ef20e47_16 e = .fulfilled ∨ review check_62465ef20e47_16 e = .exercised ∨
      review check_62465ef20e47_16 e = .prohibited ↔ occurred check_62465ef20e47_16 e :=
  event_iff check_62465ef20e47_16 e
example : tests check_62465ef20e47_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第二十二条（节选）　城市雕塑、街景小品和其他景观设施应当保持整洁美观，
正向行为及其限定核对
-/
def check_62465ef20e47_22 : Rule :=
  ⟨"城市雕塑、街景小品和其他景观设施", .duty, none, "保持", "整洁美观"⟩
theorem rule_62465ef20e47_22 (e : Evidence) :
    review check_62465ef20e47_22 e = .fulfilled ∨ review check_62465ef20e47_22 e = .exercised ∨
      review check_62465ef20e47_22 e = .prohibited ↔ occurred check_62465ef20e47_22 e :=
  event_iff check_62465ef20e47_22 e
example : tests check_62465ef20e47_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十二条（节选）　城市轨道交通沿线用地控制、配套设施、交通衔接等规划内容应当纳入城市轨道交通建设规划。
正向行为及其限定核对
-/
def check_43b306a64e48_12 : Rule :=
  ⟨"城市轨道交通沿线用地控制、配套设施、交通衔接等规划内容", .duty, none, "纳入", "城市轨道交通建设规划"⟩
theorem rule_43b306a64e48_12 (e : Evidence) :
    review check_43b306a64e48_12 e = .fulfilled ∨ review check_43b306a64e48_12 e = .exercised ∨
      review check_43b306a64e48_12 e = .prohibited ↔ occurred check_43b306a64e48_12 e :=
  event_iff check_43b306a64e48_12 e
example : tests check_43b306a64e48_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第五条（节选）　城市集中供热设施建设应当纳入国民经济和社会发展计划，
正向行为及其限定核对
-/
def check_85792f03d51e_5 : Rule :=
  ⟨"城市集中供热设施建设", .duty, none, "纳入", "国民经济和社会发展计划"⟩
theorem rule_85792f03d51e_5 (e : Evidence) :
    review check_85792f03d51e_5 e = .fulfilled ∨ review check_85792f03d51e_5 e = .exercised ∨
      review check_85792f03d51e_5 e = .prohibited ↔ occurred check_85792f03d51e_5 e :=
  event_iff check_85792f03d51e_5 e
example : tests check_85792f03d51e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第六条（节选）　热电联产的总热效率和热电比应当符合国家规定指标，
正向行为及其限定核对
-/
def check_85792f03d51e_6 : Rule :=
  ⟨"热电联产的总热效率和热电比", .duty, none, "符合", "国家规定指标"⟩
theorem rule_85792f03d51e_6 (e : Evidence) :
    review check_85792f03d51e_6 e = .fulfilled ∨ review check_85792f03d51e_6 e = .exercised ∨
      review check_85792f03d51e_6 e = .prohibited ↔ occurred check_85792f03d51e_6 e :=
  event_iff check_85792f03d51e_6 e
example : tests check_85792f03d51e_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十九条（节选）　供热单位使用的供热锅炉应当达到国家、省和市规定的大气污染物排放标准。
正向行为及其限定核对
-/
def check_85792f03d51e_19 : Rule :=
  ⟨"供热单位使用的供热锅炉", .duty, none, "达到", "国家、省和市规定的大气污染物排放标准"⟩
theorem rule_85792f03d51e_19 (e : Evidence) :
    review check_85792f03d51e_19 e = .fulfilled ∨ review check_85792f03d51e_19 e = .exercised ∨
      review check_85792f03d51e_19 e = .prohibited ↔ occurred check_85792f03d51e_19 e :=
  event_iff check_85792f03d51e_19 e
example : tests check_85792f03d51e_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第八条（节选）　宗教团体应当进行宗教文化、宗教典籍研究，
正向行为及其限定核对
-/
def check_4ffb1ac4cf33_8 : Rule :=
  ⟨"宗教团体", .duty, none, "进行", "宗教文化、宗教典籍研究"⟩
theorem rule_4ffb1ac4cf33_8 (e : Evidence) :
    review check_4ffb1ac4cf33_8 e = .fulfilled ∨ review check_4ffb1ac4cf33_8 e = .exercised ∨
      review check_4ffb1ac4cf33_8 e = .prohibited ↔ occurred check_4ffb1ac4cf33_8 e :=
  event_iff check_4ffb1ac4cf33_8 e
example : tests check_4ffb1ac4cf33_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十二条（节选）　进入宗教活动场所，应当尊重宗教习俗，
正向行为及其限定核对
-/
def check_4ffb1ac4cf33_12 : Rule :=
  ⟨"进入宗教活动场所，", .duty, none, "尊重", "宗教习俗"⟩
theorem rule_4ffb1ac4cf33_12 (e : Evidence) :
    review check_4ffb1ac4cf33_12 e = .fulfilled ∨ review check_4ffb1ac4cf33_12 e = .exercised ∨
      review check_4ffb1ac4cf33_12 e = .prohibited ↔ occurred check_4ffb1ac4cf33_12 e :=
  event_iff check_4ffb1ac4cf33_12 e
example : tests check_4ffb1ac4cf33_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十八条（节选）　从事互联网宗教信息服务，应当符合国家互联网宗教信息服务管理相关规定的条件，
正向行为及其限定核对
-/
def check_4ffb1ac4cf33_18 : Rule :=
  ⟨"从事互联网宗教信息服务，", .duty, none, "符合", "国家互联网宗教信息服务管理相关规定的条件"⟩
theorem rule_4ffb1ac4cf33_18 (e : Evidence) :
    review check_4ffb1ac4cf33_18 e = .fulfilled ∨ review check_4ffb1ac4cf33_18 e = .exercised ∨
      review check_4ffb1ac4cf33_18 e = .prohibited ↔ occurred check_4ffb1ac4cf33_18 e :=
  event_iff check_4ffb1ac4cf33_18 e
example : tests check_4ffb1ac4cf33_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十七条（节选）　企业、事业单位和其他组织主要负责人及其配偶以及双方的父母、子女、兄弟姐妹，不得作为本单位工会委员会的委员人选。
禁止行为与对象同案核对
-/
def check_8565113714bb_17 : Rule :=
  ⟨"企业、事业单位和其他组织主要负责人及其配偶以及双方的父母、子女、兄弟姐妹，", .ban, none, "作为", "本单位工会委员会的委员人选"⟩
theorem rule_8565113714bb_17 (e : Evidence) :
    review check_8565113714bb_17 e = .fulfilled ∨ review check_8565113714bb_17 e = .exercised ∨
      review check_8565113714bb_17 e = .prohibited ↔ occurred check_8565113714bb_17 e :=
  event_iff check_8565113714bb_17 e
example : tests check_8565113714bb_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六条（节选）　市政设施建设与管理应当符合低影响开发要求，
正向行为及其限定核对
-/
def check_1d68ba7b3e30_6 : Rule :=
  ⟨"市政设施建设与管理", .duty, none, "符合", "低影响开发要求"⟩
theorem rule_1d68ba7b3e30_6 (e : Evidence) :
    review check_1d68ba7b3e30_6 e = .fulfilled ∨ review check_1d68ba7b3e30_6 e = .exercised ∨
      review check_1d68ba7b3e30_6 e = .prohibited ↔ occurred check_1d68ba7b3e30_6 e :=
  event_iff check_1d68ba7b3e30_6 e
example : tests check_1d68ba7b3e30_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第十条（节选）　监护人应当提交合法有效的监护关系证明以及被监护人无民事行为能力或者限制民事行为能力的证明。
正向行为及其限定核对
-/
def check_94a182d77e32_10 : Rule :=
  ⟨"监护人", .duty, none, "提交", "合法有效的监护关系证明以及被监护人无民事行为能力或者限制民事行为能力的证明"⟩
theorem rule_94a182d77e32_10 (e : Evidence) :
    review check_94a182d77e32_10 e = .fulfilled ∨ review check_94a182d77e32_10 e = .exercised ∨
      review check_94a182d77e32_10 e = .prohibited ↔ occurred check_94a182d77e32_10 e :=
  event_iff check_94a182d77e32_10 e
example : tests check_94a182d77e32_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第六十一条（节选）　变更最高额抵押权登记事项以及发生法律、法规规定变更最高额抵押权的其他情形，抵押人和抵押权人应当申请最高额抵押权变更登记。
正向行为及其限定核对
-/
def check_94a182d77e32_61 : Rule :=
  ⟨"变更最高额抵押权登记事项以及发生法律、法规规定变更最高额抵押权的其他情形，抵押人和抵押权人", .duty, none, "申请", "最高额抵押权变更登记"⟩
theorem rule_94a182d77e32_61 (e : Evidence) :
    review check_94a182d77e32_61 e = .fulfilled ∨ review check_94a182d77e32_61 e = .exercised ∨
      review check_94a182d77e32_61 e = .prohibited ↔ occurred check_94a182d77e32_61 e :=
  event_iff check_94a182d77e32_61 e
example : tests check_94a182d77e32_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第三条（节选）　促进旅游发展应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_ea6bed7598ef_3 : Rule :=
  ⟨"促进旅游发展", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_ea6bed7598ef_3 (e : Evidence) :
    review check_ea6bed7598ef_3 e = .fulfilled ∨ review check_ea6bed7598ef_3 e = .exercised ∨
      review check_ea6bed7598ef_3 e = .prohibited ↔ occurred check_ea6bed7598ef_3 e :=
  event_iff check_ea6bed7598ef_3 e
example : tests check_ea6bed7598ef_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第六十条（节选）　市、区县人民政府及其相关部门，对旅游发展中出现的新业态、新模式，应当采取包容审慎的监管方式。
正向行为及其限定核对
-/
def check_ea6bed7598ef_60 : Rule :=
  ⟨"市、区县人民政府及其相关部门，对旅游发展中出现的新业态、新模式，", .duty, none, "采取", "包容审慎的监管方式"⟩
theorem rule_ea6bed7598ef_60 (e : Evidence) :
    review check_ea6bed7598ef_60 e = .fulfilled ∨ review check_ea6bed7598ef_60 e = .exercised ∨
      review check_ea6bed7598ef_60 e = .prohibited ↔ occurred check_ea6bed7598ef_60 e :=
  event_iff check_ea6bed7598ef_60 e
example : tests check_ea6bed7598ef_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第十四条（节选）　在本市生产、销售或者使用的燃料和氮氧化物还原剂应当符合相关标准，
正向行为及其限定核对
-/
def check_e93ddb2ef599_14 : Rule :=
  ⟨"在本市生产、销售或者使用的燃料和氮氧化物还原剂", .duty, none, "符合", "相关标准"⟩
theorem rule_e93ddb2ef599_14 (e : Evidence) :
    review check_e93ddb2ef599_14 e = .fulfilled ∨ review check_e93ddb2ef599_14 e = .exercised ∨
      review check_e93ddb2ef599_14 e = .prohibited ↔ occurred check_e93ddb2ef599_14 e :=
  event_iff check_e93ddb2ef599_14 e
example : tests check_e93ddb2ef599_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二十九条（节选）　财会人员应当使用农业行政主管部门或者财政部门统一制式的账、表、簿、据，
正向行为及其限定核对
-/
def check_d3bbc6e4d1fc_29 : Rule :=
  ⟨"财会人员", .duty, none, "使用", "农业行政主管部门或者财政部门统一制式的账、表、簿、据"⟩
theorem rule_d3bbc6e4d1fc_29 (e : Evidence) :
    review check_d3bbc6e4d1fc_29 e = .fulfilled ∨ review check_d3bbc6e4d1fc_29 e = .exercised ∨
      review check_d3bbc6e4d1fc_29 e = .prohibited ↔ occurred check_d3bbc6e4d1fc_29 e :=
  event_iff check_d3bbc6e4d1fc_29 e
example : tests check_d3bbc6e4d1fc_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十九条（节选）　综合档案馆、专门档案馆、单位档案机构和档案工作人员应当采用先进技术，
正向行为及其限定核对
-/
def check_ccc88742b8a6_19 : Rule :=
  ⟨"综合档案馆、专门档案馆、单位档案机构和档案工作人员", .duty, none, "采用", "先进技术"⟩
theorem rule_ccc88742b8a6_19 (e : Evidence) :
    review check_ccc88742b8a6_19 e = .fulfilled ∨ review check_ccc88742b8a6_19 e = .exercised ∨
      review check_ccc88742b8a6_19 e = .prohibited ↔ occurred check_ccc88742b8a6_19 e :=
  event_iff check_ccc88742b8a6_19 e
example : tests check_ccc88742b8a6_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第三条（节选）　开展水土保持工作，必须贯彻预防为主、全面规划、综合防治、因地制宜、加强管理、注重效益的方针。
正向行为及其限定核对
-/
def check_6dd2040e348e_3 : Rule :=
  ⟨"开展水土保持工作，", .duty, none, "贯彻", "预防为主、全面规划、综合防治、因地制宜、加强管理、注重效益的方针"⟩
theorem rule_6dd2040e348e_3 (e : Evidence) :
    review check_6dd2040e348e_3 e = .fulfilled ∨ review check_6dd2040e348e_3 e = .exercised ∨
      review check_6dd2040e348e_3 e = .prohibited ↔ occurred check_6dd2040e348e_3 e :=
  event_iff check_6dd2040e348e_3 e
example : tests check_6dd2040e348e_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十条（节选）　在河道管理范围内进行航运、输水、调水，不得妨碍行洪和危害水工程安全，
禁止行为与对象同案核对
-/
def check_6699a2a37f4b_30 : Rule :=
  ⟨"在河道管理范围内进行航运、输水、调水，", .ban, none, "妨碍", "行洪和危害水工程安全"⟩
theorem rule_6699a2a37f4b_30 (e : Evidence) :
    review check_6699a2a37f4b_30 e = .fulfilled ∨ review check_6699a2a37f4b_30 e = .exercised ∨
      review check_6699a2a37f4b_30 e = .prohibited ↔ occurred check_6699a2a37f4b_30 e :=
  event_iff check_6699a2a37f4b_30 e
example : tests check_6699a2a37f4b_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十五条（节选）　从事燃气经营活动的企业应当依法取得燃气经营许可证。
正向行为及其限定核对
-/
def check_828f9557fba9_15 : Rule :=
  ⟨"从事燃气经营活动的企业", .duty, (some "依法"), "取得", "燃气经营许可证"⟩
theorem rule_828f9557fba9_15 (e : Evidence) :
    review check_828f9557fba9_15 e = .fulfilled ∨ review check_828f9557fba9_15 e = .exercised ∨
      review check_828f9557fba9_15 e = .prohibited ↔ occurred check_828f9557fba9_15 e :=
  event_iff check_828f9557fba9_15 e
example : tests check_828f9557fba9_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第十五条（节选）　开采矿泉水、地热必须安装经技术监督部门认可的计量器具。
正向行为及其限定核对
-/
def check_beff04350110_15 : Rule :=
  ⟨"开采矿泉水、地热", .duty, none, "安装", "经技术监督部门认可的计量器具"⟩
theorem rule_beff04350110_15 (e : Evidence) :
    review check_beff04350110_15 e = .fulfilled ∨ review check_beff04350110_15 e = .exercised ∨
      review check_beff04350110_15 e = .prohibited ↔ occurred check_beff04350110_15 e :=
  event_iff check_beff04350110_15 e
example : tests check_beff04350110_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第二十一条（节选）　销售矿产品必须使用税务部门监制的《矿产品销售统一发票》。
正向行为及其限定核对
-/
def check_beff04350110_21 : Rule :=
  ⟨"销售矿产品", .duty, none, "使用", "税务部门监制的《矿产品销售统一发票》"⟩
theorem rule_beff04350110_21 (e : Evidence) :
    review check_beff04350110_21 e = .fulfilled ∨ review check_beff04350110_21 e = .exercised ∨
      review check_beff04350110_21 e = .prohibited ↔ occurred check_beff04350110_21 e :=
  event_iff check_beff04350110_21 e
example : tests check_beff04350110_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第十八条（节选）　各级人民政府和企业、事业单位应当保护科学技术工作者的合法权益。
正向行为及其限定核对
-/
def check_a73b39daba73_18 : Rule :=
  ⟨"各级人民政府和企业、事业单位", .duty, none, "保护", "科学技术工作者的合法权益"⟩
theorem rule_a73b39daba73_18 (e : Evidence) :
    review check_a73b39daba73_18 e = .fulfilled ∨ review check_a73b39daba73_18 e = .exercised ∨
      review check_a73b39daba73_18 e = .prohibited ↔ occurred check_a73b39daba73_18 e :=
  event_iff check_a73b39daba73_18 e
example : tests check_a73b39daba73_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第十条（节选）　考评员可以承担初、中、高级技术等级鉴定；
可选行为及其限定核对
-/
def check_55e8a2cee520_10 : Rule :=
  ⟨"考评员", .option, none, "承担", "初、中、高级技术等级鉴定"⟩
theorem rule_55e8a2cee520_10 (e : Evidence) :
    review check_55e8a2cee520_10 e = .fulfilled ∨ review check_55e8a2cee520_10 e = .exercised ∨
      review check_55e8a2cee520_10 e = .prohibited ↔ occurred check_55e8a2cee520_10 e :=
  event_iff check_55e8a2cee520_10 e
example : tests check_55e8a2cee520_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第十七条（节选）　市、区县人民政府应当优化农业产业布局，
正向行为及其限定核对
-/
def check_284707f7a9b2_17 : Rule :=
  ⟨"市、区县人民政府", .duty, none, "优化", "农业产业布局"⟩
theorem rule_284707f7a9b2_17 (e : Evidence) :
    review check_284707f7a9b2_17 e = .fulfilled ∨ review check_284707f7a9b2_17 e = .exercised ∨
      review check_284707f7a9b2_17 e = .prohibited ↔ occurred check_284707f7a9b2_17 e :=
  event_iff check_284707f7a9b2_17 e
example : tests check_284707f7a9b2_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第三十一条（节选）　市、区县人民政府应当规划建设再生水输配管网和设施，
正向行为及其限定核对
-/
def check_284707f7a9b2_31 : Rule :=
  ⟨"市、区县人民政府", .duty, none, "规划", "建设再生水输配管网和设施"⟩
theorem rule_284707f7a9b2_31 (e : Evidence) :
    review check_284707f7a9b2_31 e = .fulfilled ∨ review check_284707f7a9b2_31 e = .exercised ∨
      review check_284707f7a9b2_31 e = .prohibited ↔ occurred check_284707f7a9b2_31 e :=
  event_iff check_284707f7a9b2_31 e
example : tests check_284707f7a9b2_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十五条（节选）　新建、改建、扩建城市道路，应当科学规划公共交通设施，
正向行为及其限定核对
-/
def check_4e3e1f2a03cc_15 : Rule :=
  ⟨"新建、改建、扩建城市道路，", .duty, (some "科学"), "规划", "公共交通设施"⟩
theorem rule_4e3e1f2a03cc_15 (e : Evidence) :
    review check_4e3e1f2a03cc_15 e = .fulfilled ∨ review check_4e3e1f2a03cc_15 e = .exercised ∨
      review check_4e3e1f2a03cc_15 e = .prohibited ↔ occurred check_4e3e1f2a03cc_15 e :=
  event_iff check_4e3e1f2a03cc_15 e
example : tests check_4e3e1f2a03cc_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第三十六条（节选）　机动车在城市道路允许临时停车的路段停车的，不得妨碍行人和其他车辆通行，
禁止行为与对象同案核对
-/
def check_4e3e1f2a03cc_36 : Rule :=
  ⟨"机动车在城市道路允许临时停车的路段停车的，", .ban, none, "妨碍", "行人和其他车辆通行"⟩
theorem rule_4e3e1f2a03cc_36 (e : Evidence) :
    review check_4e3e1f2a03cc_36 e = .fulfilled ∨ review check_4e3e1f2a03cc_36 e = .exercised ∨
      review check_4e3e1f2a03cc_36 e = .prohibited ↔ occurred check_4e3e1f2a03cc_36 e :=
  event_iff check_4e3e1f2a03cc_36 e
example : tests check_4e3e1f2a03cc_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第十三条（节选）　专用地震监测台网和强震动监测设施产生的地震监测信息应当纳入全市地震监测信息系统，
正向行为及其限定核对
-/
def check_6130f85cc416_13 : Rule :=
  ⟨"专用地震监测台网和强震动监测设施产生的地震监测信息", .duty, none, "纳入", "全市地震监测信息系统"⟩
theorem rule_6130f85cc416_13 (e : Evidence) :
    review check_6130f85cc416_13 e = .fulfilled ∨ review check_6130f85cc416_13 e = .exercised ∨
      review check_6130f85cc416_13 e = .prohibited ↔ occurred check_6130f85cc416_13 e :=
  event_iff check_6130f85cc416_13 e
example : tests check_6130f85cc416_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第五十三条（节选）　行政机关应当实行政务公开，
正向行为及其限定核对
-/
def check_83f3af86cb9d_53 : Rule :=
  ⟨"行政机关", .duty, none, "实行", "政务公开"⟩
theorem rule_83f3af86cb9d_53 (e : Evidence) :
    review check_83f3af86cb9d_53 e = .fulfilled ∨ review check_83f3af86cb9d_53 e = .exercised ∨
      review check_83f3af86cb9d_53 e = .prohibited ↔ occurred check_83f3af86cb9d_53 e :=
  event_iff check_83f3af86cb9d_53 e
example : tests check_83f3af86cb9d_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
