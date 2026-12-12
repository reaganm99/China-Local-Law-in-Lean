import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第六条（节选）　城市山体权属单位、管理单位、承包人和使用人等城市山体权利主体应当履行保护城市山体的义务，接受所在地人民政府以及有关部门的监督管理。
并列行动分别核对
-/
def check_01a0ac92ed24_6 : Rule :=
  ⟨"城市山体权属单位、管理单位、承包人和使用人等城市山体权利主体应当", "履行保护城市山体的义务", "", "接受所在地人民政府以及有关部门的监督管理", .must⟩
theorem rule_01a0ac92ed24_6 (e : Evidence) :
    review check_01a0ac92ed24_6 e = .met ↔ complete check_01a0ac92ed24_6 e :=
  met_iff check_01a0ac92ed24_6 e
example : tests check_01a0ac92ed24_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第十五条（节选）　非机动车应当按照规定有序停放，不得影响城市容貌。
同案履行及禁止核对
-/
def check_b059d200837b_15 : Rule :=
  ⟨"非机动车应当", "按照规定有序停放", "不得", "影响城市容貌", .mustNot⟩
theorem rule_b059d200837b_15 (e : Evidence) :
    review check_b059d200837b_15 e = .met ↔ complete check_b059d200837b_15 e :=
  met_iff check_b059d200837b_15 e
example : tests check_b059d200837b_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
