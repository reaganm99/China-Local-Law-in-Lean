import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十一条（节选）　公共交通规划应当确定公共交通在综合交通体系中的比例和规模、优先发展公共交通的措施、区域交通的衔接和优化方案，并注重与其他重大工程项目相衔接。
同案两步履行核对
-/
def check_efc1c5e5ae5d_11 : Rule :=
  ⟨"公共交通规划应当", "确定公共交通在综合交通体系中的比例和规模、优先发展公共交通的措施、区域交通的衔接和优化方案", "并", "注重与其他重大工程项目相衔接", .must⟩
theorem rule_efc1c5e5ae5d_11 (e : Evidence) :
    review check_efc1c5e5ae5d_11 e = .met ↔ complete check_efc1c5e5ae5d_11 e :=
  met_iff check_efc1c5e5ae5d_11 e
example : tests check_efc1c5e5ae5d_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推动本行政区域社会主义精神文明建设。
并列行动分别核对
-/
def check_a4984693d1e8_7 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推动本行政区域社会主义精神文明建设", .must⟩
theorem rule_a4984693d1e8_7 (e : Evidence) :
    review check_a4984693d1e8_7 e = .met ↔ complete check_a4984693d1e8_7 e :=
  met_iff check_a4984693d1e8_7 e
example : tests check_a4984693d1e8_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第二十二条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的机动车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_4a6dbf91c731_22 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的机动车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_4a6dbf91c731_22 (e : Evidence) :
    review check_4a6dbf91c731_22 e = .met ↔ complete check_4a6dbf91c731_22 e :=
  met_iff check_4a6dbf91c731_22 e
example : tests check_4a6dbf91c731_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第三十八条（节选）　物业管理区域内，供水、供电、供气、供热、通讯、有线电视等专业经营单位应当向最终用户收取有关费用，不得强制物业服务人代收费用。
同案履行及禁止核对
-/
def check_c1de956f4ed7_38 : Rule :=
  ⟨"物业管理区域内，供水、供电、供气、供热、通讯、有线电视等专业经营单位应当", "向最终用户收取有关费用", "不得", "强制物业服务人代收费用", .mustNot⟩
theorem rule_c1de956f4ed7_38 (e : Evidence) :
    review check_c1de956f4ed7_38 e = .met ↔ complete check_c1de956f4ed7_38 e :=
  met_iff check_c1de956f4ed7_38 e
example : tests check_c1de956f4ed7_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第十九条（节选）　新建、改建、扩建建设项目，应当按照标准配套建设生活垃圾分类设施，并与建设项目主体工程同步设计、同步建设、同步验收、同步交付使用。
同案两步履行核对
-/
def check_f9da8cd4ec11_19 : Rule :=
  ⟨"新建、改建、扩建建设项目，应当", "按照标准配套建设生活垃圾分类设施", "并", "与建设项目主体工程同步设计、同步建设、同步验收、同步交付使用", .must⟩
theorem rule_f9da8cd4ec11_19 (e : Evidence) :
    review check_f9da8cd4ec11_19 e = .met ↔ complete check_f9da8cd4ec11_19 e :=
  met_iff check_f9da8cd4ec11_19 e
example : tests check_f9da8cd4ec11_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
