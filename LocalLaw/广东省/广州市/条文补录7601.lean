import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第五条（节选）　任何单位和个人不得干预仲裁裁决，
禁止行为与对象同案核对
-/
def check_30f6a0731878_5 : Rule :=
  ⟨"任何单位和个人", .ban, none, "干预", "仲裁裁决"⟩
theorem rule_30f6a0731878_5 (e : Evidence) :
    review check_30f6a0731878_5 e = .fulfilled ∨ review check_30f6a0731878_5 e = .exercised ∨
      review check_30f6a0731878_5 e = .prohibited ↔ occurred check_30f6a0731878_5 e :=
  event_iff check_30f6a0731878_5 e
example : tests check_30f6a0731878_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三十八条（节选）　市外事以及发展和改革、商务、国有资产监督管理、知识产权保护、港务等部门应当宣传推广仲裁制度在商事争议解决中的作用，
正向行为及其限定核对
-/
def check_30f6a0731878_38 : Rule :=
  ⟨"市外事以及发展和改革、商务、国有资产监督管理、知识产权保护、港务等部门", .duty, none, "宣传", "推广仲裁制度在商事争议解决中的作用"⟩
theorem rule_30f6a0731878_38 (e : Evidence) :
    review check_30f6a0731878_38 e = .fulfilled ∨ review check_30f6a0731878_38 e = .exercised ∨
      review check_30f6a0731878_38 e = .prohibited ↔ occurred check_30f6a0731878_38 e :=
  event_iff check_30f6a0731878_38 e
example : tests check_30f6a0731878_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第二十一条（节选）　离开原单位求职的专业技术人员、管理人员，不得泄露国家机密，
禁止行为与对象同案核对
-/
def check_ae28ce52073e_21 : Rule :=
  ⟨"离开原单位求职的专业技术人员、管理人员，", .ban, none, "泄露", "国家机密"⟩
theorem rule_ae28ce52073e_21 (e : Evidence) :
    review check_ae28ce52073e_21 e = .fulfilled ∨ review check_ae28ce52073e_21 e = .exercised ∨
      review check_ae28ce52073e_21 e = .prohibited ↔ occurred check_ae28ce52073e_21 e :=
  event_iff check_ae28ce52073e_21 e
example : tests check_ae28ce52073e_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第七十三条（节选）　市、区人民政府及其有关部门应当依法开展清理整顿、专项整治等活动，
正向行为及其限定核对
-/
def check_0b518ae15e59_73 : Rule :=
  ⟨"市、区人民政府及其有关部门", .duty, (some "依法"), "开展", "清理整顿、专项整治等活动"⟩
theorem rule_0b518ae15e59_73 (e : Evidence) :
    review check_0b518ae15e59_73 e = .fulfilled ∨ review check_0b518ae15e59_73 e = .exercised ∨
      review check_0b518ae15e59_73 e = .prohibited ↔ occurred check_0b518ae15e59_73 e :=
  event_iff check_0b518ae15e59_73 e
example : tests check_0b518ae15e59_73 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十一条（节选）　镇人民政府、街道办事处应当明确专门工作机构或者人员，
正向行为及其限定核对
-/
def check_d6ee9170b8fc_61 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, none, "明确", "专门工作机构或者人员"⟩
theorem rule_d6ee9170b8fc_61 (e : Evidence) :
    review check_d6ee9170b8fc_61 e = .fulfilled ∨ review check_d6ee9170b8fc_61 e = .exercised ∨
      review check_d6ee9170b8fc_61 e = .prohibited ↔ occurred check_d6ee9170b8fc_61 e :=
  event_iff check_d6ee9170b8fc_61 e
example : tests check_d6ee9170b8fc_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十二条（节选）　考核的结果应当纳入各级政府、政府部门及其领导干部综合绩效考核，
正向行为及其限定核对
-/
def check_d6ee9170b8fc_62 : Rule :=
  ⟨"考核的结果", .duty, none, "纳入", "各级政府、政府部门及其领导干部综合绩效考核"⟩
theorem rule_d6ee9170b8fc_62 (e : Evidence) :
    review check_d6ee9170b8fc_62 e = .fulfilled ∨ review check_d6ee9170b8fc_62 e = .exercised ∨
      review check_d6ee9170b8fc_62 e = .prohibited ↔ occurred check_d6ee9170b8fc_62 e :=
  event_iff check_d6ee9170b8fc_62 e
