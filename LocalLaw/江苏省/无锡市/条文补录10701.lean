import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第四十条（节选）　自然资源规划、市场监管、行政审批等部门和人民银行应当为中小企业办理担保登记手续提供便利。
主语或事项与履行记录
-/
def check_f3e718aa6b43_40 : Rule :=
  ⟨"自然资源规划、市场监管、行政审批等部门和人民银行", .subject, "应当为中小企业办理担保登记手续提供便利"⟩
theorem rule_f3e718aa6b43_40 (e : Evidence) :
    review check_f3e718aa6b43_40 e = .supports ↔ e.scope check_f3e718aa6b43_40.lead = .yes ∧
      e.subject check_f3e718aa6b43_40.lead = .yes ∧ frameMatches check_f3e718aa6b43_40 e = .yes ∧ e.excepted = .no ∧
      found check_f3e718aa6b43_40 e true = true ∧ found check_f3e718aa6b43_40 e false = false :=
  support_iff check_f3e718aa6b43_40 e
example : tests check_f3e718aa6b43_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第三十四条（节选）　居民区和大型建筑物（群）的商品房预（销）售许可证、不动产权属证书等标注的地名名称应当与地名批准文件上的名称一致。
主语或事项与履行记录
-/
def check_38bfce2b8504_34 : Rule :=
  ⟨"居民区和大型建筑物（群）的商品房预（销）售许可证、不动产权属证书等标注的地名名称", .subject, "应当与地名批准文件上的名称一致"⟩
theorem rule_38bfce2b8504_34 (e : Evidence) :
    review check_38bfce2b8504_34 e = .supports ↔ e.scope check_38bfce2b8504_34.lead = .yes ∧
      e.subject check_38bfce2b8504_34.lead = .yes ∧ frameMatches check_38bfce2b8504_34 e = .yes ∧ e.excepted = .no ∧
      found check_38bfce2b8504_34 e true = true ∧ found check_38bfce2b8504_34 e false = false :=
  support_iff check_38bfce2b8504_34 e
example : tests check_38bfce2b8504_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第三十六条（节选）　城市照明设施建设和改造应当因地制宜，科学应用太阳能、风能等可再生能源。
主语或事项与履行记录
-/
def check_40e31bcb6950_36 : Rule :=
  ⟨"城市照明设施建设和改造", .subject, "应当因地制宜，科学应用太阳能、风能等可再生能源"⟩
theorem rule_40e31bcb6950_36 (e : Evidence) :
    review check_40e31bcb6950_36 e = .supports ↔ e.scope check_40e31bcb6950_36.lead = .yes ∧
      e.subject check_40e31bcb6950_36.lead = .yes ∧ frameMatches check_40e31bcb6950_36 e = .yes ∧ e.excepted = .no ∧
      found check_40e31bcb6950_36 e true = true ∧ found check_40e31bcb6950_36 e false = false :=
  support_iff check_40e31bcb6950_36 e
example : tests check_40e31bcb6950_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第八条（节选）　外送快餐生产经营场所必须距离非水冲式厕所、垃圾场（堆）、污水池等污染源二十五米以上，周围环境状况符合有关卫生要求。
主语或事项与履行记录
-/
def check_4d530027a2df_8 : Rule :=
  ⟨"外送快餐生产经营场所", .subject, "必须距离非水冲式厕所、垃圾场（堆）、污水池等污染源二十五米以上，周围环境状况符合有关卫生要求"⟩
theorem rule_4d530027a2df_8 (e : Evidence) :
    review check_4d530027a2df_8 e = .supports ↔ e.scope check_4d530027a2df_8.lead = .yes ∧
      e.subject check_4d530027a2df_8.lead = .yes ∧ frameMatches check_4d530027a2df_8 e = .yes ∧ e.excepted = .no ∧
      found check_4d530027a2df_8 e true = true ∧ found check_4d530027a2df_8 e false = false :=
  support_iff check_4d530027a2df_8 e
example : tests check_4d530027a2df_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第三十八条（节选）　大运河（无锡段）滨水公共空间应当重点保护大运河世界文化遗产本体、惠山古镇历史文化街区以及沿岸各类文物保护单位和历史建筑，充分展示大运河江南文化的地域特色。
主语或事项与履行记录
-/
def check_411d801f030f_38 : Rule :=
  ⟨"大运河（无锡段）滨水公共空间", .subject, "应当重点保护大运河世界文化遗产本体、惠山古镇历史文化街区以及沿岸各类文物保护单位和历史建筑，充分展示大运河江南文化的地域特色"⟩
