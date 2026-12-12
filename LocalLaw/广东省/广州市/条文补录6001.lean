import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第十八条（节选）　构筑物应当与构筑物所依附的土地、海域、空间一并登记，并保持权利主体一致。
同案两步履行核对
-/
def check_7def60b050f4_18 : Rule :=
  ⟨"构筑物应当", "与构筑物所依附的土地、海域、空间一并登记", "并", "保持权利主体一致", .must⟩
theorem rule_7def60b050f4_18 (e : Evidence) :
    review check_7def60b050f4_18 e = .met ↔ complete check_7def60b050f4_18 e :=
  met_iff check_7def60b050f4_18 e
example : tests check_7def60b050f4_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第十四条（节选）　知识城管委会应当建立知识城重大事项决策咨询机制，设立决策咨询专家委员会。
并列行动分别核对
-/
def check_49c462488d24_14 : Rule :=
  ⟨"知识城管委会应当", "建立知识城重大事项决策咨询机制", "", "设立决策咨询专家委员会", .must⟩
theorem rule_49c462488d24_14 (e : Evidence) :
    review check_49c462488d24_14 e = .met ↔ complete check_49c462488d24_14 e :=
  met_iff check_49c462488d24_14 e
example : tests check_49c462488d24_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第二十四条（节选）　电力设施产权人或者管理人应当及时回复，并予以配合。
同案两步履行核对
-/
def check_29dd1a75d8ad_24 : Rule :=
  ⟨"电力设施产权人或者管理人应当", "及时回复", "并", "予以配合", .must⟩
theorem rule_29dd1a75d8ad_24 (e : Evidence) :
    review check_29dd1a75d8ad_24 e = .met ↔ complete check_29dd1a75d8ad_24 e :=
  met_iff check_29dd1a75d8ad_24 e
example : tests check_29dd1a75d8ad_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十四条（节选）　南沙新区应当支持和引导本辖区内的单位和个人参与南沙新区的社会事务管理，保障其知情权、参与权、表达权和监督权。
并列行动分别核对
-/
def check_2779f59e98d6_64 : Rule :=
  ⟨"南沙新区应当", "支持和引导本辖区内的单位和个人参与南沙新区的社会事务管理", "", "保障其知情权、参与权、表达权和监督权", .must⟩
theorem rule_2779f59e98d6_64 (e : Evidence) :
    review check_2779f59e98d6_64 e = .met ↔ complete check_2779f59e98d6_64 e :=
  met_iff check_2779f59e98d6_64 e
example : tests check_2779f59e98d6_64 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第二十二条（节选）　博物馆应当完善法人治理结构，逐步建立健全理事会制度。
并列行动分别核对
-/
def check_a7d4bffbd845_22 : Rule :=
  ⟨"博物馆应当", "完善法人治理结构", "", "逐步建立健全理事会制度", .must⟩
theorem rule_a7d4bffbd845_22 (e : Evidence) :
    review check_a7d4bffbd845_22 e = .met ↔ complete check_a7d4bffbd845_22 e :=
  met_iff check_a7d4bffbd845_22 e
example : tests check_a7d4bffbd845_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第八条（节选）　下级国土空间规划应当服从上级国土空间规划，不得突破上级国土空间规划约束性指标和管控要求。
同案履行及禁止核对
-/
def check_394abda6a156_8 : Rule :=
  ⟨"下级国土空间规划应当", "服从上级国土空间规划", "不得", "突破上级国土空间规划约束性指标和管控要求", .mustNot⟩
theorem rule_394abda6a156_8 (e : Evidence) :
    review check_394abda6a156_8 e = .met ↔ complete check_394abda6a156_8 e :=
  met_iff check_394abda6a156_8 e
example : tests check_394abda6a156_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第二十七条（节选）　城市管理综合执法机关对先行登记保存、查封、扣押的工具和其他物品，应当妥善保管，不得使用或者损毁。
同案履行及禁止核对
-/
def check_cc21165aaf13_27 : Rule :=
  ⟨"城市管理综合执法机关对先行登记保存、查封、扣押的工具和其他物品，应当", "妥善保管", "不得", "使用或者损毁", .mustNot⟩