example : tests check_d6ee9170b8fc_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第二十条（节选）　公共图书馆应当加强对地方文献的搜集、整理和保护，
正向行为及其限定核对
-/
def check_c0555304d246_20 : Rule :=
  ⟨"公共图书馆", .duty, none, "加强", "对地方文献的搜集、整理和保护"⟩
theorem rule_c0555304d246_20 (e : Evidence) :
    review check_c0555304d246_20 e = .fulfilled ∨ review check_c0555304d246_20 e = .exercised ∨
      review check_c0555304d246_20 e = .prohibited ↔ occurred check_c0555304d246_20 e :=
  event_iff check_c0555304d246_20 e
example : tests check_c0555304d246_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第十四条（节选）　客运服务设施建设工程项目的设计和施工，应当严格执行国家和省、市有关规定以及技术标准。
正向行为及其限定核对
-/
def check_ac70a1a9a5c4_14 : Rule :=
  ⟨"客运服务设施建设工程项目的设计和施工，", .duty, (some "严格"), "执行", "国家和省、市有关规定以及技术标准"⟩
theorem rule_ac70a1a9a5c4_14 (e : Evidence) :
    review check_ac70a1a9a5c4_14 e = .fulfilled ∨ review check_ac70a1a9a5c4_14 e = .exercised ∨
      review check_ac70a1a9a5c4_14 e = .prohibited ↔ occurred check_ac70a1a9a5c4_14 e :=
  event_iff check_ac70a1a9a5c4_14 e
example : tests check_ac70a1a9a5c4_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第五十九条（节选）　园林行政主管部门可以委托符合《中华人民共和国行政处罚法》规定条件的公园管理机构，
可选行为及其限定核对
-/
def check_7f49e8eb3eca_59 : Rule :=
  ⟨"园林行政主管部门", .option, none, "委托", "符合《中华人民共和国行政处罚法》规定条件的公园管理机构"⟩
theorem rule_7f49e8eb3eca_59 (e : Evidence) :
    review check_7f49e8eb3eca_59 e = .fulfilled ∨ review check_7f49e8eb3eca_59 e = .exercised ∨
      review check_7f49e8eb3eca_59 e = .prohibited ↔ occurred check_7f49e8eb3eca_59 e :=
  event_iff check_7f49e8eb3eca_59 e
example : tests check_7f49e8eb3eca_59 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十三条（节选）　电力、水务、燃气、通信、公共交通以及城市基础设施服务等公共企业事业单位和社会组织在老年人出行、就医、消费、文娱、办事等日常生活时，不得强制老年人使用智能手机、网络预约等智能技术，
禁止行为与对象同案核对
-/
def check_9082bdd79955_63 : Rule :=
  ⟨"电力、水务、燃气、通信、公共交通以及城市基础设施服务等公共企业事业单位和社会组织在老年人出行、就医、消费、文娱、办事等日常生活时，", .ban, none, "强制", "老年人使用智能手机、网络预约等智能技术"⟩
theorem rule_9082bdd79955_63 (e : Evidence) :
    review check_9082bdd79955_63 e = .fulfilled ∨ review check_9082bdd79955_63 e = .exercised ∨
      review check_9082bdd79955_63 e = .prohibited ↔ occurred check_9082bdd79955_63 e :=
  event_iff check_9082bdd79955_63 e
example : tests check_9082bdd79955_63 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第二十六条（节选）　参加劳动关系集体协商和申请、参加集体协商争议调停的劳动者的合法权益受法律保护，无正当理由，用人单位不得调整其工作岗位、免除其职务、降低其职级或者工资福利待遇、解除其劳动合同。
禁止行为与对象同案核对
-/
def check_a711f98c7327_26 : Rule :=
  ⟨"参加劳动关系集体协商和申请、参加集体协商争议调停的劳动者的合法权益受法律保护，无正当理由，用人单位", .ban, none, "调整", "其工作岗位、免除其职务、降低其职级或者工资福利待遇、解除其劳动合同"⟩
theorem rule_a711f98c7327_26 (e : Evidence) :
    review check_a711f98c7327_26 e = .fulfilled ∨ review check_a711f98c7327_26 e = .exercised ∨
      review check_a711f98c7327_26 e = .prohibited ↔ occurred check_a711f98c7327_26 e :=
  event_iff check_a711f98c7327_26 e
