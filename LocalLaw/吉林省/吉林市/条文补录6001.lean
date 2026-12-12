import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第二十八条（节选）　已使用的人防工程设施，必须保持工程结构和内部设施、设备完好，不得进行影响其战时使用和降低防护能力的生产经营活动。
同案履行及禁止核对
-/
def check_905357760079_28 : Rule :=
  ⟨"已使用的人防工程设施，必须", "保持工程结构和内部设施、设备完好", "不得", "进行影响其战时使用和降低防护能力的生产经营活动", .mustNot⟩
theorem rule_905357760079_28 (e : Evidence) :
    review check_905357760079_28 e = .met ↔ complete check_905357760079_28 e :=
  met_iff check_905357760079_28 e
example : tests check_905357760079_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第二十九条（节选）　使用人防工程设施的单位和个人，必须执行人防工程设施安全防火规定，并制定可行的防火和其他必要的安全措施。
同案两步履行核对
-/
def check_905357760079_29 : Rule :=
  ⟨"使用人防工程设施的单位和个人，必须", "执行人防工程设施安全防火规定", "并", "制定可行的防火和其他必要的安全措施", .must⟩
theorem rule_905357760079_29 (e : Evidence) :
    review check_905357760079_29 e = .met ↔ complete check_905357760079_29 e :=
  met_iff check_905357760079_29 e
example : tests check_905357760079_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第六条（节选）　管理中心应当按有关规定与受委托银行办理住房公积金金融业务，并与受委托银行签订委托合同。
同案两步履行核对
-/
def check_47b0e6591889_6 : Rule :=
  ⟨"管理中心应当", "按有关规定与受委托银行办理住房公积金金融业务", "并", "与受委托银行签订委托合同", .must⟩
theorem rule_47b0e6591889_6 (e : Evidence) :
    review check_47b0e6591889_6 e = .met ↔ complete check_47b0e6591889_6 e :=
  met_iff check_47b0e6591889_6 e
example : tests check_47b0e6591889_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第十六条（节选）　管理中心应当为缴存住房公积金的职工设立职工住房公积金明细账，并发放缴存住房公积金查询卡。
同案两步履行核对
-/
def check_47b0e6591889_16 : Rule :=
  ⟨"管理中心应当", "为缴存住房公积金的职工设立职工住房公积金明细账", "并", "发放缴存住房公积金查询卡", .must⟩
theorem rule_47b0e6591889_16 (e : Evidence) :
    review check_47b0e6591889_16 e = .met ↔ complete check_47b0e6591889_16 e :=
  met_iff check_47b0e6591889_16 e
example : tests check_47b0e6591889_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第二十二条（节选）　在国民经济和社会发展计划执行中，因国家或者省的计划调整引起的计划变动，市人民政府应当报市人民代表大会常务委员会备案，并且于下一年度向市人民代表大会报告。
同案两步履行核对
-/
def check_23b58d4111ba_22 : Rule :=
  ⟨"在国民经济和社会发展计划执行中，因国家或者省的计划调整引起的计划变动，市人民政府应当", "报市人民代表大会常务委员会备案", "并且", "于下一年度向市人民代表大会报告", .must⟩
theorem rule_23b58d4111ba_22 (e : Evidence) :
    review check_23b58d4111ba_22 e = .met ↔ complete check_23b58d4111ba_22 e :=
  met_iff check_23b58d4111ba_22 e
example : tests check_23b58d4111ba_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四十八条（节选）　室内装修遮挡公共供热设施影响维修、抢修的，热用户应当无条件拆除，不得拒绝。
同案履行及禁止核对
-/
def check_2e87e7ba3a0c_48 : Rule :=
  ⟨"室内装修遮挡公共供热设施影响维修、抢修的，热用户应当", "无条件拆除", "不得", "拒绝", .mustNot⟩
theorem rule_2e87e7ba3a0c_48 (e : Evidence) :
    review check_2e87e7ba3a0c_48 e = .met ↔ complete check_2e87e7ba3a0c_48 e :=
  met_iff check_2e87e7ba3a0c_48 e
example : tests check_2e87e7ba3a0c_48 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第十四条（节选）　建设施工现场，必须采取妥善保护措施，不得损坏现场及周围的绿地、树木和园林绿化设施。
同案履行及禁止核对
-/
def check_64316005f936_14 : Rule :=
  ⟨"建设施工现场，必须", "采取妥善保护措施", "不得", "损坏现场及周围的绿地、树木和园林绿化设施", .mustNot⟩
theorem rule_64316005f936_14 (e : Evidence) :
    review check_64316005f936_14 e = .met ↔ complete check_64316005f936_14 e :=
  met_iff check_64316005f936_14 e
example : tests check_64316005f936_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第十八条（节选）　依附设施的建设、管理及养护，应当符合城市道路的设计和养护规范，并设置行业或者专业标志。
同案两步履行核对
-/
def check_0ecadfda04d0_18 : Rule :=
  ⟨"依附设施的建设、管理及养护，应当", "符合城市道路的设计和养护规范", "并", "设置行业或者专业标志", .must⟩
theorem rule_0ecadfda04d0_18 (e : Evidence) :
    review check_0ecadfda04d0_18 e = .met ↔ complete check_0ecadfda04d0_18 e :=
  met_iff check_0ecadfda04d0_18 e
example : tests check_0ecadfda04d0_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第三十八条（节选）　导游人员从事导游活动，应当经旅行社或者导游服务中心委派，不得私自承揽或者以其他方式直接承揽导游业务。
同案履行及禁止核对
-/
def check_ef06595ad1cd_38 : Rule :=
  ⟨"导游人员从事导游活动，应当", "经旅行社或者导游服务中心委派", "不得", "私自承揽或者以其他方式直接承揽导游业务", .mustNot⟩
theorem rule_ef06595ad1cd_38 (e : Evidence) :
    review check_ef06595ad1cd_38 e = .met ↔ complete check_ef06595ad1cd_38 e :=
  met_iff check_ef06595ad1cd_38 e
example : tests check_ef06595ad1cd_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第十二条（节选）　无疫区的家禽、家畜等动物应当实行舍饲圈养或者定点放养，并逐步取缔散养。
同案两步履行核对
-/
def check_a3aea6a8be44_12 : Rule :=
  ⟨"无疫区的家禽、家畜等动物应当", "实行舍饲圈养或者定点放养", "并", "逐步取缔散养", .must⟩
theorem rule_a3aea6a8be44_12 (e : Evidence) :
    review check_a3aea6a8be44_12 e = .met ↔ complete check_a3aea6a8be44_12 e :=
  met_iff check_a3aea6a8be44_12 e
example : tests check_a3aea6a8be44_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十七条（节选）　物业服务费收取具体标准应当在前期物业服务合同或者物业服务合同中约定，并在物业管理区域内显著位置或者收费地点予以公示。
同案两步履行核对
-/
def check_eb7a7c354e0f_57 : Rule :=
  ⟨"物业服务费收取具体标准应当", "在前期物业服务合同或者物业服务合同中约定", "并", "在物业管理区域内显著位置或者收费地点予以公示", .must⟩
theorem rule_eb7a7c354e0f_57 (e : Evidence) :
    review check_eb7a7c354e0f_57 e = .met ↔ complete check_eb7a7c354e0f_57 e :=
  met_iff check_eb7a7c354e0f_57 e
example : tests check_eb7a7c354e0f_57 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
