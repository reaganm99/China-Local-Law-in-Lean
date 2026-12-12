import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第十条（节选）　传统村落所在地乡（镇）人民政府、街道办事处应当在传统村落名录公布后一年内组织编制完成传统村落保护发展规划，并与国土空间规划和村庄规划相衔接。
同案两步履行核对
-/
def check_eb7ff3bd2059_10 : Rule :=
  ⟨"传统村落所在地乡（镇）人民政府、街道办事处应当", "在传统村落名录公布后一年内组织编制完成传统村落保护发展规划", "并", "与国土空间规划和村庄规划相衔接", .must⟩
theorem rule_eb7ff3bd2059_10 (e : Evidence) :
    review check_eb7ff3bd2059_10 e = .met ↔ complete check_eb7ff3bd2059_10 e :=
  met_iff check_eb7ff3bd2059_10 e
example : tests check_eb7ff3bd2059_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第四十二条（节选）　利用业主共有部分产生的收益归全体业主所有，应当建立专门账户管理，不得擅自挪用。
同案履行及禁止核对
-/
def check_2a6797460486_42 : Rule :=
  ⟨"利用业主共有部分产生的收益归全体业主所有，应当", "建立专门账户管理", "不得", "擅自挪用", .mustNot⟩
theorem rule_2a6797460486_42 (e : Evidence) :
    review check_2a6797460486_42 e = .met ↔ complete check_2a6797460486_42 e :=
  met_iff check_2a6797460486_42 e
example : tests check_2a6797460486_42 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
