import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十六条（节选）　自贸试验区应当优化创新创业制度环境，
正向行为及其限定核对
-/
def check_717d784f77f3_16 : Rule :=
  ⟨"自贸试验区", .duty, none, "优化", "创新创业制度环境"⟩
theorem rule_717d784f77f3_16 (e : Evidence) :
    review check_717d784f77f3_16 e = .fulfilled ∨ review check_717d784f77f3_16 e = .exercised ∨
      review check_717d784f77f3_16 e = .prohibited ↔ occurred check_717d784f77f3_16 e :=
  event_iff check_717d784f77f3_16 e
example : tests check_717d784f77f3_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十八条（节选）　自贸试验区应当加强国际文化交流合作，
正向行为及其限定核对
-/
def check_717d784f77f3_48 : Rule :=
  ⟨"自贸试验区", .duty, none, "加强", "国际文化交流合作"⟩
theorem rule_717d784f77f3_48 (e : Evidence) :
    review check_717d784f77f3_48 e = .fulfilled ∨ review check_717d784f77f3_48 e = .exercised ∨
      review check_717d784f77f3_48 e = .prohibited ↔ occurred check_717d784f77f3_48 e :=
  event_iff check_717d784f77f3_48 e
example : tests check_717d784f77f3_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十条（节选）　自贸试验区应当建设统一的监管信息共享平台，
正向行为及其限定核对
-/
def check_717d784f77f3_50 : Rule :=
  ⟨"自贸试验区", .duty, none, "建设", "统一的监管信息共享平台"⟩
theorem rule_717d784f77f3_50 (e : Evidence) :
    review check_717d784f77f3_50 e = .fulfilled ∨ review check_717d784f77f3_50 e = .exercised ∨
      review check_717d784f77f3_50 e = .prohibited ↔ occurred check_717d784f77f3_50 e :=
  event_iff check_717d784f77f3_50 e
example : tests check_717d784f77f3_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第三十八条（节选）　教师进修院校的办学经费应当纳入同级财政的保障范围。
正向行为及其限定核对
-/
def check_97cce4475a5f_38 : Rule :=
  ⟨"教师进修院校的办学经费", .duty, none, "纳入", "同级财政的保障范围"⟩
theorem rule_97cce4475a5f_38 (e : Evidence) :
    review check_97cce4475a5f_38 e = .fulfilled ∨ review check_97cce4475a5f_38 e = .exercised ∨
      review check_97cce4475a5f_38 e = .prohibited ↔ occurred check_97cce4475a5f_38 e :=
  event_iff check_97cce4475a5f_38 e
example : tests check_97cce4475a5f_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第八条（节选）　各级人民政府应当优化农业生产力布局，
正向行为及其限定核对
-/
def check_eb0bbe4c8b6d_8 : Rule :=
  ⟨"各级人民政府", .duty, none, "优化", "农业生产力布局"⟩
theorem rule_eb0bbe4c8b6d_8 (e : Evidence) :
    review check_eb0bbe4c8b6d_8 e = .fulfilled ∨ review check_eb0bbe4c8b6d_8 e = .exercised ∨
      review check_eb0bbe4c8b6d_8 e = .prohibited ↔ occurred check_eb0bbe4c8b6d_8 e :=
  event_iff check_eb0bbe4c8b6d_8 e
example : tests check_eb0bbe4c8b6d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十三条（节选）　乡、镇人民代表大会主席、副主席不得担任国家行政机关的职务，
禁止行为与对象同案核对
-/
def check_645dd113abd4_23 : Rule :=
  ⟨"乡、镇人民代表大会主席、副主席", .ban, none, "担任", "国家行政机关的职务"⟩
theorem rule_645dd113abd4_23 (e : Evidence) :
    review check_645dd113abd4_23 e = .fulfilled ∨ review check_645dd113abd4_23 e = .exercised ∨
      review check_645dd113abd4_23 e = .prohibited ↔ occurred check_645dd113abd4_23 e :=
  event_iff check_645dd113abd4_23 e
example : tests check_645dd113abd4_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第二条（节选）　一切国家机关、组织和个人都应当尊重代表提出议案的权利。
正向行为及其限定核对
-/
def check_a0b54798f6c9_2 : Rule :=
  ⟨"一切国家机关、组织和个人都", .duty, none, "尊重", "代表提出议案的权利"⟩
theorem rule_a0b54798f6c9_2 (e : Evidence) :
    review check_a0b54798f6c9_2 e = .fulfilled ∨ review check_a0b54798f6c9_2 e = .exercised ∨
      review check_a0b54798f6c9_2 e = .prohibited ↔ occurred check_a0b54798f6c9_2 e :=
  event_iff check_a0b54798f6c9_2 e
example : tests check_a0b54798f6c9_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_98337048664b_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_98337048664b_6 (e : Evidence) :
    review check_98337048664b_6 e = .fulfilled ∨ review check_98337048664b_6 e = .exercised ∨
      review check_98337048664b_6 e = .prohibited ↔ occurred check_98337048664b_6 e :=
  event_iff check_98337048664b_6 e
example : tests check_98337048664b_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十九条（节选）　地方性法规草案与省人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_98337048664b_29 : Rule :=
  ⟨"地方性法规草案与省人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_98337048664b_29 (e : Evidence) :
    review check_98337048664b_29 e = .fulfilled ∨ review check_98337048664b_29 e = .exercised ∨
      review check_98337048664b_29 e = .prohibited ↔ occurred check_98337048664b_29 e :=
  event_iff check_98337048664b_29 e
example : tests check_98337048664b_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第二十条（节选）　实施罚没，必须使用省财政部门统一印制的罚没票据。
正向行为及其限定核对
-/
def check_74eb9f6ab263_20 : Rule :=
  ⟨"实施罚没，", .duty, none, "使用", "省财政部门统一印制的罚没票据"⟩
theorem rule_74eb9f6ab263_20 (e : Evidence) :
    review check_74eb9f6ab263_20 e = .fulfilled ∨ review check_74eb9f6ab263_20 e = .exercised ∨
      review check_74eb9f6ab263_20 e = .prohibited ↔ occurred check_74eb9f6ab263_20 e :=
  event_iff check_74eb9f6ab263_20 e
example : tests check_74eb9f6ab263_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第十二条（节选）　国家出资企业应当依法设立监事会，
正向行为及其限定核对
-/
def check_67cfe99e8bb9_12 : Rule :=
  ⟨"国家出资企业", .duty, (some "依法"), "设立", "监事会"⟩
theorem rule_67cfe99e8bb9_12 (e : Evidence) :
    review check_67cfe99e8bb9_12 e = .fulfilled ∨ review check_67cfe99e8bb9_12 e = .exercised ∨
      review check_67cfe99e8bb9_12 e = .prohibited ↔ occurred check_67cfe99e8bb9_12 e :=
  event_iff check_67cfe99e8bb9_12 e
example : tests check_67cfe99e8bb9_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第三十五条（节选）　行业工资集体协商形成的工资专项集体合同草案应当提交行业职工大会或者职工代表大会审议通过。
正向行为及其限定核对
-/
def check_872e9c994410_35 : Rule :=
  ⟨"行业工资集体协商形成的工资专项集体合同草案", .duty, none, "提交", "行业职工大会或者职工代表大会审议通过"⟩
theorem rule_872e9c994410_35 (e : Evidence) :
    review check_872e9c994410_35 e = .fulfilled ∨ review check_872e9c994410_35 e = .exercised ∨
      review check_872e9c994410_35 e = .prohibited ↔ occurred check_872e9c994410_35 e :=
  event_iff check_872e9c994410_35 e