theorem rule_cc21165aaf13_27 (e : Evidence) :
    review check_cc21165aaf13_27 e = .met ↔ complete check_cc21165aaf13_27 e :=
  met_iff check_cc21165aaf13_27 e
example : tests check_cc21165aaf13_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第五条（节选）　城市管理行政主管部门收到通报后应当及时查处，并将处理情况及时告知街道办事处或者镇人民政府。
同案两步履行核对
-/
def check_96bfb17d468d_5 : Rule :=
  ⟨"城市管理行政主管部门收到通报后应当", "及时查处", "并", "将处理情况及时告知街道办事处或者镇人民政府", .must⟩
theorem rule_96bfb17d468d_5 (e : Evidence) :
    review check_96bfb17d468d_5 e = .met ↔ complete check_96bfb17d468d_5 e :=
  met_iff check_96bfb17d468d_5 e
example : tests check_96bfb17d468d_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第二十九条（节选）　车辆运输的液体、散装物品，应当密封、包扎、覆盖，不得撒漏。
同案履行及禁止核对
-/
def check_96bfb17d468d_29 : Rule :=
  ⟨"车辆运输的液体、散装物品，应当", "密封、包扎、覆盖", "不得", "撒漏", .mustNot⟩
theorem rule_96bfb17d468d_29 (e : Evidence) :
    review check_96bfb17d468d_29 e = .met ↔ complete check_96bfb17d468d_29 e :=
  met_iff check_96bfb17d468d_29 e
example : tests check_96bfb17d468d_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十六条（节选）　食品加工、饮食经营者和单位食堂产生的餐厨垃圾应当单独收集，不得排入下水道或者混入其他生活垃圾排放。
同案履行及禁止核对
-/
def check_96bfb17d468d_46 : Rule :=
  ⟨"食品加工、饮食经营者和单位食堂产生的餐厨垃圾应当", "单独收集", "不得", "排入下水道或者混入其他生活垃圾排放", .mustNot⟩
theorem rule_96bfb17d468d_46 (e : Evidence) :
    review check_96bfb17d468d_46 e = .met ↔ complete check_96bfb17d468d_46 e :=
  met_iff check_96bfb17d468d_46 e
example : tests check_96bfb17d468d_46 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十八条（节选）　建筑垃圾必须运至城市管理行政主管部门指定的场所处置，不得混入生活垃圾排放。
同案履行及禁止核对
-/
def check_96bfb17d468d_48 : Rule :=
  ⟨"建筑垃圾必须", "运至城市管理行政主管部门指定的场所处置", "不得", "混入生活垃圾排放", .mustNot⟩
theorem rule_96bfb17d468d_48 (e : Evidence) :
    review check_96bfb17d468d_48 e = .met ↔ complete check_96bfb17d468d_48 e :=
  met_iff check_96bfb17d468d_48 e
example : tests check_96bfb17d468d_48 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十五条（节选）　幼儿园的设施设备、装修装饰材料、用品用具和玩具教具材料等，应当符合国家安全质量标准和环境保护要求，不得在危及或者可能危及幼儿人身安全与身心健康的建筑、设施及环境中开展保育教育活动。
同案履行及禁止核对
-/
def check_9d783a2744d0_45 : Rule :=
  ⟨"幼儿园的设施设备、装修装饰材料、用品用具和玩具教具材料等，应当", "符合国家安全质量标准和环境保护要求", "不得", "在危及或者可能危及幼儿人身安全与身心健康的建筑、设施及环境中开展保育教育活动", .mustNot⟩
theorem rule_9d783a2744d0_45 (e : Evidence) :
    review check_9d783a2744d0_45 e = .met ↔ complete check_9d783a2744d0_45 e :=
  met_iff check_9d783a2744d0_45 e
example : tests check_9d783a2744d0_45 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第十五条（节选）　火葬地区内的坟墓需迁移，用地单位或者个人必须与当地殡葬管理机构联系起葬火化事宜，不得私自发包乱迁或者易地重葬。
同案履行及禁止核对
-/
def check_32b2fa54186e_15 : Rule :=
  ⟨"火葬地区内的坟墓需迁移，用地单位或者个人必须", "与当地殡葬管理机构联系起葬火化事宜", "不得", "私自发包乱迁或者易地重葬", .mustNot⟩
