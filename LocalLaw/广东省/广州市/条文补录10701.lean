import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十一条（节选）　知识城管委会应当借鉴国际先进经验，建立多元化、多层次住房供应体系，适应不同群体的需要。
主语或事项与履行记录
-/
def check_49c462488d24_21 : Rule :=
  ⟨"知识城管委会", .subject, "应当借鉴国际先进经验，建立多元化、多层次住房供应体系，适应不同群体的需要"⟩
theorem rule_49c462488d24_21 (e : Evidence) :
    review check_49c462488d24_21 e = .supports ↔ e.scope check_49c462488d24_21.lead = .yes ∧
      e.subject check_49c462488d24_21.lead = .yes ∧ frameMatches check_49c462488d24_21 e = .yes ∧ e.excepted = .no ∧
      found check_49c462488d24_21 e true = true ∧ found check_49c462488d24_21 e false = false :=
  support_iff check_49c462488d24_21 e
example : tests check_49c462488d24_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第十条（节选）　人才中介机构接受国家机关的委托，从事人事档案管理，出国、出境人员政审以及专业技术职称资格考评等服务，应当遵守和执行国家和省的规定。
主语或事项与履行记录
-/
def check_ae28ce52073e_10 : Rule :=
  ⟨"人才中介机构接受国家机关的委托，从事人事档案管理，出国、出境人员政审以及专业技术职称资格考评等服务，", .subject, "应当遵守和执行国家和省的规定"⟩
theorem rule_ae28ce52073e_10 (e : Evidence) :
    review check_ae28ce52073e_10 e = .supports ↔ e.scope check_ae28ce52073e_10.lead = .yes ∧
      e.subject check_ae28ce52073e_10.lead = .yes ∧ frameMatches check_ae28ce52073e_10 e = .yes ∧ e.excepted = .no ∧
      found check_ae28ce52073e_10 e true = true ∧ found check_ae28ce52073e_10 e false = false :=
  support_iff check_ae28ce52073e_10 e
example : tests check_ae28ce52073e_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第八条（节选）　市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序，履行法定义务，共同营造更加健康有序的营商环境。
主语或事项与履行记录
-/
def check_0b518ae15e59_8 : Rule :=
  ⟨"市场主体", .subject, "应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，维护市场秩序，履行法定义务，共同营造更加健康有序的营商环境"⟩
theorem rule_0b518ae15e59_8 (e : Evidence) :
    review check_0b518ae15e59_8 e = .supports ↔ e.scope check_0b518ae15e59_8.lead = .yes ∧
      e.subject check_0b518ae15e59_8.lead = .yes ∧ frameMatches check_0b518ae15e59_8 e = .yes ∧ e.excepted = .no ∧
      found check_0b518ae15e59_8 e true = true ∧ found check_0b518ae15e59_8 e false = false :=
  support_iff check_0b518ae15e59_8 e
example : tests check_0b518ae15e59_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第二十一条（节选）　新建、扩建、改建城市道路、公园、广场和建设珠江、河涌堤岸等市政工程，应当根据全民健身活动的需要，依照有关设置标准配建健身路径等公共体育设施。
主语或事项与履行记录
-/
def check_f8e710213dd4_21 : Rule :=
  ⟨"新建、扩建、改建城市道路、公园、广场和建设珠江、河涌堤岸等市政工程，", .subject, "应当根据全民健身活动的需要，依照有关设置标准配建健身路径等公共体育设施"⟩
theorem rule_f8e710213dd4_21 (e : Evidence) :
    review check_f8e710213dd4_21 e = .supports ↔ e.scope check_f8e710213dd4_21.lead = .yes ∧
      e.subject check_f8e710213dd4_21.lead = .yes ∧ frameMatches check_f8e710213dd4_21 e = .yes ∧ e.excepted = .no ∧
      found check_f8e710213dd4_21 e true = true ∧ found check_f8e710213dd4_21 e false = false :=
  support_iff check_f8e710213dd4_21 e
example : tests check_f8e710213dd4_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第十一条（节选）　公共图书馆选址应当位于人口相对集中、交通便利、市政设施配套良好的区域，符合安全、卫生、环保标准和服务半径合理的要求。
主语或事项与履行记录
-/
def check_c0555304d246_11 : Rule :=
  ⟨"公共图书馆选址", .subject, "应当位于人口相对集中、交通便利、市政设施配套良好的区域，符合安全、卫生、环保标准和服务半径合理的要求"⟩