example : tests check_872e9c994410_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第十五条（节选）　省、市、县人民政府及其有关部门应当优化支持金融业发展的政策服务环境，
正向行为及其限定核对
-/
def check_53e4e1419acc_15 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", .duty, none, "优化", "支持金融业发展的政策服务环境"⟩
theorem rule_53e4e1419acc_15 (e : Evidence) :
    review check_53e4e1419acc_15 e = .fulfilled ∨ review check_53e4e1419acc_15 e = .exercised ∨
      review check_53e4e1419acc_15 e = .prohibited ↔ occurred check_53e4e1419acc_15 e :=
  event_iff check_53e4e1419acc_15 e
example : tests check_53e4e1419acc_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第三十条（节选）　行业协会、商会等社会组织应当维护市场秩序，
正向行为及其限定核对
-/
def check_53e4e1419acc_30 : Rule :=
  ⟨"行业协会、商会等社会组织", .duty, none, "维护", "市场秩序"⟩
theorem rule_53e4e1419acc_30 (e : Evidence) :
    review check_53e4e1419acc_30 e = .fulfilled ∨ review check_53e4e1419acc_30 e = .exercised ∨
      review check_53e4e1419acc_30 e = .prohibited ↔ occurred check_53e4e1419acc_30 e :=
  event_iff check_53e4e1419acc_30 e
example : tests check_53e4e1419acc_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十一条（节选）　省、市、县人民政府及其有关部门在政府资金安排、土地供应、税费减免、资质许可、标准制定、项目申报、职称评定、人力资源政策等方面应当保障市场主体享有平等待遇。
正向行为及其限定核对
-/
def check_88c94f584724_11 : Rule :=
  ⟨"省、市、县人民政府及其有关部门在政府资金安排、土地供应、税费减免、资质许可、标准制定、项目申报、职称评定、人力资源政策等方面", .duty, none, "保障", "市场主体享有平等待遇"⟩
theorem rule_88c94f584724_11 (e : Evidence) :
    review check_88c94f584724_11 e = .fulfilled ∨ review check_88c94f584724_11 e = .exercised ∨
      review check_88c94f584724_11 e = .prohibited ↔ occurred check_88c94f584724_11 e :=
  event_iff check_88c94f584724_11 e
example : tests check_88c94f584724_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十八条（节选）　供水、供电、供气、供热等公用企事业单位不得强制用户、消费者购买其指定的商品或者接受其指定的服务，
禁止行为与对象同案核对
-/
def check_88c94f584724_18 : Rule :=
  ⟨"供水、供电、供气、供热等公用企事业单位", .ban, none, "强制", "用户、消费者购买其指定的商品或者接受其指定的服务"⟩
theorem rule_88c94f584724_18 (e : Evidence) :
    review check_88c94f584724_18 e = .fulfilled ∨ review check_88c94f584724_18 e = .exercised ∨
      review check_88c94f584724_18 e = .prohibited ↔ occurred check_88c94f584724_18 e :=
  event_iff check_88c94f584724_18 e
example : tests check_88c94f584724_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第五条（节选）　农业承包合同依法成立，即有法律约束力，当事人必须全面履行规定的义务，
正向行为及其限定核对
-/
def check_77494c24e603_5 : Rule :=
  ⟨"农业承包合同依法成立，即有法律约束力，当事人", .duty, (some "全面"), "履行", "规定的义务"⟩
theorem rule_77494c24e603_5 (e : Evidence) :
    review check_77494c24e603_5 e = .fulfilled ∨ review check_77494c24e603_5 e = .exercised ∨
      review check_77494c24e603_5 e = .prohibited ↔ occurred check_77494c24e603_5 e :=
  event_iff check_77494c24e603_5 e
example : tests check_77494c24e603_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二十一条（节选）　间歇性精神病患者应当列入选民名单，
正向行为及其限定核对
-/
def check_d2e74a1f21c2_21 : Rule :=
  ⟨"间歇性精神病患者", .duty, none, "列入", "选民名单"⟩
theorem rule_d2e74a1f21c2_21 (e : Evidence) :
    review check_d2e74a1f21c2_21 e = .fulfilled ∨ review check_d2e74a1f21c2_21 e = .exercised ∨
      review check_d2e74a1f21c2_21 e = .prohibited ↔ occurred check_d2e74a1f21c2_21 e :=
  event_iff check_d2e74a1f21c2_21 e
example : tests check_d2e74a1f21c2_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第十二条（节选）　所申请从事的司法鉴定业务，行业有特殊规定的，应当符合行业规定。
正向行为及其限定核对
-/
def check_bd4bf52e716e_12 : Rule :=
  ⟨"所申请从事的司法鉴定业务，行业有特殊规定的，", .duty, none, "符合", "行业规定"⟩
theorem rule_bd4bf52e716e_12 (e : Evidence) :
    review check_bd4bf52e716e_12 e = .fulfilled ∨ review check_bd4bf52e716e_12 e = .exercised ∨
      review check_bd4bf52e716e_12 e = .prohibited ↔ occurred check_bd4bf52e716e_12 e :=
  event_iff check_bd4bf52e716e_12 e
example : tests check_bd4bf52e716e_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二十条（节选）　机关、团体、企业、事业单位和新闻单位及其他组织，在公告、文件、广播和影视的新闻节目、报刊、教材、广告、牌匾、地图以及出版物等必须使用标准地名。
正向行为及其限定核对
-/
def check_30a7c90e68c7_20 : Rule :=
  ⟨"机关、团体、企业、事业单位和新闻单位及其他组织，在公告、文件、广播和影视的新闻节目、报刊、教材、广告、牌匾、地图以及出版物等", .duty, none, "使用", "标准地名"⟩
theorem rule_30a7c90e68c7_20 (e : Evidence) :
    review check_30a7c90e68c7_20 e = .fulfilled ∨ review check_30a7c90e68c7_20 e = .exercised ∨
      review check_30a7c90e68c7_20 e = .prohibited ↔ occurred check_30a7c90e68c7_20 e :=
  event_iff check_30a7c90e68c7_20 e
example : tests check_30a7c90e68c7_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第八条（节选）　西江水库、凤鸣水库、大伙房水库以及其他与输水工程有关的水利工程的供水调度、发电用水，应当服从大伙房水库输水工程年度调水、供水方案。
正向行为及其限定核对
-/
def check_f03923fd2e64_8 : Rule :=
  ⟨"西江水库、凤鸣水库、大伙房水库以及其他与输水工程有关的水利工程的供水调度、发电用水，", .duty, none, "服从", "大伙房水库输水工程年度调水、供水方案"⟩
theorem rule_f03923fd2e64_8 (e : Evidence) :
    review check_f03923fd2e64_8 e = .fulfilled ∨ review check_f03923fd2e64_8 e = .exercised ∨
      review check_f03923fd2e64_8 e = .prohibited ↔ occurred check_f03923fd2e64_8 e :=
  event_iff check_f03923fd2e64_8 e
example : tests check_f03923fd2e64_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第二十七条（节选）　环境保护行政主管部门应当加强对大伙房水库输水工程水源保护区水污染防治的监督检查，
正向行为及其限定核对
-/
def check_f03923fd2e64_27 : Rule :=
  ⟨"环境保护行政主管部门", .duty, none, "加强", "对大伙房水库输水工程水源保护区水污染防治的监督检查"⟩