example : tests check_a711f98c7327_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二十八条（节选）　编制、修改乡村设计应当纳入村庄规划一并审批。
正向行为及其限定核对
-/
def check_394abda6a156_28 : Rule :=
  ⟨"编制、修改乡村设计", .duty, none, "纳入", "村庄规划一并审批"⟩
theorem rule_394abda6a156_28 (e : Evidence) :
    review check_394abda6a156_28 e = .fulfilled ∨ review check_394abda6a156_28 e = .exercised ∨
      review check_394abda6a156_28 e = .prohibited ↔ occurred check_394abda6a156_28 e :=
  event_iff check_394abda6a156_28 e
example : tests check_394abda6a156_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第九条（节选）　本市巡游出租汽车客运行业协会应当加强行业自律，
正向行为及其限定核对
-/
def check_78c65d315673_9 : Rule :=
  ⟨"本市巡游出租汽车客运行业协会", .duty, none, "加强", "行业自律"⟩
theorem rule_78c65d315673_9 (e : Evidence) :
    review check_78c65d315673_9 e = .fulfilled ∨ review check_78c65d315673_9 e = .exercised ∨
      review check_78c65d315673_9 e = .prohibited ↔ occurred check_78c65d315673_9 e :=
  event_iff check_78c65d315673_9 e
example : tests check_78c65d315673_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三十条（节选）　夜景照明和路灯照明设施的设置单位、管理单位应当保持照明设施的完好、整洁，
正向行为及其限定核对
-/
def check_96bfb17d468d_30 : Rule :=
  ⟨"夜景照明和路灯照明设施的设置单位、管理单位", .duty, none, "保持", "照明设施的完好、整洁"⟩
theorem rule_96bfb17d468d_30 (e : Evidence) :
    review check_96bfb17d468d_30 e = .fulfilled ∨ review check_96bfb17d468d_30 e = .exercised ∨
      review check_96bfb17d468d_30 e = .prohibited ↔ occurred check_96bfb17d468d_30 e :=
  event_iff check_96bfb17d468d_30 e
example : tests check_96bfb17d468d_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三十八条（节选）　从事车辆清洗、维修经营活动，应当保持场所整洁，
正向行为及其限定核对
-/
def check_96bfb17d468d_38 : Rule :=
  ⟨"从事车辆清洗、维修经营活动，", .duty, none, "保持", "场所整洁"⟩
theorem rule_96bfb17d468d_38 (e : Evidence) :
    review check_96bfb17d468d_38 e = .fulfilled ∨ review check_96bfb17d468d_38 e = .exercised ∨
      review check_96bfb17d468d_38 e = .prohibited ↔ occurred check_96bfb17d468d_38 e :=
  event_iff check_96bfb17d468d_38 e
example : tests check_96bfb17d468d_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十条（节选）　居民饲养宠物不得影响公共场所环境卫生，
禁止行为与对象同案核对
-/
def check_96bfb17d468d_40 : Rule :=
  ⟨"居民饲养宠物", .ban, none, "影响", "公共场所环境卫生"⟩
theorem rule_96bfb17d468d_40 (e : Evidence) :
    review check_96bfb17d468d_40 e = .fulfilled ∨ review check_96bfb17d468d_40 e = .exercised ∨
      review check_96bfb17d468d_40 e = .prohibited ↔ occurred check_96bfb17d468d_40 e :=
  event_iff check_96bfb17d468d_40 e
example : tests check_96bfb17d468d_40 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三条（节选）　幼儿园工作应当贯彻党和国家教育方针，
正向行为及其限定核对
-/
def check_9d783a2744d0_3 : Rule :=
  ⟨"幼儿园工作", .duty, none, "贯彻", "党和国家教育方针"⟩
theorem rule_9d783a2744d0_3 (e : Evidence) :
    review check_9d783a2744d0_3 e = .fulfilled ∨ review check_9d783a2744d0_3 e = .exercised ∨
      review check_9d783a2744d0_3 e = .prohibited ↔ occurred check_9d783a2744d0_3 e :=
  event_iff check_9d783a2744d0_3 e
example : tests check_9d783a2744d0_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第二十九条（节选）　快递专用电动三轮车驾驶员应当依法取得驾驶资格证，
正向行为及其限定核对
-/
def check_66dcc5a3f5d9_29 : Rule :=
  ⟨"快递专用电动三轮车驾驶员", .duty, (some "依法"), "取得", "驾驶资格证"⟩