theorem rule_c0555304d246_11 (e : Evidence) :
    review check_c0555304d246_11 e = .supports ↔ e.scope check_c0555304d246_11.lead = .yes ∧
      e.subject check_c0555304d246_11.lead = .yes ∧ frameMatches check_c0555304d246_11 e = .yes ∧ e.excepted = .no ∧
      found check_c0555304d246_11 e true = true ∧ found check_c0555304d246_11 e false = false :=
  support_iff check_c0555304d246_11 e
example : tests check_c0555304d246_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第二十四条（节选）　市级公共图书馆的馆长应当具有相应专业的正高级专业技术职称或者具有五年以上图书馆工作经验的相应专业副高级专业技术职称。
主语或事项与履行记录
-/
def check_c0555304d246_24 : Rule :=
  ⟨"市级公共图书馆的馆长", .subject, "应当具有相应专业的正高级专业技术职称或者具有五年以上图书馆工作经验的相应专业副高级专业技术职称"⟩
theorem rule_c0555304d246_24 (e : Evidence) :
    review check_c0555304d246_24 e = .supports ↔ e.scope check_c0555304d246_24.lead = .yes ∧
      e.subject check_c0555304d246_24.lead = .yes ∧ frameMatches check_c0555304d246_24 e = .yes ∧ e.excepted = .no ∧
      found check_c0555304d246_24 e true = true ∧ found check_c0555304d246_24 e false = false :=
  support_iff check_c0555304d246_24 e
example : tests check_c0555304d246_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十七条（节选）　南沙新区应当创新与港澳及国际合作的机制，营造国际化、法制化的营商环境，逐步实现与港澳服务贸易与投资的自由化。
主语或事项与履行记录
-/
def check_2779f59e98d6_27 : Rule :=
  ⟨"南沙新区", .subject, "应当创新与港澳及国际合作的机制，营造国际化、法制化的营商环境，逐步实现与港澳服务贸易与投资的自由化"⟩
theorem rule_2779f59e98d6_27 (e : Evidence) :
    review check_2779f59e98d6_27 e = .supports ↔ e.scope check_2779f59e98d6_27.lead = .yes ∧
      e.subject check_2779f59e98d6_27.lead = .yes ∧ frameMatches check_2779f59e98d6_27 e = .yes ∧ e.excepted = .no ∧
      found check_2779f59e98d6_27 e true = true ∧ found check_2779f59e98d6_27 e false = false :=
  support_iff check_2779f59e98d6_27 e
example : tests check_2779f59e98d6_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十四条（节选）　南沙新区应当提升与港澳口岸合作水平，探索与港澳间口岸查验结果互认，简化通关手续，为人员往来和货物通关提供便利条件。
主语或事项与履行记录
-/
def check_2779f59e98d6_34 : Rule :=
  ⟨"南沙新区", .subject, "应当提升与港澳口岸合作水平，探索与港澳间口岸查验结果互认，简化通关手续，为人员往来和货物通关提供便利条件"⟩
theorem rule_2779f59e98d6_34 (e : Evidence) :
    review check_2779f59e98d6_34 e = .supports ↔ e.scope check_2779f59e98d6_34.lead = .yes ∧
      e.subject check_2779f59e98d6_34.lead = .yes ∧ frameMatches check_2779f59e98d6_34 e = .yes ∧ e.excepted = .no ∧
      found check_2779f59e98d6_34 e true = true ∧ found check_2779f59e98d6_34 e false = false :=
  support_iff check_2779f59e98d6_34 e
example : tests check_2779f59e98d6_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十条（节选）　南沙新区应当探索建立以人为本、协商民主、多方参与、公平正义的治理机制，形成公开透明、办事高效的社会治理体制。
主语或事项与履行记录
-/
def check_2779f59e98d6_60 : Rule :=
  ⟨"南沙新区", .subject, "应当探索建立以人为本、协商民主、多方参与、公平正义的治理机制，形成公开透明、办事高效的社会治理体制"⟩
theorem rule_2779f59e98d6_60 (e : Evidence) :
    review check_2779f59e98d6_60 e = .supports ↔ e.scope check_2779f59e98d6_60.lead = .yes ∧
      e.subject check_2779f59e98d6_60.lead = .yes ∧ frameMatches check_2779f59e98d6_60 e = .yes ∧ e.excepted = .no ∧
      found check_2779f59e98d6_60 e true = true ∧ found check_2779f59e98d6_60 e false = false :=
  support_iff check_2779f59e98d6_60 e
example : tests check_2779f59e98d6_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十二条（节选）　南沙新区应当深化农村综合改革和镇街事权管理体制改革，建立有利于本地经济社会发展的基层治理机制。
主语或事项与履行记录
-/
def check_2779f59e98d6_62 : Rule :=
  ⟨"南沙新区", .subject, "应当深化农村综合改革和镇街事权管理体制改革，建立有利于本地经济社会发展的基层治理机制"⟩
