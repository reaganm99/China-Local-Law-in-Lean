import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十二条（节选）　配套建设的社区养老服务设施应当相对集中，并配套建设无障碍设施。
同案两步履行核对
-/
def check_dfa819ccc36d_12 : Rule :=
  ⟨"配套建设的社区养老服务设施应当", "相对集中", "并", "配套建设无障碍设施", .must⟩
theorem rule_dfa819ccc36d_12 (e : Evidence) :
    review check_dfa819ccc36d_12 e = .met ↔ complete check_dfa819ccc36d_12 e :=
  met_iff check_dfa819ccc36d_12 e
example : tests check_dfa819ccc36d_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二十六条（节选）　建设单位或者个人在城乡规划确定的建设用地上进行建设活动，应当依照本条例的规定取得规划许可，并按照规划许可的内容进行建设。
同案两步履行核对
-/
def check_d85671a16a8c_26 : Rule :=
  ⟨"建设单位或者个人在城乡规划确定的建设用地上进行建设活动，应当", "依照本条例的规定取得规划许可", "并", "按照规划许可的内容进行建设", .must⟩
theorem rule_d85671a16a8c_26 (e : Evidence) :
    review check_d85671a16a8c_26 e = .met ↔ complete check_d85671a16a8c_26 e :=
  met_iff check_d85671a16a8c_26 e
example : tests check_d85671a16a8c_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第十六条（节选）　城镇道路两侧建（构）筑物的顶部、露天平台、阳台外、窗外、外走廊等应当保持整洁、美观，不得堆放、吊挂、晾晒有碍城镇容貌的物品。
同案履行及禁止核对
-/
def check_0321c164980a_16 : Rule :=
  ⟨"城镇道路两侧建（构）筑物的顶部、露天平台、阳台外、窗外、外走廊等应当", "保持整洁、美观", "不得", "堆放、吊挂、晾晒有碍城镇容貌的物品", .mustNot⟩
theorem rule_0321c164980a_16 (e : Evidence) :
    review check_0321c164980a_16 e = .met ↔ complete check_0321c164980a_16 e :=
  met_iff check_0321c164980a_16 e
example : tests check_0321c164980a_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第四十条（节选）　运输砂石、土方、渣土、混凝土、灰浆等散体、流体物质或者生活垃圾、建筑垃圾，应当对运输车辆采取覆盖、密闭措施，不得造成泄漏或者遗撒。
同案履行及禁止核对
-/
def check_0321c164980a_40 : Rule :=
  ⟨"运输砂石、土方、渣土、混凝土、灰浆等散体、流体物质或者生活垃圾、建筑垃圾，应当", "对运输车辆采取覆盖、密闭措施", "不得", "造成泄漏或者遗撒", .mustNot⟩
theorem rule_0321c164980a_40 (e : Evidence) :
    review check_0321c164980a_40 e = .met ↔ complete check_0321c164980a_40 e :=
  met_iff check_0321c164980a_40 e
example : tests check_0321c164980a_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