theorem rule_66dcc5a3f5d9_29 (e : Evidence) :
    review check_66dcc5a3f5d9_29 e = .fulfilled ∨ review check_66dcc5a3f5d9_29 e = .exercised ∨
      review check_66dcc5a3f5d9_29 e = .prohibited ↔ occurred check_66dcc5a3f5d9_29 e :=
  event_iff check_66dcc5a3f5d9_29 e
example : tests check_66dcc5a3f5d9_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十三条（节选）　政府相关行政管理部门开展控制吸烟工作可以采用志愿服务或者政府购买服务等方式。
可选行为及其限定核对
-/
def check_6da637f67460_23 : Rule :=
  ⟨"政府相关行政管理部门开展控制吸烟工作", .option, none, "采用", "志愿服务或者政府购买服务等方式"⟩
theorem rule_6da637f67460_23 (e : Evidence) :
    review check_6da637f67460_23 e = .fulfilled ∨ review check_6da637f67460_23 e = .exercised ∨
      review check_6da637f67460_23 e = .prohibited ↔ occurred check_6da637f67460_23 e :=
  event_iff check_6da637f67460_23 e
example : tests check_6da637f67460_23 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十七条（节选）　教育费附加、地方教育附加、从土地出让收益中计提的教育资金应当纳入预算管理。
正向行为及其限定核对
-/
def check_82e2f0530a7e_17 : Rule :=
  ⟨"教育费附加、地方教育附加、从土地出让收益中计提的教育资金", .duty, none, "纳入", "预算管理"⟩
theorem rule_82e2f0530a7e_17 (e : Evidence) :
    review check_82e2f0530a7e_17 e = .fulfilled ∨ review check_82e2f0530a7e_17 e = .exercised ∨
      review check_82e2f0530a7e_17 e = .prohibited ↔ occurred check_82e2f0530a7e_17 e :=
  event_iff check_82e2f0530a7e_17 e
example : tests check_82e2f0530a7e_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十二条（节选）　本市设立的教育基金，应当纳入财政专户管理，
正向行为及其限定核对
-/
def check_82e2f0530a7e_22 : Rule :=
  ⟨"本市设立的教育基金，", .duty, none, "纳入", "财政专户管理"⟩
theorem rule_82e2f0530a7e_22 (e : Evidence) :
    review check_82e2f0530a7e_22 e = .fulfilled ∨ review check_82e2f0530a7e_22 e = .exercised ∨
      review check_82e2f0530a7e_22 e = .prohibited ↔ occurred check_82e2f0530a7e_22 e :=
  event_iff check_82e2f0530a7e_22 e
example : tests check_82e2f0530a7e_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三十九条（节选）　旅游经营者接待旅游者所使用的车辆以及所聘用的驾驶员，应当具有相应营运条件、资质，
正向行为及其限定核对
-/
def check_f7b9a5611aae_39 : Rule :=
  ⟨"旅游经营者接待旅游者所使用的车辆以及所聘用的驾驶员，", .duty, none, "具有", "相应营运条件、资质"⟩
theorem rule_f7b9a5611aae_39 (e : Evidence) :
    review check_f7b9a5611aae_39 e = .fulfilled ∨ review check_f7b9a5611aae_39 e = .exercised ∨
      review check_f7b9a5611aae_39 e = .prohibited ↔ occurred check_f7b9a5611aae_39 e :=
  event_iff check_f7b9a5611aae_39 e
example : tests check_f7b9a5611aae_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第十条（节选）　在用机动车的所有人、使用人应当加强对机动车的维护保养，
正向行为及其限定核对
-/
def check_a1515c96c81a_10 : Rule :=
  ⟨"在用机动车的所有人、使用人", .duty, none, "加强", "对机动车的维护保养"⟩
theorem rule_a1515c96c81a_10 (e : Evidence) :
    review check_a1515c96c81a_10 e = .fulfilled ∨ review check_a1515c96c81a_10 e = .exercised ∨
      review check_a1515c96c81a_10 e = .prohibited ↔ occurred check_a1515c96c81a_10 e :=
  event_iff check_a1515c96c81a_10 e