theorem rule_2779f59e98d6_62 (e : Evidence) :
    review check_2779f59e98d6_62 e = .supports ↔ e.scope check_2779f59e98d6_62.lead = .yes ∧
      e.subject check_2779f59e98d6_62.lead = .yes ∧ frameMatches check_2779f59e98d6_62 e = .yes ∧ e.excepted = .no ∧
      found check_2779f59e98d6_62 e true = true ∧ found check_2779f59e98d6_62 e false = false :=
  support_iff check_2779f59e98d6_62 e
example : tests check_2779f59e98d6_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四十一条（节选）　经批准迁移或者拆除历史建筑的，由建设单位按照建设工程管理的有关规定组织迁移、拆除，建设行政管理部门应当进行监督管理。
前件与履行记录
-/
def check_f9130055c8cc_41 : Rule :=
  ⟨"经批准迁移或者拆除历史建筑的，由建设单位按照建设工程管理的有关规定组织迁移、拆除，建设行政管理部门", .condition, "应当进行监督管理"⟩
theorem rule_f9130055c8cc_41 (e : Evidence) :
    review check_f9130055c8cc_41 e = .supports ↔ e.scope check_f9130055c8cc_41.lead = .yes ∧
      e.subject check_f9130055c8cc_41.lead = .yes ∧ frameMatches check_f9130055c8cc_41 e = .yes ∧ e.excepted = .no ∧
      found check_f9130055c8cc_41 e true = true ∧ found check_f9130055c8cc_41 e false = false :=
  support_iff check_f9130055c8cc_41 e
example : tests check_f9130055c8cc_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第四条（节选）　在快速路用地范围内，修建跨（穿）越快速路桥梁、渡槽、杆线等设施，以及设置或移动标志牌、广告牌，应当依法向有关部门办理审批手续。
主语或事项与履行记录
-/
def check_2697bb2360ec_4 : Rule :=
  ⟨"在快速路用地范围内，修建跨（穿）越快速路桥梁、渡槽、杆线等设施，以及设置或移动标志牌、广告牌，", .subject, "应当依法向有关部门办理审批手续"⟩
theorem rule_2697bb2360ec_4 (e : Evidence) :
    review check_2697bb2360ec_4 e = .supports ↔ e.scope check_2697bb2360ec_4.lead = .yes ∧
      e.subject check_2697bb2360ec_4.lead = .yes ∧ frameMatches check_2697bb2360ec_4 e = .yes ∧ e.excepted = .no ∧
      found check_2697bb2360ec_4 e true = true ∧ found check_2697bb2360ec_4 e false = false :=
  support_iff check_2697bb2360ec_4 e
example : tests check_2697bb2360ec_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三十六条（节选）　宗教团体、宗教院校、宗教活动场所转让无形资产，应当依法经议事决策机构或者管理组织集体研究决定。
主语或事项与履行记录
-/
def check_e73e734fcea9_36 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所转让无形资产，", .subject, "应当依法经议事决策机构或者管理组织集体研究决定"⟩
theorem rule_e73e734fcea9_36 (e : Evidence) :
    review check_e73e734fcea9_36 e = .supports ↔ e.scope check_e73e734fcea9_36.lead = .yes ∧
      e.subject check_e73e734fcea9_36.lead = .yes ∧ frameMatches check_e73e734fcea9_36 e = .yes ∧ e.excepted = .no ∧
      found check_e73e734fcea9_36 e true = true ∧ found check_e73e734fcea9_36 e false = false :=
  support_iff check_e73e734fcea9_36 e
example : tests check_e73e734fcea9_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三十一条（节选）　本市道路的清扫保洁，生活垃圾、粪便的收集、运输和处理，主要公共场所的环境卫生，应当符合国家、省和本市环境卫生质量标准。
主语或事项与履行记录
-/
def check_96bfb17d468d_31 : Rule :=
  ⟨"本市道路的清扫保洁，生活垃圾、粪便的收集、运输和处理，主要公共场所的环境卫生，", .subject, "应当符合国家、省和本市环境卫生质量标准"⟩
theorem rule_96bfb17d468d_31 (e : Evidence) :
    review check_96bfb17d468d_31 e = .supports ↔ e.scope check_96bfb17d468d_31.lead = .yes ∧
      e.subject check_96bfb17d468d_31.lead = .yes ∧ frameMatches check_96bfb17d468d_31 e = .yes ∧ e.excepted = .no ∧
      found check_96bfb17d468d_31 e true = true ∧ found check_96bfb17d468d_31 e false = false :=
  support_iff check_96bfb17d468d_31 e