theorem rule_411d801f030f_38 (e : Evidence) :
    review check_411d801f030f_38 e = .supports ↔ e.scope check_411d801f030f_38.lead = .yes ∧
      e.subject check_411d801f030f_38.lead = .yes ∧ frameMatches check_411d801f030f_38 e = .yes ∧ e.excepted = .no ∧
      found check_411d801f030f_38 e true = true ∧ found check_411d801f030f_38 e false = false :=
  support_iff check_411d801f030f_38 e
example : tests check_411d801f030f_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十二条（节选）　见义勇为基金应当专款专用，定期公布使用情况，依法接受有关部门和社会的监督。
主语或事项与履行记录
-/
def check_58f8394d5e5b_52 : Rule :=
  ⟨"见义勇为基金", .subject, "应当专款专用，定期公布使用情况，依法接受有关部门和社会的监督"⟩
theorem rule_58f8394d5e5b_52 (e : Evidence) :
    review check_58f8394d5e5b_52 e = .supports ↔ e.scope check_58f8394d5e5b_52.lead = .yes ∧
      e.subject check_58f8394d5e5b_52.lead = .yes ∧ frameMatches check_58f8394d5e5b_52 e = .yes ∧ e.excepted = .no ∧
      found check_58f8394d5e5b_52 e true = true ∧ found check_58f8394d5e5b_52 e false = false :=
  support_iff check_58f8394d5e5b_52 e
example : tests check_58f8394d5e5b_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当加强建筑垃圾污染环境防治宣传教育和科学普及。
主语或事项与履行记录
-/
def check_48608b8dc31b_7 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织和新闻媒体", .subject, "应当加强建筑垃圾污染环境防治宣传教育和科学普及"⟩
theorem rule_48608b8dc31b_7 (e : Evidence) :
    review check_48608b8dc31b_7 e = .supports ↔ e.scope check_48608b8dc31b_7.lead = .yes ∧
      e.subject check_48608b8dc31b_7.lead = .yes ∧ frameMatches check_48608b8dc31b_7 e = .yes ∧ e.excepted = .no ∧
      found check_48608b8dc31b_7 e true = true ∧ found check_48608b8dc31b_7 e false = false :=
  support_iff check_48608b8dc31b_7 e
example : tests check_48608b8dc31b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二条（节选）　在本市行政区域内从事建设工程新建、改建、扩建等活动以及对建设工程质量实施的监督管理，应当遵守本条例。
主语或事项与履行记录
-/
def check_baea46f1855e_2 : Rule :=
  ⟨"在本市行政区域内从事建设工程新建、改建、扩建等活动以及对建设工程质量实施的监督管理，", .subject, "应当遵守本条例"⟩
theorem rule_baea46f1855e_2 (e : Evidence) :
    review check_baea46f1855e_2 e = .supports ↔ e.scope check_baea46f1855e_2.lead = .yes ∧
      e.subject check_baea46f1855e_2.lead = .yes ∧ frameMatches check_baea46f1855e_2 e = .yes ∧ e.excepted = .no ∧
      found check_baea46f1855e_2 e true = true ∧ found check_baea46f1855e_2 e false = false :=
  support_iff check_baea46f1855e_2 e
example : tests check_baea46f1855e_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十七条（节选）　全社会应当关爱和尊重残疾人、老年人，推进无障碍环境建设、老年宜居环境建设，为保障残疾人、老年人等社会成员平等参与社会生活提供便利。
主语或事项与履行记录
-/
def check_f8e4ccbfedfb_17 : Rule :=
  ⟨"全社会", .subject, "应当关爱和尊重残疾人、老年人，推进无障碍环境建设、老年宜居环境建设，为保障残疾人、老年人等社会成员平等参与社会生活提供便利"⟩
theorem rule_f8e4ccbfedfb_17 (e : Evidence) :
    review check_f8e4ccbfedfb_17 e = .supports ↔ e.scope check_f8e4ccbfedfb_17.lead = .yes ∧
      e.subject check_f8e4ccbfedfb_17.lead = .yes ∧ frameMatches check_f8e4ccbfedfb_17 e = .yes ∧ e.excepted = .no ∧
      found check_f8e4ccbfedfb_17 e true = true ∧ found check_f8e4ccbfedfb_17 e false = false :=
  support_iff check_f8e4ccbfedfb_17 e
example : tests check_f8e4ccbfedfb_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第二条（节选）　在本市行政区域内从事测绘活动、使用测绘成果及相关测绘管理工作，应当遵守本条例。
主语或事项与履行记录
-/
def check_e4502911af3b_2 : Rule :=
  ⟨"在本市行政区域内从事测绘活动、使用测绘成果及相关测绘管理工作，", .subject, "应当遵守本条例"⟩