example : tests check_a1515c96c81a_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十一条（节选）　机动车所有人、使用人应当选择具有机动车排气污染检测资质的机构进行排气污染检测。
正向行为及其限定核对
-/
def check_a1515c96c81a_21 : Rule :=
  ⟨"机动车所有人、使用人", .duty, none, "选择", "具有机动车排气污染检测资质的机构进行排气污染检测"⟩
theorem rule_a1515c96c81a_21 (e : Evidence) :
    review check_a1515c96c81a_21 e = .fulfilled ∨ review check_a1515c96c81a_21 e = .exercised ∨
      review check_a1515c96c81a_21 e = .prohibited ↔ occurred check_a1515c96c81a_21 e :=
  event_iff check_a1515c96c81a_21 e
example : tests check_a1515c96c81a_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第四条（节选）　市、区水务行政主管部门在其法定权限范围内可以委托符合法定条件的组织实施行政处罚。
可选行为及其限定核对
-/
def check_ec3525720597_4 : Rule :=
  ⟨"市、区水务行政主管部门在其法定权限范围内", .option, none, "委托", "符合法定条件的组织实施行政处罚"⟩
theorem rule_ec3525720597_4 (e : Evidence) :
    review check_ec3525720597_4 e = .fulfilled ∨ review check_ec3525720597_4 e = .exercised ∨
      review check_ec3525720597_4 e = .prohibited ↔ occurred check_ec3525720597_4 e :=
  event_iff check_ec3525720597_4 e
example : tests check_ec3525720597_4 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第二十一条（节选）　河道、河涌的整治与建设，应当服从相关水务规划，
正向行为及其限定核对
-/
def check_ec3525720597_21 : Rule :=
  ⟨"河道、河涌的整治与建设，", .duty, none, "服从", "相关水务规划"⟩
theorem rule_ec3525720597_21 (e : Evidence) :
    review check_ec3525720597_21 e = .fulfilled ∨ review check_ec3525720597_21 e = .exercised ∨
      review check_ec3525720597_21 e = .prohibited ↔ occurred check_ec3525720597_21 e :=
  event_iff check_ec3525720597_21 e
example : tests check_ec3525720597_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第三十二条（节选）　城乡规划应当符合排水的要求，
正向行为及其限定核对
-/
def check_ec3525720597_32 : Rule :=
  ⟨"城乡规划", .duty, none, "符合", "排水的要求"⟩
theorem rule_ec3525720597_32 (e : Evidence) :
    review check_ec3525720597_32 e = .fulfilled ∨ review check_ec3525720597_32 e = .exercised ∨
      review check_ec3525720597_32 e = .prohibited ↔ occurred check_ec3525720597_32 e :=
  event_iff check_ec3525720597_32 e
example : tests check_ec3525720597_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第五十四条（节选）　流溪河流域河道堤防管理范围内公共绿道的建设和管理应当服从防汛抢险和河道堤防管理的要求，
正向行为及其限定核对
-/
def check_d74ff28c1361_54 : Rule :=
  ⟨"流溪河流域河道堤防管理范围内公共绿道的建设和管理", .duty, none, "服从", "防汛抢险和河道堤防管理的要求"⟩
theorem rule_d74ff28c1361_54 (e : Evidence) :
    review check_d74ff28c1361_54 e = .fulfilled ∨ review check_d74ff28c1361_54 e = .exercised ∨
      review check_d74ff28c1361_54 e = .prohibited ↔ occurred check_d74ff28c1361_54 e :=
  event_iff check_d74ff28c1361_54 e
example : tests check_d74ff28c1361_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第九十二条（节选）　维修资金应当实行专户存储，
正向行为及其限定核对
-/
def check_0297df22a88d_92 : Rule :=
  ⟨"维修资金", .duty, none, "实行", "专户存储"⟩
theorem rule_0297df22a88d_92 (e : Evidence) :
    review check_0297df22a88d_92 e = .fulfilled ∨ review check_0297df22a88d_92 e = .exercised ∨
      review check_0297df22a88d_92 e = .prohibited ↔ occurred check_0297df22a88d_92 e :=
  event_iff check_0297df22a88d_92 e
example : tests check_0297df22a88d_92 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三十四条（节选）　土壤污染责任人或者土地使用权人可以委托具备相应专业能力的单位开展土壤污染风险管控和修复，
可选行为及其限定核对
-/
def check_369481497de3_34 : Rule :=
  ⟨"土壤污染责任人或者土地使用权人", .option, none, "委托", "具备相应专业能力的单位开展土壤污染风险管控和修复"⟩