theorem rule_f03923fd2e64_27 (e : Evidence) :
    review check_f03923fd2e64_27 e = .fulfilled ∨ review check_f03923fd2e64_27 e = .exercised ∨
      review check_f03923fd2e64_27 e = .prohibited ↔ occurred check_f03923fd2e64_27 e :=
  event_iff check_f03923fd2e64_27 e
example : tests check_f03923fd2e64_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第十四条（节选）　一级保护区所在地的市、县人民政府应当设置隔离设施或者标志，
正向行为及其限定核对
-/
def check_0d76753d5ac8_14 : Rule :=
  ⟨"一级保护区所在地的市、县人民政府", .duty, none, "设置", "隔离设施或者标志"⟩
theorem rule_0d76753d5ac8_14 (e : Evidence) :
    review check_0d76753d5ac8_14 e = .fulfilled ∨ review check_0d76753d5ac8_14 e = .exercised ∨
      review check_0d76753d5ac8_14 e = .prohibited ↔ occurred check_0d76753d5ac8_14 e :=
  event_iff check_0d76753d5ac8_14 e
example : tests check_0d76753d5ac8_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第二十八条（节选）　高污染燃料禁燃区面积，应当达到国家和省规定的标准。
正向行为及其限定核对
-/
def check_c35d5f74b45e_28 : Rule :=
  ⟨"高污染燃料禁燃区面积，", .duty, none, "达到", "国家和省规定的标准"⟩
theorem rule_c35d5f74b45e_28 (e : Evidence) :
    review check_c35d5f74b45e_28 e = .fulfilled ∨ review check_c35d5f74b45e_28 e = .exercised ∨
      review check_c35d5f74b45e_28 e = .prohibited ↔ occurred check_c35d5f74b45e_28 e :=
  event_iff check_c35d5f74b45e_28 e
example : tests check_c35d5f74b45e_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十六条（节选）　城市人民政府应当优化城市功能和路网布局，
正向行为及其限定核对
-/
def check_c35d5f74b45e_36 : Rule :=
  ⟨"城市人民政府", .duty, none, "优化", "城市功能和路网布局"⟩
theorem rule_c35d5f74b45e_36 (e : Evidence) :
    review check_c35d5f74b45e_36 e = .fulfilled ∨ review check_c35d5f74b45e_36 e = .exercised ∨
      review check_c35d5f74b45e_36 e = .prohibited ↔ occurred check_c35d5f74b45e_36 e :=
  event_iff check_c35d5f74b45e_36 e
example : tests check_c35d5f74b45e_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第七条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_882c7199b59d_7 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_882c7199b59d_7 (e : Evidence) :
    review check_882c7199b59d_7 e = .fulfilled ∨ review check_882c7199b59d_7 e = .exercised ∨
      review check_882c7199b59d_7 e = .prohibited ↔ occurred check_882c7199b59d_7 e :=
  event_iff check_882c7199b59d_7 e
example : tests check_882c7199b59d_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第三十一条（节选）　宗教团体、宗教院校、宗教活动场所不得接受境外组织和个人附带条件的捐赠，
禁止行为与对象同案核对
-/
def check_882c7199b59d_31 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", .ban, none, "接受", "境外组织和个人附带条件的捐赠"⟩
theorem rule_882c7199b59d_31 (e : Evidence) :
    review check_882c7199b59d_31 e = .fulfilled ∨ review check_882c7199b59d_31 e = .exercised ∨
      review check_882c7199b59d_31 e = .prohibited ↔ occurred check_882c7199b59d_31 e :=
  event_iff check_882c7199b59d_31 e
example : tests check_882c7199b59d_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第二十八条（节选）　代表出席本级人民代表大会会议、应邀列席人民代表大会的各种会议、参加本级人民代表大会闭会期间组织的代表活动，代表所在单位必须给予时间保障，
正向行为及其限定核对
-/
def check_fb49ccef8641_28 : Rule :=
  ⟨"代表出席本级人民代表大会会议、应邀列席人民代表大会的各种会议、参加本级人民代表大会闭会期间组织的代表活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_fb49ccef8641_28 (e : Evidence) :
    review check_fb49ccef8641_28 e = .fulfilled ∨ review check_fb49ccef8641_28 e = .exercised ∨
      review check_fb49ccef8641_28 e = .prohibited ↔ occurred check_fb49ccef8641_28 e :=
  event_iff check_fb49ccef8641_28 e
example : tests check_fb49ccef8641_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第六十六条（节选）　撤职案应当采用书面形式提出，
正向行为及其限定核对
-/
def check_2f9819b82902_66 : Rule :=
  ⟨"撤职案", .duty, none, "采用", "书面形式提出"⟩
theorem rule_2f9819b82902_66 (e : Evidence) :
    review check_2f9819b82902_66 e = .fulfilled ∨ review check_2f9819b82902_66 e = .exercised ∨
      review check_2f9819b82902_66 e = .prohibited ↔ occurred check_2f9819b82902_66 e :=
  event_iff check_2f9819b82902_66 e
example : tests check_2f9819b82902_66 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第五条（节选）　城乡规划的编制和管理经费应当纳入财政预算。
正向行为及其限定核对
-/
def check_13dc0411ae5a_5 : Rule :=
  ⟨"城乡规划的编制和管理经费", .duty, none, "纳入", "财政预算"⟩
theorem rule_13dc0411ae5a_5 (e : Evidence) :
    review check_13dc0411ae5a_5 e = .fulfilled ∨ review check_13dc0411ae5a_5 e = .exercised ∨
      review check_13dc0411ae5a_5 e = .prohibited ↔ occurred check_13dc0411ae5a_5 e :=
  event_iff check_13dc0411ae5a_5 e
example : tests check_13dc0411ae5a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十六条（节选）　工商、税务等有关部门对居民委员会兴办的便民利民的生活服务事业和生产企业，应当给予扶持和照顾。
正向行为及其限定核对
-/
def check_db8fea1af39f_16 : Rule :=
  ⟨"工商、税务等有关部门对居民委员会兴办的便民利民的生活服务事业和生产企业，", .duty, none, "给予", "扶持和照顾"⟩
theorem rule_db8fea1af39f_16 (e : Evidence) :
    review check_db8fea1af39f_16 e = .fulfilled ∨ review check_db8fea1af39f_16 e = .exercised ∨
      review check_db8fea1af39f_16 e = .prohibited ↔ occurred check_db8fea1af39f_16 e :=
  event_iff check_db8fea1af39f_16 e
example : tests check_db8fea1af39f_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第八条（节选）　用人单位在制定内部规章制度时，对涉及妇女权益的问题，应当听取本单位妇女组织或者妇女代表的意见。
正向行为及其限定核对
-/
def check_41c4ef9adeeb_8 : Rule :=
  ⟨"用人单位在制定内部规章制度时，对涉及妇女权益的问题，", .duty, none, "听取", "本单位妇女组织或者妇女代表的意见"⟩
theorem rule_41c4ef9adeeb_8 (e : Evidence) :
    review check_41c4ef9adeeb_8 e = .fulfilled ∨ review check_41c4ef9adeeb_8 e = .exercised ∨
      review check_41c4ef9adeeb_8 e = .prohibited ↔ occurred check_41c4ef9adeeb_8 e :=
  event_iff check_41c4ef9adeeb_8 e
example : tests check_41c4ef9adeeb_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第十四条（节选）　用人单位应当严格执行国家退休制度的有关规定，
正向行为及其限定核对
-/
def check_41c4ef9adeeb_14 : Rule :=
  ⟨"用人单位", .duty, (some "严格"), "执行", "国家退休制度的有关规定"⟩
