import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第十一条（节选）　依附城市临街建筑物设置各类管线、油烟管道，一般应当避开建筑物正面或者主干道一侧，并保持其外观整洁、安全。
同案两步履行核对
-/
def check_dca5e18cc380_11 : Rule :=
  ⟨"依附城市临街建筑物设置各类管线、油烟管道，一般应当", "避开建筑物正面或者主干道一侧", "并", "保持其外观整洁、安全", .must⟩
theorem rule_dca5e18cc380_11 (e : Evidence) :
    review check_dca5e18cc380_11 e = .met ↔ complete check_dca5e18cc380_11 e :=
  met_iff check_dca5e18cc380_11 e
example : tests check_dca5e18cc380_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十三条（节选）　在城市市区内运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当包扎、覆盖、密闭，不得在运输途中遗撒、泄漏。
同案履行及禁止核对
-/
def check_dca5e18cc380_23 : Rule :=
  ⟨"在城市市区内运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "包扎、覆盖、密闭", "不得", "在运输途中遗撒、泄漏", .mustNot⟩
theorem rule_dca5e18cc380_23 (e : Evidence) :
    review check_dca5e18cc380_23 e = .met ↔ complete check_dca5e18cc380_23 e :=
  met_iff check_dca5e18cc380_23 e
example : tests check_dca5e18cc380_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第八条（节选）　市、县（区）人民政府及有关部门、新闻媒体应当加强河道管理保护的宣传教育，引导公众自觉遵守河道管理保护的法律法规。
并列行动分别核对
-/
def check_ffc351d45fd7_8 : Rule :=
  ⟨"市、县（区）人民政府及有关部门、新闻媒体应当", "加强河道管理保护的宣传教育", "", "引导公众自觉遵守河道管理保护的法律法规", .must⟩
theorem rule_ffc351d45fd7_8 (e : Evidence) :
    review check_ffc351d45fd7_8 e = .met ↔ complete check_ffc351d45fd7_8 e :=
  met_iff check_ffc351d45fd7_8 e
example : tests check_ffc351d45fd7_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
