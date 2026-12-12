import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第四条（节选）　省人大常委会和设区的市、定州市、辛集市人大常委会应当为代表建议、批评和意见工作提供必要的条件和服务。全省各级机关、组织和企业事业单位应当为代表建议、批评和意见工作提供便利。
两项义务分句核对
-/
def check_4a7ff8c618e2_4 : Rule :=
  ⟨⟨"省人大常委会和设区的市、定州市、辛集市人大常委会", .must, "为代表建议、批评和意见工作提供必要的条件和服务"⟩, ⟨"全省各级机关、组织和企业事业单位", .must, "为代表建议、批评和意见工作提供便利"⟩⟩
theorem rule_4a7ff8c618e2_4 (e : Evidence) :
    review check_4a7ff8c618e2_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4a7ff8c618e2_4.first = .yes ∧ e.happened true check_4a7ff8c618e2_4.first = desired .must) ∧
      (e.applies false check_4a7ff8c618e2_4.second = .yes ∧ e.happened false check_4a7ff8c618e2_4.second = desired .must) :=
  both_iff check_4a7ff8c618e2_4 e
example : tests check_4a7ff8c618e2_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十三条（节选）　省人民代表大会常务委员会法制工作委员会应当在本届常务委员会任期届满的三个月前，启动下一届立法规划草案项目征集工作。省人民代表大会常务委员会法制工作委员会应当在每年第四季度对各方面提出的立法建议项目进行综合研究，启动下一年度立法计划草案拟订工作。
两项义务分句核对
-/
def check_acb76ce5812d_13 : Rule :=
  ⟨⟨"省人民代表大会常务委员会法制工作委员会", .must, "在本届常务委员会任期届满的三个月前，启动下一届立法规划草案项目征集工作"⟩, ⟨"省人民代表大会常务委员会法制工作委员会", .must, "在每年第四季度对各方面提出的立法建议项目进行综合研究，启动下一年度立法计划草案拟订工作"⟩⟩
theorem rule_acb76ce5812d_13 (e : Evidence) :
    review check_acb76ce5812d_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_acb76ce5812d_13.first = .yes ∧ e.happened true check_acb76ce5812d_13.first = desired .must) ∧
      (e.applies false check_acb76ce5812d_13.second = .yes ∧ e.happened false check_acb76ce5812d_13.second = desired .must) :=
  both_iff check_acb76ce5812d_13 e
example : tests check_acb76ce5812d_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二十三条（节选）　机关、人民团体、国有企业事业单位应当带头厉行节约，按照健康、从简原则提供饮食，建立用餐动态管理制度，按需备餐、供餐，杜绝餐饮浪费。餐饮服务经营者应当在服务场所设置节俭消费标识，提示消费者适量点餐。
两项义务分句核对
-/
def check_8b9a2175b1ed_23 : Rule :=
  ⟨⟨"机关、人民团体、国有企业事业单位", .must, "带头厉行节约，按照健康、从简原则提供饮食，建立用餐动态管理制度，按需备餐、供餐，杜绝餐饮浪费"⟩, ⟨"餐饮服务经营者", .must, "在服务场所设置节俭消费标识，提示消费者适量点餐"⟩⟩
theorem rule_8b9a2175b1ed_23 (e : Evidence) :
    review check_8b9a2175b1ed_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8b9a2175b1ed_23.first = .yes ∧ e.happened true check_8b9a2175b1ed_23.first = desired .must) ∧
      (e.applies false check_8b9a2175b1ed_23.second = .yes ∧ e.happened false check_8b9a2175b1ed_23.second = desired .must) :=
  both_iff check_8b9a2175b1ed_23 e
example : tests check_8b9a2175b1ed_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第八条（节选）　教师必须贯彻国家教育方针，加强学习，提高教育教学质量和科研水平，完成教育工作任务。教师应当维护学校正常的教学秩序，保障学校财产不受损害。
两项义务分句核对
-/
def check_63b1c111e238_8 : Rule :=
  ⟨⟨"教师", .must, "贯彻国家教育方针，加强学习，提高教育教学质量和科研水平，完成教育工作任务"⟩, ⟨"教师", .must, "维护学校正常的教学秩序，保障学校财产不受损害"⟩⟩
theorem rule_63b1c111e238_8 (e : Evidence) :
    review check_63b1c111e238_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_63b1c111e238_8.first = .yes ∧ e.happened true check_63b1c111e238_8.first = desired .must) ∧
      (e.applies false check_63b1c111e238_8.second = .yes ∧ e.happened false check_63b1c111e238_8.second = desired .must) :=
  both_iff check_63b1c111e238_8 e
example : tests check_63b1c111e238_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第六条（节选）　各级人民政府应当对文物保护志愿者开展文物保护的活动给予支持；文物行政主管部门应当对文物保护志愿者进行培训、指导。
两项义务分句核对
-/
def check_b2b559d2d279_6 : Rule :=
  ⟨⟨"各级人民政府", .must, "对文物保护志愿者开展文物保护的活动给予支持"⟩, ⟨"文物行政主管部门", .must, "对文物保护志愿者进行培训、指导"⟩⟩