theorem rule_41c4ef9adeeb_14 (e : Evidence) :
    review check_41c4ef9adeeb_14 e = .fulfilled ∨ review check_41c4ef9adeeb_14 e = .exercised ∨
      review check_41c4ef9adeeb_14 e = .prohibited ↔ occurred check_41c4ef9adeeb_14 e :=
  event_iff check_41c4ef9adeeb_14 e
example : tests check_41c4ef9adeeb_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第五条（节选）　工会应当维护进城务工人员、劳务工合法权益，
正向行为及其限定核对
-/
def check_d70e081f13f4_5 : Rule :=
  ⟨"工会", .duty, none, "维护", "进城务工人员、劳务工合法权益"⟩
theorem rule_d70e081f13f4_5 (e : Evidence) :
    review check_d70e081f13f4_5 e = .fulfilled ∨ review check_d70e081f13f4_5 e = .exercised ∨
      review check_d70e081f13f4_5 e = .prohibited ↔ occurred check_d70e081f13f4_5 e :=
  event_iff check_d70e081f13f4_5 e
example : tests check_d70e081f13f4_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十六条（节选）　省、市、县人民政府应当鼓励企业事业组织、社会团体和个人，
正向行为及其限定核对
-/
def check_af323d6bc0c2_16 : Rule :=
  ⟨"省、市、县人民政府", .duty, none, "鼓励", "企业事业组织、社会团体和个人"⟩
theorem rule_af323d6bc0c2_16 (e : Evidence) :
    review check_af323d6bc0c2_16 e = .fulfilled ∨ review check_af323d6bc0c2_16 e = .exercised ∨
      review check_af323d6bc0c2_16 e = .prohibited ↔ occurred check_af323d6bc0c2_16 e :=
  event_iff check_af323d6bc0c2_16 e
example : tests check_af323d6bc0c2_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十一条（节选）　新闻媒体应当做好维护未成年人合法权益的宣传工作。
正向行为及其限定核对
-/
def check_af323d6bc0c2_21 : Rule :=
  ⟨"新闻媒体", .duty, none, "做好", "维护未成年人合法权益的宣传工作"⟩
theorem rule_af323d6bc0c2_21 (e : Evidence) :
    review check_af323d6bc0c2_21 e = .fulfilled ∨ review check_af323d6bc0c2_21 e = .exercised ∨
      review check_af323d6bc0c2_21 e = .prohibited ↔ occurred check_af323d6bc0c2_21 e :=
  event_iff check_af323d6bc0c2_21 e
example : tests check_af323d6bc0c2_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十九条（节选）　建立残疾人法律救助工作协调机制，有关部门和单位应当共同做好残疾人法律救助工作。
正向行为及其限定核对
-/
def check_2bc7a145b9b5_29 : Rule :=
  ⟨"建立残疾人法律救助工作协调机制，有关部门和单位", .duty, (some "共同"), "做好", "残疾人法律救助工作"⟩
theorem rule_2bc7a145b9b5_29 (e : Evidence) :
    review check_2bc7a145b9b5_29 e = .fulfilled ∨ review check_2bc7a145b9b5_29 e = .exercised ∨
      review check_2bc7a145b9b5_29 e = .prohibited ↔ occurred check_2bc7a145b9b5_29 e :=
  event_iff check_2bc7a145b9b5_29 e
example : tests check_2bc7a145b9b5_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十六条（节选）　省、市的财政、农业等有关部门应当帮助自治县发展现代农业，
正向行为及其限定核对
-/
def check_4d8ffbd0de34_16 : Rule :=
  ⟨"省、市的财政、农业等有关部门", .duty, none, "帮助", "自治县发展现代农业"⟩
theorem rule_4d8ffbd0de34_16 (e : Evidence) :
    review check_4d8ffbd0de34_16 e = .fulfilled ∨ review check_4d8ffbd0de34_16 e = .exercised ∨
      review check_4d8ffbd0de34_16 e = .prohibited ↔ occurred check_4d8ffbd0de34_16 e :=
  event_iff check_4d8ffbd0de34_16 e
example : tests check_4d8ffbd0de34_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十三条（节选）　省、市教育部门应当帮助自治县发展教育事业。
正向行为及其限定核对
-/
def check_4d8ffbd0de34_23 : Rule :=
  ⟨"省、市教育部门", .duty, none, "帮助", "自治县发展教育事业"⟩
theorem rule_4d8ffbd0de34_23 (e : Evidence) :
    review check_4d8ffbd0de34_23 e = .fulfilled ∨ review check_4d8ffbd0de34_23 e = .exercised ∨
      review check_4d8ffbd0de34_23 e = .prohibited ↔ occurred check_4d8ffbd0de34_23 e :=
  event_iff check_4d8ffbd0de34_23 e
example : tests check_4d8ffbd0de34_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十八条（节选）　汛情紧急或者旱情严重时，各部门、各单位必须服从防汛抗旱指挥机构的防汛抗旱指令，
正向行为及其限定核对
-/
def check_4f3523a4c652_28 : Rule :=
  ⟨"汛情紧急或者旱情严重时，各部门、各单位", .duty, none, "服从", "防汛抗旱指挥机构的防汛抗旱指令"⟩
theorem rule_4f3523a4c652_28 (e : Evidence) :
    review check_4f3523a4c652_28 e = .fulfilled ∨ review check_4f3523a4c652_28 e = .exercised ∨
      review check_4f3523a4c652_28 e = .prohibited ↔ occurred check_4f3523a4c652_28 e :=
  event_iff check_4f3523a4c652_28 e
example : tests check_4f3523a4c652_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第四十三条（节选）　矿长必须具备安全专业知识，
正向行为及其限定核对
-/
def check_8b7aaf407bf8_43 : Rule :=
  ⟨"矿长", .duty, none, "具备", "安全专业知识"⟩
theorem rule_8b7aaf407bf8_43 (e : Evidence) :
    review check_8b7aaf407bf8_43 e = .fulfilled ∨ review check_8b7aaf407bf8_43 e = .exercised ∨
      review check_8b7aaf407bf8_43 e = .prohibited ↔ occurred check_8b7aaf407bf8_43 e :=
  event_iff check_8b7aaf407bf8_43 e
example : tests check_8b7aaf407bf8_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第三十四条（节选）　与防洪有关的水利工程采取承包、租赁、股份制或者股份合作制等方式经营的，经营者必须服从水行政主管部门的统一管理和防汛调度，
正向行为及其限定核对
-/
def check_74cae7631d21_34 : Rule :=
  ⟨"与防洪有关的水利工程采取承包、租赁、股份制或者股份合作制等方式经营的，经营者", .duty, none, "服从", "水行政主管部门的统一管理和防汛调度"⟩
theorem rule_74cae7631d21_34 (e : Evidence) :
    review check_74cae7631d21_34 e = .fulfilled ∨ review check_74cae7631d21_34 e = .exercised ∨
      review check_74cae7631d21_34 e = .prohibited ↔ occurred check_74cae7631d21_34 e :=
  event_iff check_74cae7631d21_34 e
example : tests check_74cae7631d21_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第二十七条（节选）　对信用优良的中介组织及其从业人员，各级人民政府应当给予一定的优惠扶持政策；
正向行为及其限定核对
-/
def check_08781e342b86_27 : Rule :=
  ⟨"对信用优良的中介组织及其从业人员，各级人民政府", .duty, none, "给予", "一定的优惠扶持政策"⟩
