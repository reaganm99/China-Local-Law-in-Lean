import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第三十二条（节选）　装饰装修产生的垃圾，应当按照国家有关规定清运处置，不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧。
同案履行及禁止核对
-/
def check_58291c31fa99_32 : Rule :=
  ⟨"装饰装修产生的垃圾，应当", "按照国家有关规定清运处置", "不得", "擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧", .mustNot⟩
theorem rule_58291c31fa99_32 (e : Evidence) :
    review check_58291c31fa99_32 e = .met ↔ complete check_58291c31fa99_32 e :=
  met_iff check_58291c31fa99_32 e
example : tests check_58291c31fa99_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第十七条（节选）　露天停车场的场地、通道应当硬化、绿化或者透水铺装，并采取洒水等防尘措施。
同案两步履行核对
-/
def check_c17c298c4dee_17 : Rule :=
  ⟨"露天停车场的场地、通道应当", "硬化、绿化或者透水铺装", "并", "采取洒水等防尘措施", .must⟩
theorem rule_c17c298c4dee_17 (e : Evidence) :
    review check_c17c298c4dee_17 e = .met ↔ complete check_c17c298c4dee_17 e :=
  met_iff check_c17c298c4dee_17 e
example : tests check_c17c298c4dee_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第十八条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_c17c298c4dee_18 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_c17c298c4dee_18 (e : Evidence) :
    review check_c17c298c4dee_18 e = .met ↔ complete check_c17c298c4dee_18 e :=
  met_iff check_c17c298c4dee_18 e
example : tests check_c17c298c4dee_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