theorem rule_32b2fa54186e_15 (e : Evidence) :
    review check_32b2fa54186e_15 e = .met ↔ complete check_32b2fa54186e_15 e :=
  met_iff check_32b2fa54186e_15 e
example : tests check_32b2fa54186e_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第二十四条（节选）　从事水域生活垃圾经营性清捞、收集、运输服务的企业应当将清捞、收集的垃圾运至转运站点，不得随意倾倒、抛撒或者堆放。
同案履行及禁止核对
-/
def check_d3b001ac09d2_24 : Rule :=
  ⟨"从事水域生活垃圾经营性清捞、收集、运输服务的企业应当", "将清捞、收集的垃圾运至转运站点", "不得", "随意倾倒、抛撒或者堆放", .mustNot⟩
theorem rule_d3b001ac09d2_24 (e : Evidence) :
    review check_d3b001ac09d2_24 e = .met ↔ complete check_d3b001ac09d2_24 e :=
  met_iff check_d3b001ac09d2_24 e
example : tests check_d3b001ac09d2_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第四条（节选）　生活垃圾处理应当遵循政府主导、全民参与、城乡统筹、系统推进的原则，实行减量化、资源化、无害化管理。
并列行动分别核对
-/
def check_b0306e9adc9d_4 : Rule :=
  ⟨"生活垃圾处理应当", "遵循政府主导、全民参与、城乡统筹、系统推进的原则", "", "实行减量化、资源化、无害化管理", .must⟩
theorem rule_b0306e9adc9d_4 (e : Evidence) :
    review check_b0306e9adc9d_4 e = .met ↔ complete check_b0306e9adc9d_4 e :=
  met_iff check_b0306e9adc9d_4 e
example : tests check_b0306e9adc9d_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六十条（节选）　申报科技计划项目、参加科技创新产品政府采购、申请科技创新财政资金等活动的单位或者个人应当提交未侵犯知识产权的书面承诺，并在签订协议时约定违背承诺的责任。
同案两步履行核对
-/
def check_ff3556877d73_60 : Rule :=
  ⟨"申报科技计划项目、参加科技创新产品政府采购、申请科技创新财政资金等活动的单位或者个人应当", "提交未侵犯知识产权的书面承诺", "并", "在签订协议时约定违背承诺的责任", .must⟩
theorem rule_ff3556877d73_60 (e : Evidence) :
    review check_ff3556877d73_60 e = .met ↔ complete check_ff3556877d73_60 e :=
  met_iff check_ff3556877d73_60 e
example : tests check_ff3556877d73_60 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第六条（节选）　预防职务犯罪工作应当遵守法律、法规，维护国家机关和有关单位的正常工作、生产和经营秩序。
并列行动分别核对
-/
def check_d5f65e098446_6 : Rule :=
  ⟨"预防职务犯罪工作应当", "遵守法律、法规", "", "维护国家机关和有关单位的正常工作、生产和经营秩序", .must⟩
theorem rule_d5f65e098446_6 (e : Evidence) :
    review check_d5f65e098446_6 e = .met ↔ complete check_d5f65e098446_6 e :=
  met_iff check_d5f65e098446_6 e
example : tests check_d5f65e098446_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第十七条（节选）　国家机关和有关单位的主要负责人应当将预防职务犯罪工作纳入本机关或者本单位的工作目标管理，并指定相关机构承担预防职务犯罪的具体工作。
同案两步履行核对
-/
def check_d5f65e098446_17 : Rule :=
  ⟨"国家机关和有关单位的主要负责人应当", "将预防职务犯罪工作纳入本机关或者本单位的工作目标管理", "并", "指定相关机构承担预防职务犯罪的具体工作", .must⟩
theorem rule_d5f65e098446_17 (e : Evidence) :
    review check_d5f65e098446_17 e = .met ↔ complete check_d5f65e098446_17 e :=
  met_iff check_d5f65e098446_17 e
example : tests check_d5f65e098446_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