theorem rule_b2b559d2d279_6 (e : Evidence) :
    review check_b2b559d2d279_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b2b559d2d279_6.first = .yes ∧ e.happened true check_b2b559d2d279_6.first = desired .must) ∧
      (e.applies false check_b2b559d2d279_6.second = .yes ∧ e.happened false check_b2b559d2d279_6.second = desired .must) :=
  both_iff check_b2b559d2d279_6 e
example : tests check_b2b559d2d279_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第四十三条（节选）　各级防汛指挥机构必须储备一定数量的防汛抢险物资；有重点防洪任务的单位和个人应当储备必要的防汛抢险工具、物料。
两项义务分句核对
-/
def check_b1dc87ef592f_43 : Rule :=
  ⟨⟨"各级防汛指挥机构", .must, "储备一定数量的防汛抢险物资"⟩, ⟨"有重点防洪任务的单位和个人", .must, "储备必要的防汛抢险工具、物料"⟩⟩
theorem rule_b1dc87ef592f_43 (e : Evidence) :
    review check_b1dc87ef592f_43 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b1dc87ef592f_43.first = .yes ∧ e.happened true check_b1dc87ef592f_43.first = desired .must) ∧
      (e.applies false check_b1dc87ef592f_43.second = .yes ∧ e.happened false check_b1dc87ef592f_43.second = desired .must) :=
  both_iff check_b1dc87ef592f_43 e
example : tests check_b1dc87ef592f_43 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第四条（节选）　律师应当保守在执业活动中知悉的国家秘密、商业秘密，不得泄露当事人和其他人的个人隐私。
先义务后禁止分句核对
-/
def check_bc4e25ffa328_4 : Rule :=
  ⟨⟨"律师", .must, "保守在执业活动中知悉的国家秘密、商业秘密"⟩, ⟨"律师", .mustNot, "泄露当事人和其他人的个人隐私"⟩⟩
theorem rule_bc4e25ffa328_4 (e : Evidence) :
    review check_bc4e25ffa328_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bc4e25ffa328_4.first = .yes ∧ e.happened true check_bc4e25ffa328_4.first = desired .must) ∧
      (e.applies false check_bc4e25ffa328_4.second = .yes ∧ e.happened false check_bc4e25ffa328_4.second = desired .mustNot) :=
  both_iff check_bc4e25ffa328_4 e
example : tests check_bc4e25ffa328_4 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第三十七条（节选）　村镇的主要街道和学校、广场、市场、车站等公共场所应当保持整洁，不得随意堆放粪便、垃圾、柴草和建筑材料等。
先义务后禁止分句核对
-/
def check_b963c3a0416f_37 : Rule :=
  ⟨⟨"村镇的主要街道和学校、广场、市场、车站等公共场所", .must, "保持整洁"⟩, ⟨"村镇的主要街道和学校、广场、市场、车站等公共场所", .mustNot, "随意堆放粪便、垃圾、柴草和建筑材料等"⟩⟩
theorem rule_b963c3a0416f_37 (e : Evidence) :
    review check_b963c3a0416f_37 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b963c3a0416f_37.first = .yes ∧ e.happened true check_b963c3a0416f_37.first = desired .must) ∧
      (e.applies false check_b963c3a0416f_37.second = .yes ∧ e.happened false check_b963c3a0416f_37.second = desired .mustNot) :=
  both_iff check_b963c3a0416f_37 e
example : tests check_b963c3a0416f_37 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十七条（节选）　海域使用权人应当自取得海域使用权之日起一年内开发使用海域，不得造成海域闲置。
先义务后禁止分句核对
-/
def check_67c069c82dd8_27 : Rule :=
  ⟨⟨"海域使用权人", .must, "自取得海域使用权之日起一年内开发使用海域"⟩, ⟨"海域使用权人", .mustNot, "造成海域闲置"⟩⟩
theorem rule_67c069c82dd8_27 (e : Evidence) :
    review check_67c069c82dd8_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_67c069c82dd8_27.first = .yes ∧ e.happened true check_67c069c82dd8_27.first = desired .must) ∧
      (e.applies false check_67c069c82dd8_27.second = .yes ∧ e.happened false check_67c069c82dd8_27.second = desired .mustNot) :=
  both_iff check_67c069c82dd8_27 e