theorem rule_08781e342b86_27 (e : Evidence) :
    review check_08781e342b86_27 e = .fulfilled ∨ review check_08781e342b86_27 e = .exercised ∨
      review check_08781e342b86_27 e = .prohibited ↔ occurred check_08781e342b86_27 e :=
  event_iff check_08781e342b86_27 e
example : tests check_08781e342b86_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二十八条（节选）　志愿服务组织和志愿者应当尊重志愿服务对象的人格尊严，
正向行为及其限定核对
-/
def check_64cbf5323ab4_28 : Rule :=
  ⟨"志愿服务组织和志愿者", .duty, none, "尊重", "志愿服务对象的人格尊严"⟩
theorem rule_64cbf5323ab4_28 (e : Evidence) :
    review check_64cbf5323ab4_28 e = .fulfilled ∨ review check_64cbf5323ab4_28 e = .exercised ∨
      review check_64cbf5323ab4_28 e = .prohibited ↔ occurred check_64cbf5323ab4_28 e :=
  event_iff check_64cbf5323ab4_28 e
example : tests check_64cbf5323ab4_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第十三条（节选）　公民、法人和其他组织成立技术贸易单位或者技术贸易服务单位，应当符合本条例第十二条规定的条件，
正向行为及其限定核对
-/
def check_7edd109c8392_13 : Rule :=
  ⟨"公民、法人和其他组织成立技术贸易单位或者技术贸易服务单位，", .duty, none, "符合", "本条例第十二条规定的条件"⟩
theorem rule_7edd109c8392_13 (e : Evidence) :
    review check_7edd109c8392_13 e = .fulfilled ∨ review check_7edd109c8392_13 e = .exercised ∨
      review check_7edd109c8392_13 e = .prohibited ↔ occurred check_7edd109c8392_13 e :=
  event_iff check_7edd109c8392_13 e
example : tests check_7edd109c8392_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第四条（节选）　任何单位和个人应当尊重散居少数民族的风俗习惯，
正向行为及其限定核对
-/
def check_9c78eff26d9c_4 : Rule :=
  ⟨"任何单位和个人", .duty, none, "尊重", "散居少数民族的风俗习惯"⟩
theorem rule_9c78eff26d9c_4 (e : Evidence) :
    review check_9c78eff26d9c_4 e = .fulfilled ∨ review check_9c78eff26d9c_4 e = .exercised ∨
      review check_9c78eff26d9c_4 e = .prohibited ↔ occurred check_9c78eff26d9c_4 e :=
  event_iff check_9c78eff26d9c_4 e
example : tests check_9c78eff26d9c_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第二十三条（节选）　任何单位和个人应当尊重回族等有特殊丧葬习俗民族的丧葬习惯，
正向行为及其限定核对
-/
def check_9c78eff26d9c_23 : Rule :=
  ⟨"任何单位和个人", .duty, none, "尊重", "回族等有特殊丧葬习俗民族的丧葬习惯"⟩
theorem rule_9c78eff26d9c_23 (e : Evidence) :
    review check_9c78eff26d9c_23 e = .fulfilled ∨ review check_9c78eff26d9c_23 e = .exercised ∨
      review check_9c78eff26d9c_23 e = .prohibited ↔ occurred check_9c78eff26d9c_23 e :=
  event_iff check_9c78eff26d9c_23 e
example : tests check_9c78eff26d9c_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第八条（节选）　从事文化市场经营活动的单位和个人，应当符合法律、法规规定的条件，
正向行为及其限定核对
-/
def check_808fd3eea8c1_8 : Rule :=
  ⟨"从事文化市场经营活动的单位和个人，", .duty, none, "符合", "法律、法规规定的条件"⟩
theorem rule_808fd3eea8c1_8 (e : Evidence) :
    review check_808fd3eea8c1_8 e = .fulfilled ∨ review check_808fd3eea8c1_8 e = .exercised ∨
      review check_808fd3eea8c1_8 e = .prohibited ↔ occurred check_808fd3eea8c1_8 e :=
  event_iff check_808fd3eea8c1_8 e
example : tests check_808fd3eea8c1_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第七条（节选）　企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，
正向行为及其限定核对
-/
def check_20b8f0a91543_7 : Rule :=
  ⟨"企业事业单位、社会团体、其他组织和个人", .duty, (some "积极"), "参与", "文明行为促进工作"⟩
theorem rule_20b8f0a91543_7 (e : Evidence) :
    review check_20b8f0a91543_7 e = .fulfilled ∨ review check_20b8f0a91543_7 e = .exercised ∨
      review check_20b8f0a91543_7 e = .prohibited ↔ occurred check_20b8f0a91543_7 e :=
  event_iff check_20b8f0a91543_7 e
example : tests check_20b8f0a91543_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第十六条（节选）　选举日期确定后，推迟选举的，在推迟时间内取得选民资格的村民应当列入选民名单。
正向行为及其限定核对
-/
def check_444f7ceef8f3_16 : Rule :=
  ⟨"选举日期确定后，推迟选举的，在推迟时间内取得选民资格的村民", .duty, none, "列入", "选民名单"⟩
theorem rule_444f7ceef8f3_16 (e : Evidence) :
    review check_444f7ceef8f3_16 e = .fulfilled ∨ review check_444f7ceef8f3_16 e = .exercised ∨
      review check_444f7ceef8f3_16 e = .prohibited ↔ occurred check_444f7ceef8f3_16 e :=
  event_iff check_444f7ceef8f3_16 e
example : tests check_444f7ceef8f3_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二十条（节选）　申请领取林木种子经营许可证的单位或者个人，应当具备《种子法》规定的条件，
正向行为及其限定核对
-/
def check_ad0f5e45c51b_20 : Rule :=
  ⟨"申请领取林木种子经营许可证的单位或者个人，", .duty, none, "具备", "《种子法》规定的条件"⟩
theorem rule_ad0f5e45c51b_20 (e : Evidence) :
    review check_ad0f5e45c51b_20 e = .fulfilled ∨ review check_ad0f5e45c51b_20 e = .exercised ∨
      review check_ad0f5e45c51b_20 e = .prohibited ↔ occurred check_ad0f5e45c51b_20 e :=
  event_iff check_ad0f5e45c51b_20 e
example : tests check_ad0f5e45c51b_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二十五条（节选）　林业行政主管部门为实施《种子法》和本条例，可以检查林木种子生产、经营、贮藏场所，
可选行为及其限定核对
-/
def check_ad0f5e45c51b_25 : Rule :=
  ⟨"林业行政主管部门为实施《种子法》和本条例，", .option, none, "检查", "林木种子生产、经营、贮藏场所"⟩
theorem rule_ad0f5e45c51b_25 (e : Evidence) :
    review check_ad0f5e45c51b_25 e = .fulfilled ∨ review check_ad0f5e45c51b_25 e = .exercised ∨
      review check_ad0f5e45c51b_25 e = .prohibited ↔ occurred check_ad0f5e45c51b_25 e :=
  event_iff check_ad0f5e45c51b_25 e
example : tests check_ad0f5e45c51b_25 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十七条（节选）　机关、团体、企业事业单位和其他组织应当加强建设工程、科学技术研究、试制产品以及其他技术项目档案的收集、整理和归档，
正向行为及其限定核对
-/
def check_d721387f8041_17 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", .duty, none, "加强", "建设工程、科学技术研究、试制产品以及其他技术项目档案的收集、整理和归档"⟩
theorem rule_d721387f8041_17 (e : Evidence) :
    review check_d721387f8041_17 e = .fulfilled ∨ review check_d721387f8041_17 e = .exercised ∨
      review check_d721387f8041_17 e = .prohibited ↔ occurred check_d721387f8041_17 e :=
  event_iff check_d721387f8041_17 e