example : tests check_96bfb17d468d_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十一条（节选）　本市生活垃圾应当分类投放、分类收集、分类运输和分类处置。
主语或事项与履行记录
-/
def check_96bfb17d468d_41 : Rule :=
  ⟨"本市生活垃圾", .subject, "应当分类投放、分类收集、分类运输和分类处置"⟩
theorem rule_96bfb17d468d_41 (e : Evidence) :
    review check_96bfb17d468d_41 e = .supports ↔ e.scope check_96bfb17d468d_41.lead = .yes ∧
      e.subject check_96bfb17d468d_41.lead = .yes ∧ frameMatches check_96bfb17d468d_41 e = .yes ∧ e.excepted = .no ∧
      found check_96bfb17d468d_41 e true = true ∧ found check_96bfb17d468d_41 e false = false :=
  support_iff check_96bfb17d468d_41 e
example : tests check_96bfb17d468d_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十五条（节选）　房地产中介服务业务，应当由中介服务机构统一接受委托，并与委托人签订中介服务合同。
主语或事项与履行记录
-/
def check_b8ecd6139c28_15 : Rule :=
  ⟨"房地产中介服务业务，", .subject, "应当由中介服务机构统一接受委托，并与委托人签订中介服务合同"⟩
theorem rule_b8ecd6139c28_15 (e : Evidence) :
    review check_b8ecd6139c28_15 e = .supports ↔ e.scope check_b8ecd6139c28_15.lead = .yes ∧
      e.subject check_b8ecd6139c28_15.lead = .yes ∧ frameMatches check_b8ecd6139c28_15 e = .yes ∧ e.excepted = .no ∧
      found check_b8ecd6139c28_15 e true = true ∧ found check_b8ecd6139c28_15 e false = false :=
  support_iff check_b8ecd6139c28_15 e
example : tests check_b8ecd6139c28_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十七条（节选）　房地产中介服务机构代理销售依法准予销售的预售商品房，应当持预售人出具的委托书或者双方签订的委托合同，到市房地产行政主管部门办理备案手续。
主语或事项与履行记录
-/
def check_b8ecd6139c28_17 : Rule :=
  ⟨"房地产中介服务机构代理销售依法准予销售的预售商品房，", .subject, "应当持预售人出具的委托书或者双方签订的委托合同，到市房地产行政主管部门办理备案手续"⟩
theorem rule_b8ecd6139c28_17 (e : Evidence) :
    review check_b8ecd6139c28_17 e = .supports ↔ e.scope check_b8ecd6139c28_17.lead = .yes ∧
      e.subject check_b8ecd6139c28_17.lead = .yes ∧ frameMatches check_b8ecd6139c28_17 e = .yes ∧ e.excepted = .no ∧
      found check_b8ecd6139c28_17 e true = true ∧ found check_b8ecd6139c28_17 e false = false :=
  support_iff check_b8ecd6139c28_17 e
example : tests check_b8ecd6139c28_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四条（节选）　数字经济发展应当以数字产业化和产业数字化为核心，推进数字基础设施建设，实现数据资源价值化，提升城市治理数字化水平，营造良好发展环境，构建数字经济全要素发展体系。
主语或事项与履行记录
-/
def check_7fd2a85a6232_4 : Rule :=
  ⟨"数字经济发展", .subject, "应当以数字产业化和产业数字化为核心，推进数字基础设施建设，实现数据资源价值化，提升城市治理数字化水平，营造良好发展环境，构建数字经济全要素发展体系"⟩
theorem rule_7fd2a85a6232_4 (e : Evidence) :
    review check_7fd2a85a6232_4 e = .supports ↔ e.scope check_7fd2a85a6232_4.lead = .yes ∧
      e.subject check_7fd2a85a6232_4.lead = .yes ∧ frameMatches check_7fd2a85a6232_4 e = .yes ∧ e.excepted = .no ∧
      found check_7fd2a85a6232_4 e true = true ∧ found check_7fd2a85a6232_4 e false = false :=
  support_iff check_7fd2a85a6232_4 e
example : tests check_7fd2a85a6232_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第五十条（节选）　旅行社安排的带团导游，应当在与其建立劳动关系或者在导游专业协会注册的导游人员中选用。
主语或事项与履行记录
-/
def check_f7b9a5611aae_50 : Rule :=
  ⟨"旅行社安排的带团导游，", .subject, "应当在与其建立劳动关系或者在导游专业协会注册的导游人员中选用"⟩
