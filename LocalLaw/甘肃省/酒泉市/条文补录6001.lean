import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第二十二条（节选）　涉农项目规划建设时应当对现存的农田防护林进行最大限度的保护利用，不得随意采伐、损毁农田防护林；
同案履行及禁止核对
-/
def check_e13c6e9a5fe4_22 : Rule :=
  ⟨"涉农项目规划建设时应当", "对现存的农田防护林进行最大限度的保护利用", "不得", "随意采伐、损毁农田防护林", .mustNot⟩
theorem rule_e13c6e9a5fe4_22 (e : Evidence) :
    review check_e13c6e9a5fe4_22 e = .met ↔ complete check_e13c6e9a5fe4_22 e :=
  met_iff check_e13c6e9a5fe4_22 e
example : tests check_e13c6e9a5fe4_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第二十二条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭或者其他措施防止物料遗撒、泄漏、飞扬，并按照规定的路线行驶。
同案两步履行核对
-/
def check_7b82deb6ddfb_22 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当", "采取密闭或者其他措施防止物料遗撒、泄漏、飞扬", "并", "按照规定的路线行驶", .must⟩
theorem rule_7b82deb6ddfb_22 (e : Evidence) :
    review check_7b82deb6ddfb_22 e = .met ↔ complete check_7b82deb6ddfb_22 e :=
  met_iff check_7b82deb6ddfb_22 e
example : tests check_7b82deb6ddfb_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第三十三条（节选）　没有施划停车区域的，电动车停放应当整齐、有序，不得妨碍交通。
同案履行及禁止核对
-/
def check_dd769864939c_33 : Rule :=
  ⟨"没有施划停车区域的，电动车停放应当", "整齐、有序", "不得", "妨碍交通", .mustNot⟩
theorem rule_dd769864939c_33 (e : Evidence) :
    review check_dd769864939c_33 e = .met ↔ complete check_dd769864939c_33 e :=
  met_iff check_dd769864939c_33 e
example : tests check_dd769864939c_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