example : tests check_d721387f8041_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第二十九条（节选）　民办学校教师和公办学校教师流动时，其工龄和教龄均应连续计算，有关部门或者组织应当予以保障和提供服务。
正向行为及其限定核对
-/
def check_91b213a26f54_29 : Rule :=
  ⟨"民办学校教师和公办学校教师流动时，其工龄和教龄均应连续计算，有关部门或者组织", .duty, none, "予以", "保障和提供服务"⟩
theorem rule_91b213a26f54_29 (e : Evidence) :
    review check_91b213a26f54_29 e = .fulfilled ∨ review check_91b213a26f54_29 e = .exercised ∨
      review check_91b213a26f54_29 e = .prohibited ↔ occurred check_91b213a26f54_29 e :=
  event_iff check_91b213a26f54_29 e
example : tests check_91b213a26f54_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十条（节选）　省、市、县人民政府及其有关部门应当做好寒潮、暴雪、低温灾害防御，
正向行为及其限定核对
-/
def check_bb2b6795256d_10 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", .duty, none, "做好", "寒潮、暴雪、低温灾害防御"⟩
theorem rule_bb2b6795256d_10 (e : Evidence) :
    review check_bb2b6795256d_10 e = .fulfilled ∨ review check_bb2b6795256d_10 e = .exercised ∨
      review check_bb2b6795256d_10 e = .prohibited ↔ occurred check_bb2b6795256d_10 e :=
  event_iff check_bb2b6795256d_10 e
example : tests check_bb2b6795256d_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二十三条（节选）　省、市、县人民政府及其有关部门应当优化调整河流源头区、饮用水水源保护区和水源涵养区的产业结构，
正向行为及其限定核对
-/
def check_f7223c0aa50d_23 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", .duty, none, "优化", "调整河流源头区、饮用水水源保护区和水源涵养区的产业结构"⟩
theorem rule_f7223c0aa50d_23 (e : Evidence) :
    review check_f7223c0aa50d_23 e = .fulfilled ∨ review check_f7223c0aa50d_23 e = .exercised ∨
      review check_f7223c0aa50d_23 e = .prohibited ↔ occurred check_f7223c0aa50d_23 e :=
  event_iff check_f7223c0aa50d_23 e
example : tests check_f7223c0aa50d_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三十四条（节选）　编制水土保持方案报告书的生产建设项目，生产建设单位应当委托具有相应资质的监理单位，
正向行为及其限定核对
-/
def check_f7223c0aa50d_34 : Rule :=
  ⟨"编制水土保持方案报告书的生产建设项目，生产建设单位", .duty, none, "委托", "具有相应资质的监理单位"⟩
theorem rule_f7223c0aa50d_34 (e : Evidence) :
    review check_f7223c0aa50d_34 e = .fulfilled ∨ review check_f7223c0aa50d_34 e = .exercised ∨
      review check_f7223c0aa50d_34 e = .prohibited ↔ occurred check_f7223c0aa50d_34 e :=
  event_iff check_f7223c0aa50d_34 e
example : tests check_f7223c0aa50d_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第十四条（节选）　重要河段、大中型闸坝、大中型水库（水电站）和承担重要防汛任务的小型水库、城市防洪工程及易发水旱灾害的旅游景区，其管理单位应当设立水文测站或者设置水文监测设施，
正向行为及其限定核对
-/
def check_5448d1d67fce_14 : Rule :=
  ⟨"重要河段、大中型闸坝、大中型水库（水电站）和承担重要防汛任务的小型水库、城市防洪工程及易发水旱灾害的旅游景区，其管理单位", .duty, none, "设立", "水文测站或者设置水文监测设施"⟩
theorem rule_5448d1d67fce_14 (e : Evidence) :
    review check_5448d1d67fce_14 e = .fulfilled ∨ review check_5448d1d67fce_14 e = .exercised ∨
      review check_5448d1d67fce_14 e = .prohibited ↔ occurred check_5448d1d67fce_14 e :=
  event_iff check_5448d1d67fce_14 e
example : tests check_5448d1d67fce_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第二十八条（节选）　报刊、广播电视、互联网等媒体应当承担公益法治宣传责任，
正向行为及其限定核对
-/
def check_5723ff26baf8_28 : Rule :=
  ⟨"报刊、广播电视、互联网等媒体", .duty, none, "承担", "公益法治宣传责任"⟩
theorem rule_5723ff26baf8_28 (e : Evidence) :
    review check_5723ff26baf8_28 e = .fulfilled ∨ review check_5723ff26baf8_28 e = .exercised ∨
      review check_5723ff26baf8_28 e = .prohibited ↔ occurred check_5723ff26baf8_28 e :=
  event_iff check_5723ff26baf8_28 e
example : tests check_5723ff26baf8_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十六条（节选）　经营者不得强迫消费者购买商品或者接受服务，
禁止行为与对象同案核对
-/
def check_7a9adcfda7c8_16 : Rule :=
  ⟨"经营者", .ban, none, "强迫", "消费者购买商品或者接受服务"⟩
theorem rule_7a9adcfda7c8_16 (e : Evidence) :
    review check_7a9adcfda7c8_16 e = .fulfilled ∨ review check_7a9adcfda7c8_16 e = .exercised ∨
      review check_7a9adcfda7c8_16 e = .prohibited ↔ occurred check_7a9adcfda7c8_16 e :=
  event_iff check_7a9adcfda7c8_16 e
example : tests check_7a9adcfda7c8_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十一条（节选）　经有关行政管理部门或者消费者协会调解达成的协议，当事人可以依法申请司法确认。
可选行为及其限定核对
-/
def check_7a9adcfda7c8_51 : Rule :=
  ⟨"经有关行政管理部门或者消费者协会调解达成的协议，当事人", .option, (some "依法"), "申请", "司法确认"⟩
theorem rule_7a9adcfda7c8_51 (e : Evidence) :
    review check_7a9adcfda7c8_51 e = .fulfilled ∨ review check_7a9adcfda7c8_51 e = .exercised ∨
      review check_7a9adcfda7c8_51 e = .prohibited ↔ occurred check_7a9adcfda7c8_51 e :=
  event_iff check_7a9adcfda7c8_51 e
example : tests check_7a9adcfda7c8_51 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十七条（节选）　清真食品生产经营单位名称、字号和清真食品的名称、标志、包装、广告，不得含有民族禁忌的文字和图像。
禁止行为与对象同案核对
-/
def check_1fad915e71b0_17 : Rule :=
  ⟨"清真食品生产经营单位名称、字号和清真食品的名称、标志、包装、广告，", .ban, none, "含有", "民族禁忌的文字和图像"⟩
theorem rule_1fad915e71b0_17 (e : Evidence) :
    review check_1fad915e71b0_17 e = .fulfilled ∨ review check_1fad915e71b0_17 e = .exercised ∨
      review check_1fad915e71b0_17 e = .prohibited ↔ occurred check_1fad915e71b0_17 e :=
  event_iff check_1fad915e71b0_17 e