theorem rule_369481497de3_34 (e : Evidence) :
    review check_369481497de3_34 e = .fulfilled ∨ review check_369481497de3_34 e = .exercised ∨
      review check_369481497de3_34 e = .prohibited ↔ occurred check_369481497de3_34 e :=
  event_iff check_369481497de3_34 e
example : tests check_369481497de3_34 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第四十三条（节选）　国家机关、国有企事业单位和使用财政资金的其他组织应当实行绿色办公，
正向行为及其限定核对
-/
def check_b0306e9adc9d_43 : Rule :=
  ⟨"国家机关、国有企事业单位和使用财政资金的其他组织", .duty, none, "实行", "绿色办公"⟩
theorem rule_b0306e9adc9d_43 (e : Evidence) :
    review check_b0306e9adc9d_43 e = .fulfilled ∨ review check_b0306e9adc9d_43 e = .exercised ∨
      review check_b0306e9adc9d_43 e = .prohibited ↔ occurred check_b0306e9adc9d_43 e :=
  event_iff check_b0306e9adc9d_43 e
example : tests check_b0306e9adc9d_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第六条（节选）　白云山风景名胜区内的所有单位和个人，应当服从白云山风景名胜区管理机构对白云山风景名胜区的统一管理。
正向行为及其限定核对
-/
def check_3eb914793bf4_6 : Rule :=
  ⟨"白云山风景名胜区内的所有单位和个人，", .duty, none, "服从", "白云山风景名胜区管理机构对白云山风景名胜区的统一管理"⟩
theorem rule_3eb914793bf4_6 (e : Evidence) :
    review check_3eb914793bf4_6 e = .fulfilled ∨ review check_3eb914793bf4_6 e = .exercised ∨
      review check_3eb914793bf4_6 e = .prohibited ↔ occurred check_3eb914793bf4_6 e :=
  event_iff check_3eb914793bf4_6 e
example : tests check_3eb914793bf4_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第十条（节选）　较大的车站、机场、港口、高等院校、宾馆和重点旅游景区应当设置提供邮政普遍服务的邮政营业场所或者邮政服务点，
正向行为及其限定核对
-/
def check_34af9452b85c_10 : Rule :=
  ⟨"较大的车站、机场、港口、高等院校、宾馆和重点旅游景区", .duty, none, "设置", "提供邮政普遍服务的邮政营业场所或者邮政服务点"⟩
theorem rule_34af9452b85c_10 (e : Evidence) :
    review check_34af9452b85c_10 e = .fulfilled ∨ review check_34af9452b85c_10 e = .exercised ∨
      review check_34af9452b85c_10 e = .prohibited ↔ occurred check_34af9452b85c_10 e :=
  event_iff check_34af9452b85c_10 e
example : tests check_34af9452b85c_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十五条（节选）　残疾人机动轮椅车应当保持限速装置性能状况良好。
正向行为及其限定核对
-/
def check_670724c0a563_15 : Rule :=
  ⟨"残疾人机动轮椅车", .duty, none, "保持", "限速装置性能状况良好"⟩
theorem rule_670724c0a563_15 (e : Evidence) :
    review check_670724c0a563_15 e = .fulfilled ∨ review check_670724c0a563_15 e = .exercised ∨
      review check_670724c0a563_15 e = .prohibited ↔ occurred check_670724c0a563_15 e :=
  event_iff check_670724c0a563_15 e
example : tests check_670724c0a563_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第五条（节选）　镇人民政府、街道办事处应当做好本辖区内饮用水水源的污染防治工作，
正向行为及其限定核对
-/
def check_3f6dbab5c7fe_5 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, none, "做好", "本辖区内饮用水水源的污染防治工作"⟩
theorem rule_3f6dbab5c7fe_5 (e : Evidence) :
    review check_3f6dbab5c7fe_5 e = .fulfilled ∨ review check_3f6dbab5c7fe_5 e = .exercised ∨
      review check_3f6dbab5c7fe_5 e = .prohibited ↔ occurred check_3f6dbab5c7fe_5 e :=
  event_iff check_3f6dbab5c7fe_5 e
example : tests check_3f6dbab5c7fe_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
