import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十条（节选）　城市的公共绿地、风景林地和道路绿化带等绿化工程的设计方案，应当委托具有相应资质的单位承担，并按照规定报城市绿化主管部门或者其上级主管部门审批。
同案两步履行核对
-/
def check_31bf17b1427c_10 : Rule :=
  ⟨"城市的公共绿地、风景林地和道路绿化带等绿化工程的设计方案，应当", "委托具有相应资质的单位承担", "并", "按照规定报城市绿化主管部门或者其上级主管部门审批", .must⟩
theorem rule_31bf17b1427c_10 (e : Evidence) :
    review check_31bf17b1427c_10 e = .met ↔ complete check_31bf17b1427c_10 e :=
  met_iff check_31bf17b1427c_10 e
example : tests check_31bf17b1427c_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四十条（节选）　运输渣土、砂石、土方、灰浆、粪便等散装、流体货物的车辆，应当密闭、全覆盖运输，不得沿途遗撒、泄漏、带泥运行。
同案履行及禁止核对
-/
def check_aca150766727_40 : Rule :=
  ⟨"运输渣土、砂石、土方、灰浆、粪便等散装、流体货物的车辆，应当", "密闭、全覆盖运输", "不得", "沿途遗撒、泄漏、带泥运行", .mustNot⟩
theorem rule_aca150766727_40 (e : Evidence) :
    review check_aca150766727_40 e = .met ↔ complete check_aca150766727_40 e :=
  met_iff check_aca150766727_40 e
example : tests check_aca150766727_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