example : tests check_1fad915e71b0_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十三条（节选）　每个公民都应当自觉维护公共卫生，
正向行为及其限定核对
-/
def check_e67428e3329d_13 : Rule :=
  ⟨"每个公民都", .duty, (some "自觉"), "维护", "公共卫生"⟩
theorem rule_e67428e3329d_13 (e : Evidence) :
    review check_e67428e3329d_13 e = .fulfilled ∨ review check_e67428e3329d_13 e = .exercised ∨
      review check_e67428e3329d_13 e = .prohibited ↔ occurred check_e67428e3329d_13 e :=
  event_iff check_e67428e3329d_13 e
example : tests check_e67428e3329d_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第六十六条（节选）　业主行使权利不得危及建筑物的安全，
禁止行为与对象同案核对
-/
def check_c717c743a0b1_66 : Rule :=
  ⟨"业主行使权利", .ban, none, "危及", "建筑物的安全"⟩
theorem rule_c717c743a0b1_66 (e : Evidence) :
    review check_c717c743a0b1_66 e = .fulfilled ∨ review check_c717c743a0b1_66 e = .exercised ∨
      review check_c717c743a0b1_66 e = .prohibited ↔ occurred check_c717c743a0b1_66 e :=
  event_iff check_c717c743a0b1_66 e
example : tests check_c717c743a0b1_66 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第十条（节选）　供水单位和涉水产品生产单位，应当配备专职或者兼职卫生管理人员，
正向行为及其限定核对
-/
def check_cbdfd8f27e8b_10 : Rule :=
  ⟨"供水单位和涉水产品生产单位，", .duty, none, "配备", "专职或者兼职卫生管理人员"⟩
theorem rule_cbdfd8f27e8b_10 (e : Evidence) :
    review check_cbdfd8f27e8b_10 e = .fulfilled ∨ review check_cbdfd8f27e8b_10 e = .exercised ∨
      review check_cbdfd8f27e8b_10 e = .prohibited ↔ occurred check_cbdfd8f27e8b_10 e :=
  event_iff check_cbdfd8f27e8b_10 e
example : tests check_cbdfd8f27e8b_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第十条（节选）　从事出租、出售电信管道的经营者，必须具有电信管理机构核发的经营基础电信业务许可证。
正向行为及其限定核对
-/
def check_d7c453eee350_10 : Rule :=
  ⟨"从事出租、出售电信管道的经营者，", .duty, none, "具有", "电信管理机构核发的经营基础电信业务许可证"⟩
theorem rule_d7c453eee350_10 (e : Evidence) :
    review check_d7c453eee350_10 e = .fulfilled ∨ review check_d7c453eee350_10 e = .exercised ∨
      review check_d7c453eee350_10 e = .prohibited ↔ occurred check_d7c453eee350_10 e :=
  event_iff check_d7c453eee350_10 e
example : tests check_d7c453eee350_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第十八条（节选）　石油勘探开发单位在勘探开发活动中应当保证饮用水源保护区、自然保护区、风景名胜区、重要渔业养殖区、盐业生产区等区域不受污染和破坏。
正向行为及其限定核对
-/
def check_3003a132e844_18 : Rule :=
  ⟨"石油勘探开发单位在勘探开发活动中", .duty, none, "保证", "饮用水源保护区、自然保护区、风景名胜区、重要渔业养殖区、盐业生产区等区域不受污染和破坏"⟩
theorem rule_3003a132e844_18 (e : Evidence) :
    review check_3003a132e844_18 e = .fulfilled ∨ review check_3003a132e844_18 e = .exercised ∨
      review check_3003a132e844_18 e = .prohibited ↔ occurred check_3003a132e844_18 e :=
  event_iff check_3003a132e844_18 e
example : tests check_3003a132e844_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十一条（节选）　科协应当组织学会、协会、研究会有序承接政府委托工作或者科技类公共服务职能，
正向行为及其限定核对
-/
def check_a273af02f0cb_21 : Rule :=
  ⟨"科协", .duty, none, "组织", "学会、协会、研究会有序承接政府委托工作或者科技类公共服务职能"⟩
theorem rule_a273af02f0cb_21 (e : Evidence) :
    review check_a273af02f0cb_21 e = .fulfilled ∨ review check_a273af02f0cb_21 e = .exercised ∨
      review check_a273af02f0cb_21 e = .prohibited ↔ occurred check_a273af02f0cb_21 e :=
  event_iff check_a273af02f0cb_21 e
example : tests check_a273af02f0cb_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十七条（节选）　新型研发机构在承担政府项目、引进和培养人才、申请建设用地、投资融资服务等方面可以参照适用科研事业单位相关优惠政策。
可选行为及其限定核对
-/
def check_7cb127f765c1_17 : Rule :=
  ⟨"新型研发机构在承担政府项目、引进和培养人才、申请建设用地、投资融资服务等方面", .option, none, "参照", "适用科研事业单位相关优惠政策"⟩
theorem rule_7cb127f765c1_17 (e : Evidence) :
    review check_7cb127f765c1_17 e = .fulfilled ∨ review check_7cb127f765c1_17 e = .exercised ∨
      review check_7cb127f765c1_17 e = .prohibited ↔ occurred check_7cb127f765c1_17 e :=
  event_iff check_7cb127f765c1_17 e
example : tests check_7cb127f765c1_17 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十二条（节选）　对老、幼、病、残等特殊人群以及处于学校、体育场馆、影剧院等特殊场所和通信、广播、电视盲区以及偏远地区的人群，应当采取足以使其周知的有效发布方式。
正向行为及其限定核对
-/
def check_d8ce8b1f2201_32 : Rule :=
  ⟨"对老、幼、病、残等特殊人群以及处于学校、体育场馆、影剧院等特殊场所和通信、广播、电视盲区以及偏远地区的人群，", .duty, none, "采取", "足以使其周知的有效发布方式"⟩
theorem rule_d8ce8b1f2201_32 (e : Evidence) :
    review check_d8ce8b1f2201_32 e = .fulfilled ∨ review check_d8ce8b1f2201_32 e = .exercised ∨
      review check_d8ce8b1f2201_32 e = .prohibited ↔ occurred check_d8ce8b1f2201_32 e :=
  event_iff check_d8ce8b1f2201_32 e
example : tests check_d8ce8b1f2201_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第二十二条（节选）　国家机关办公建筑和大型公共建筑应当安装分类分项（电耗量、水耗量、供热消耗量、燃气消耗量等）用能计量装置，
正向行为及其限定核对
-/
def check_bed2fa4b6c06_22 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑", .duty, none, "安装", "分类分项（电耗量、水耗量、供热消耗量、燃气消耗量等）用能计量装置"⟩
theorem rule_bed2fa4b6c06_22 (e : Evidence) :
    review check_bed2fa4b6c06_22 e = .fulfilled ∨ review check_bed2fa4b6c06_22 e = .exercised ∨
      review check_bed2fa4b6c06_22 e = .prohibited ↔ occurred check_bed2fa4b6c06_22 e :=
  event_iff check_bed2fa4b6c06_22 e
example : tests check_bed2fa4b6c06_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第十三条（节选）　推荐代表候选人，应当填写推荐表，
正向行为及其限定核对
-/
def check_9fd599223f74_13 : Rule :=
  ⟨"推荐代表候选人，", .duty, none, "填写", "推荐表"⟩
theorem rule_9fd599223f74_13 (e : Evidence) :
    review check_9fd599223f74_13 e = .fulfilled ∨ review check_9fd599223f74_13 e = .exercised ∨
      review check_9fd599223f74_13 e = .prohibited ↔ occurred check_9fd599223f74_13 e :=
  event_iff check_9fd599223f74_13 e