theorem rule_e4502911af3b_2 (e : Evidence) :
    review check_e4502911af3b_2 e = .supports ↔ e.scope check_e4502911af3b_2.lead = .yes ∧
      e.subject check_e4502911af3b_2.lead = .yes ∧ frameMatches check_e4502911af3b_2 e = .yes ∧ e.excepted = .no ∧
      found check_e4502911af3b_2 e true = true ∧ found check_e4502911af3b_2 e false = false :=
  support_iff check_e4502911af3b_2 e
example : tests check_e4502911af3b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四十三条（节选）　矛盾纠纷化解应当广泛吸纳社会力量参与，健全第三方参与制度，发挥党代表、人大代表、政协委员、律师、心理咨询师等人士和企业事业单位、社会组织等在化解社会矛盾纠纷中的作用。
主语或事项与履行记录
-/
def check_db966d46a0bc_43 : Rule :=
  ⟨"矛盾纠纷化解", .subject, "应当广泛吸纳社会力量参与，健全第三方参与制度，发挥党代表、人大代表、政协委员、律师、心理咨询师等人士和企业事业单位、社会组织等在化解社会矛盾纠纷中的作用"⟩
theorem rule_db966d46a0bc_43 (e : Evidence) :
    review check_db966d46a0bc_43 e = .supports ↔ e.scope check_db966d46a0bc_43.lead = .yes ∧
      e.subject check_db966d46a0bc_43.lead = .yes ∧ frameMatches check_db966d46a0bc_43 e = .yes ∧ e.excepted = .no ∧
      found check_db966d46a0bc_43 e true = true ∧ found check_db966d46a0bc_43 e false = false :=
  support_iff check_db966d46a0bc_43 e
example : tests check_db966d46a0bc_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四十五条（节选）　基层社会治理应当坚持党建引领，健全党组织领导的自治、法治、德治相结合的基层社会治理体系，为基层赋权赋能，推动社会治理和服务重心向基层下移，注重发挥社会力量作用，推动各类主体参与社会治理。
主语或事项与履行记录
-/
def check_db966d46a0bc_45 : Rule :=
  ⟨"基层社会治理", .subject, "应当坚持党建引领，健全党组织领导的自治、法治、德治相结合的基层社会治理体系，为基层赋权赋能，推动社会治理和服务重心向基层下移，注重发挥社会力量作用，推动各类主体参与社会治理"⟩
theorem rule_db966d46a0bc_45 (e : Evidence) :
    review check_db966d46a0bc_45 e = .supports ↔ e.scope check_db966d46a0bc_45.lead = .yes ∧
      e.subject check_db966d46a0bc_45.lead = .yes ∧ frameMatches check_db966d46a0bc_45 e = .yes ∧ e.excepted = .no ∧
      found check_db966d46a0bc_45 e true = true ∧ found check_db966d46a0bc_45 e false = false :=
  support_iff check_db966d46a0bc_45 e
example : tests check_db966d46a0bc_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五十四条（节选）　镇人民政府（街道办事处）应当创新组织化管理和联络动员工作机制，发挥快递员、外卖送餐员、网约车司机等新就业群体在基层社会治理中的作用。
主语或事项与履行记录
-/
def check_db966d46a0bc_54 : Rule :=
  ⟨"镇人民政府（街道办事处）", .subject, "应当创新组织化管理和联络动员工作机制，发挥快递员、外卖送餐员、网约车司机等新就业群体在基层社会治理中的作用"⟩
theorem rule_db966d46a0bc_54 (e : Evidence) :
    review check_db966d46a0bc_54 e = .supports ↔ e.scope check_db966d46a0bc_54.lead = .yes ∧
      e.subject check_db966d46a0bc_54.lead = .yes ∧ frameMatches check_db966d46a0bc_54 e = .yes ∧ e.excepted = .no ∧
      found check_db966d46a0bc_54 e true = true ∧ found check_db966d46a0bc_54 e false = false :=
  support_iff check_db966d46a0bc_54 e
example : tests check_db966d46a0bc_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第二十六条（节选）　新菜地开发建设基金应当存入市、县级市新菜地开发建设基金财政专户,专项用于蔬菜基地的开发、建设、改造和科研。
主语或事项与履行记录
-/
def check_94962c93f18d_26 : Rule :=
  ⟨"新菜地开发建设基金", .subject, "应当存入市、县级市新菜地开发建设基金财政专户,专项用于蔬菜基地的开发、建设、改造和科研"⟩
theorem rule_94962c93f18d_26 (e : Evidence) :
    review check_94962c93f18d_26 e = .supports ↔ e.scope check_94962c93f18d_26.lead = .yes ∧
      e.subject check_94962c93f18d_26.lead = .yes ∧ frameMatches check_94962c93f18d_26 e = .yes ∧ e.excepted = .no ∧
      found check_94962c93f18d_26 e true = true ∧ found check_94962c93f18d_26 e false = false :=
  support_iff check_94962c93f18d_26 e
example : tests check_94962c93f18d_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
