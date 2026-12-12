import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第四十三条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当密闭或者采取其他措施防止物料遗撒、泄漏造成扬尘污染，并按照规定的时间、路线行驶。
同案两步履行核对
-/
def check_56768805f4ca_43 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "密闭或者采取其他措施防止物料遗撒、泄漏造成扬尘污染", "并", "按照规定的时间、路线行驶", .must⟩
theorem rule_56768805f4ca_43 (e : Evidence) :
    review check_56768805f4ca_43 e = .met ↔ complete check_56768805f4ca_43 e :=
  met_iff check_56768805f4ca_43 e
example : tests check_56768805f4ca_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第十一条（节选）　报刊、广播、电视、互联网等媒体应当普及生活垃圾分类知识的公益宣传，引导社会公众形成良好的生活垃圾分类习惯。
并列行动分别核对
-/
def check_ae5fe15a34b6_11 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体应当", "普及生活垃圾分类知识的公益宣传", "", "引导社会公众形成良好的生活垃圾分类习惯", .must⟩
theorem rule_ae5fe15a34b6_11 (e : Evidence) :
    review check_ae5fe15a34b6_11 e = .met ↔ complete check_ae5fe15a34b6_11 e :=
  met_iff check_ae5fe15a34b6_11 e
example : tests check_ae5fe15a34b6_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