theorem rule_f7b9a5611aae_50 (e : Evidence) :
    review check_f7b9a5611aae_50 e = .supports ↔ e.scope check_f7b9a5611aae_50.lead = .yes ∧
      e.subject check_f7b9a5611aae_50.lead = .yes ∧ frameMatches check_f7b9a5611aae_50 e = .yes ∧ e.excepted = .no ∧
      found check_f7b9a5611aae_50 e true = true ∧ found check_f7b9a5611aae_50 e false = false :=
  support_iff check_f7b9a5611aae_50 e
example : tests check_f7b9a5611aae_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三十四条（节选）　流溪河流域产业布局和产业转型升级，应当优先考虑自然资源条件、生态环境承载能力以及保护生态环境的需要，从源头上控制和减少污染。
主语或事项与履行记录
-/
def check_d74ff28c1361_34 : Rule :=
  ⟨"流溪河流域产业布局和产业转型升级，", .subject, "应当优先考虑自然资源条件、生态环境承载能力以及保护生态环境的需要，从源头上控制和减少污染"⟩
theorem rule_d74ff28c1361_34 (e : Evidence) :
    review check_d74ff28c1361_34 e = .supports ↔ e.scope check_d74ff28c1361_34.lead = .yes ∧
      e.subject check_d74ff28c1361_34.lead = .yes ∧ frameMatches check_d74ff28c1361_34 e = .yes ∧ e.excepted = .no ∧
      found check_d74ff28c1361_34 e true = true ∧ found check_d74ff28c1361_34 e false = false :=
  support_iff check_d74ff28c1361_34 e
example : tests check_d74ff28c1361_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第九条（节选）　在管道燃气已覆盖区域内的新建住宅及其他需要使用燃气的建设项目，应当配套建设管道燃气设施。
主语或事项与履行记录
-/
def check_bec106dd19b2_9 : Rule :=
  ⟨"在管道燃气已覆盖区域内的新建住宅及其他需要使用燃气的建设项目，", .subject, "应当配套建设管道燃气设施"⟩
theorem rule_bec106dd19b2_9 (e : Evidence) :
    review check_bec106dd19b2_9 e = .supports ↔ e.scope check_bec106dd19b2_9.lead = .yes ∧
      e.subject check_bec106dd19b2_9.lead = .yes ∧ frameMatches check_bec106dd19b2_9 e = .yes ∧ e.excepted = .no ∧
      found check_bec106dd19b2_9 e true = true ∧ found check_bec106dd19b2_9 e false = false :=
  support_iff check_bec106dd19b2_9 e
example : tests check_bec106dd19b2_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第七条（节选）　新建、改建住宅区、开发区或者进行旧城区改建，应当同时建设配套的提供邮政普遍服务的邮政设施。
主语或事项与履行记录
-/
def check_34af9452b85c_7 : Rule :=
  ⟨"新建、改建住宅区、开发区或者进行旧城区改建，", .subject, "应当同时建设配套的提供邮政普遍服务的邮政设施"⟩
theorem rule_34af9452b85c_7 (e : Evidence) :
    review check_34af9452b85c_7 e = .supports ↔ e.scope check_34af9452b85c_7.lead = .yes ∧
      e.subject check_34af9452b85c_7.lead = .yes ∧ frameMatches check_34af9452b85c_7 e = .yes ∧ e.excepted = .no ∧
      found check_34af9452b85c_7 e true = true ∧ found check_34af9452b85c_7 e false = false :=
  support_iff check_34af9452b85c_7 e
example : tests check_34af9452b85c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第二十三条（节选）　新建饮用水水厂的水源地和取水口，应当根据国土空间规划和当地的水质、水文、地质资料，以及附近地区的卫生状况和地方病、流行病等因素进行综合评价后确定。
主语或事项与履行记录
-/
def check_3f6dbab5c7fe_23 : Rule :=
  ⟨"新建饮用水水厂的水源地和取水口，", .subject, "应当根据国土空间规划和当地的水质、水文、地质资料，以及附近地区的卫生状况和地方病、流行病等因素进行综合评价后确定"⟩
theorem rule_3f6dbab5c7fe_23 (e : Evidence) :
    review check_3f6dbab5c7fe_23 e = .supports ↔ e.scope check_3f6dbab5c7fe_23.lead = .yes ∧
      e.subject check_3f6dbab5c7fe_23.lead = .yes ∧ frameMatches check_3f6dbab5c7fe_23 e = .yes ∧ e.excepted = .no ∧
      found check_3f6dbab5c7fe_23 e true = true ∧ found check_3f6dbab5c7fe_23 e false = false :=
  support_iff check_3f6dbab5c7fe_23 e
example : tests check_3f6dbab5c7fe_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