example : tests check_9fd599223f74_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十八条（节选）　省、市、县人民政府应当优化教育经费支出结构，
正向行为及其限定核对
-/
def check_b0b24fbeb586_48 : Rule :=
  ⟨"省、市、县人民政府", .duty, none, "优化", "教育经费支出结构"⟩
theorem rule_b0b24fbeb586_48 (e : Evidence) :
    review check_b0b24fbeb586_48 e = .fulfilled ∨ review check_b0b24fbeb586_48 e = .exercised ∨
      review check_b0b24fbeb586_48 e = .prohibited ↔ occurred check_b0b24fbeb586_48 e :=
  event_iff check_b0b24fbeb586_48 e
example : tests check_b0b24fbeb586_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十条（节选）　以水为主要原料生产纯净水、矿泉水和饮料的企业，应当采用节约用水工艺和技术，
正向行为及其限定核对
-/
def check_cb89febb3c18_20 : Rule :=
  ⟨"以水为主要原料生产纯净水、矿泉水和饮料的企业，", .duty, none, "采用", "节约用水工艺和技术"⟩
theorem rule_cb89febb3c18_20 (e : Evidence) :
    review check_cb89febb3c18_20 e = .fulfilled ∨ review check_cb89febb3c18_20 e = .exercised ∨
      review check_cb89febb3c18_20 e = .prohibited ↔ occurred check_cb89febb3c18_20 e :=
  event_iff check_cb89febb3c18_20 e
example : tests check_cb89febb3c18_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十三条（节选）　游泳、洗浴、洗车、高尔夫球场等特殊用水行业应当采用低耗水、循环用水等节水技术、设备或者设施。
正向行为及其限定核对
-/
def check_cb89febb3c18_23 : Rule :=
  ⟨"游泳、洗浴、洗车、高尔夫球场等特殊用水行业", .duty, none, "采用", "低耗水、循环用水等节水技术、设备或者设施"⟩
theorem rule_cb89febb3c18_23 (e : Evidence) :
    review check_cb89febb3c18_23 e = .fulfilled ∨ review check_cb89febb3c18_23 e = .exercised ∨
      review check_cb89febb3c18_23 e = .prohibited ↔ occurred check_cb89febb3c18_23 e :=
  event_iff check_cb89febb3c18_23 e
example : tests check_cb89febb3c18_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第四条（节选）　信息系统运营、使用单位应当保障计算机及其相关和配套的设备、设施（含网络）安全，
正向行为及其限定核对
-/
def check_f66d40c6aacc_4 : Rule :=
  ⟨"信息系统运营、使用单位", .duty, none, "保障", "计算机及其相关和配套的设备、设施（含网络）安全"⟩
theorem rule_f66d40c6aacc_4 (e : Evidence) :
    review check_f66d40c6aacc_4 e = .fulfilled ∨ review check_f66d40c6aacc_4 e = .exercised ∨
      review check_f66d40c6aacc_4 e = .prohibited ↔ occurred check_f66d40c6aacc_4 e :=
  event_iff check_f66d40c6aacc_4 e
example : tests check_f66d40c6aacc_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十三条（节选）　从事测评业务的机构和人员应当符合国家规定的条件。
正向行为及其限定核对
-/
def check_f66d40c6aacc_13 : Rule :=
  ⟨"从事测评业务的机构和人员", .duty, none, "符合", "国家规定的条件"⟩
theorem rule_f66d40c6aacc_13 (e : Evidence) :
    review check_f66d40c6aacc_13 e = .fulfilled ∨ review check_f66d40c6aacc_13 e = .exercised ∨
      review check_f66d40c6aacc_13 e = .prohibited ↔ occurred check_f66d40c6aacc_13 e :=
  event_iff check_f66d40c6aacc_13 e
example : tests check_f66d40c6aacc_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第四十四条（节选）　道路运输经营者应当使用符合国家规定的客票、货票等票据，
正向行为及其限定核对
-/
def check_6d5bdf5144eb_44 : Rule :=
  ⟨"道路运输经营者", .duty, none, "使用", "符合国家规定的客票、货票等票据"⟩
theorem rule_6d5bdf5144eb_44 (e : Evidence) :
    review check_6d5bdf5144eb_44 e = .fulfilled ∨ review check_6d5bdf5144eb_44 e = .exercised ∨
      review check_6d5bdf5144eb_44 e = .prohibited ↔ occurred check_6d5bdf5144eb_44 e :=
  event_iff check_6d5bdf5144eb_44 e
example : tests check_6d5bdf5144eb_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第三十七条（节选）　省、市、县人民代表大会常务委员会应当推动本级人民政府，
正向行为及其限定核对
-/
def check_1310e570443d_37 : Rule :=
  ⟨"省、市、县人民代表大会常务委员会", .duty, none, "推动", "本级人民政府"⟩
theorem rule_1310e570443d_37 (e : Evidence) :
    review check_1310e570443d_37 e = .fulfilled ∨ review check_1310e570443d_37 e = .exercised ∨
      review check_1310e570443d_37 e = .prohibited ↔ occurred check_1310e570443d_37 e :=
  event_iff check_1310e570443d_37 e
example : tests check_1310e570443d_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十二条（节选）　申请食品小作坊许可证应当具备本条例第四十一条第一项至第四项的规定条件，
正向行为及其限定核对
-/
def check_7eb974fe22eb_42 : Rule :=
  ⟨"申请食品小作坊许可证", .duty, none, "具备", "本条例第四十一条第一项至第四项的规定条件"⟩
theorem rule_7eb974fe22eb_42 (e : Evidence) :
    review check_7eb974fe22eb_42 e = .fulfilled ∨ review check_7eb974fe22eb_42 e = .exercised ∨
      review check_7eb974fe22eb_42 e = .prohibited ↔ occurred check_7eb974fe22eb_42 e :=
  event_iff check_7eb974fe22eb_42 e
example : tests check_7eb974fe22eb_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十六条（节选）　申请小餐饮经营许可证应当具备本条例第四十五条第一项至第四项规定的条件，
正向行为及其限定核对
-/
def check_7eb974fe22eb_46 : Rule :=
  ⟨"申请小餐饮经营许可证", .duty, none, "具备", "本条例第四十五条第一项至第四项规定的条件"⟩
theorem rule_7eb974fe22eb_46 (e : Evidence) :
    review check_7eb974fe22eb_46 e = .fulfilled ∨ review check_7eb974fe22eb_46 e = .exercised ∨
      review check_7eb974fe22eb_46 e = .prohibited ↔ occurred check_7eb974fe22eb_46 e :=
  event_iff check_7eb974fe22eb_46 e
example : tests check_7eb974fe22eb_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十九条（节选）　申请小食杂店经营许可证应当具备本条例第四十八条第一项至第三项规定的条件，
正向行为及其限定核对
-/
def check_7eb974fe22eb_49 : Rule :=
  ⟨"申请小食杂店经营许可证", .duty, none, "具备", "本条例第四十八条第一项至第三项规定的条件"⟩
theorem rule_7eb974fe22eb_49 (e : Evidence) :
    review check_7eb974fe22eb_49 e = .fulfilled ∨ review check_7eb974fe22eb_49 e = .exercised ∨
      review check_7eb974fe22eb_49 e = .prohibited ↔ occurred check_7eb974fe22eb_49 e :=
  event_iff check_7eb974fe22eb_49 e
example : tests check_7eb974fe22eb_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