example : tests check_67c069c82dd8_27 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第六条（节选）　企业事业单位和其他生产经营者应当防止、减少环境污染和生态破坏，对所造成的损害依法承担责任。公民应当增强生态环境保护意识，践行绿色消费理念，采取低碳、节俭的生活方式，自觉履行生态环境保护义务。
两项义务分句核对
-/
def check_11bc839b1335_6 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "防止、减少环境污染和生态破坏，对所造成的损害依法承担责任"⟩, ⟨"公民", .must, "增强生态环境保护意识，践行绿色消费理念，采取低碳、节俭的生活方式，自觉履行生态环境保护义务"⟩⟩
theorem rule_11bc839b1335_6 (e : Evidence) :
    review check_11bc839b1335_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_11bc839b1335_6.first = .yes ∧ e.happened true check_11bc839b1335_6.first = desired .must) ∧
      (e.applies false check_11bc839b1335_6.second = .yes ∧ e.happened false check_11bc839b1335_6.second = desired .must) :=
  both_iff check_11bc839b1335_6 e
example : tests check_11bc839b1335_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第四条（节选）　各级人民政府不得将政府统计机构作为地方计划目标完成的责任单位。各级人民政府、县级以上人民政府统计机构和有关部门不得向统计调查对象分解统计数据任务。
两项禁止分句核对
-/
def check_874a5b5acecb_4 : Rule :=
  ⟨⟨"各级人民政府", .mustNot, "将政府统计机构作为地方计划目标完成的责任单位"⟩, ⟨"各级人民政府、县级以上人民政府统计机构和有关部门", .mustNot, "向统计调查对象分解统计数据任务"⟩⟩
theorem rule_874a5b5acecb_4 (e : Evidence) :
    review check_874a5b5acecb_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_874a5b5acecb_4.first = .yes ∧ e.happened true check_874a5b5acecb_4.first = desired .mustNot) ∧
      (e.applies false check_874a5b5acecb_4.second = .yes ∧ e.happened false check_874a5b5acecb_4.second = desired .mustNot) :=
  both_iff check_874a5b5acecb_4 e
example : tests check_874a5b5acecb_4 =
    [.forbidden, .forbidden, .satisfied, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第三十二条（节选）　养老机构应当与接受服务的老年人或者其代理人签订服务协议，并按照服务协议开展养老服务，不得损害老年人人身和财产权益。
先义务后禁止分句核对
-/
def check_278e2a2c3dd0_32 : Rule :=
  ⟨⟨"养老机构", .must, "与接受服务的老年人或者其代理人签订服务协议，并按照服务协议开展养老服务"⟩, ⟨"养老机构", .mustNot, "损害老年人人身和财产权益"⟩⟩
theorem rule_278e2a2c3dd0_32 (e : Evidence) :
    review check_278e2a2c3dd0_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_278e2a2c3dd0_32.first = .yes ∧ e.happened true check_278e2a2c3dd0_32.first = desired .must) ∧
      (e.applies false check_278e2a2c3dd0_32.second = .yes ∧ e.happened false check_278e2a2c3dd0_32.second = desired .mustNot) :=
  both_iff check_278e2a2c3dd0_32 e
example : tests check_278e2a2c3dd0_32 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第四十七条（节选）　设区的市、县（市、区）人民政府应当设立与本行政区域内老年人口规模相适应的老年活动中心；乡镇人民政府、街道办事处应当设立老年活动场所；
两项义务分句核对
-/
def check_278e2a2c3dd0_47 : Rule :=
  ⟨⟨"设区的市、县（市、区）人民政府", .must, "设立与本行政区域内老年人口规模相适应的老年活动中心"⟩, ⟨"乡镇人民政府、街道办事处", .must, "设立老年活动场所"⟩⟩
theorem rule_278e2a2c3dd0_47 (e : Evidence) :
    review check_278e2a2c3dd0_47 e = (.satisfied, .satisfied) ↔
      (e.applies true check_278e2a2c3dd0_47.first = .yes ∧ e.happened true check_278e2a2c3dd0_47.first = desired .must) ∧
      (e.applies false check_278e2a2c3dd0_47.second = .yes ∧ e.happened false check_278e2a2c3dd0_47.second = desired .must) :=
  both_iff check_278e2a2c3dd0_47 e
example : tests check_278e2a2c3dd0_47 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第二十九条（节选）　出租汽车驾驶员应当依法取得相应从业资格，经服务所在地交通运输主管部门从业资格注册后方可从事出租汽车客运服务。巡游车驾驶员应当配发巡游车服务监督卡。
两项义务分句核对
-/
def check_58bf283e4050_29 : Rule :=
  ⟨⟨"出租汽车驾驶员", .must, "依法取得相应从业资格，经服务所在地交通运输主管部门从业资格注册后方可从事出租汽车客运服务"⟩, ⟨"巡游车驾驶员", .must, "配发巡游车服务监督卡"⟩⟩
theorem rule_58bf283e4050_29 (e : Evidence) :
    review check_58bf283e4050_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_58bf283e4050_29.first = .yes ∧ e.happened true check_58bf283e4050_29.first = desired .must) ∧
      (e.applies false check_58bf283e4050_29.second = .yes ∧ e.happened false check_58bf283e4050_29.second = desired .must) :=
  both_iff check_58bf283e4050_29 e
example : tests check_58bf283e4050_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
