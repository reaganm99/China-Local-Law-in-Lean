import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第二十二条（节选）　业主大会筹备组应当审查候选人资格，提出候选人名单。
并列行动分别核对
-/
def check_a0526a89e243_22 : Rule :=
  ⟨"业主大会筹备组应当", "审查候选人资格", "", "提出候选人名单", .must⟩
theorem rule_a0526a89e243_22 (e : Evidence) :
    review check_a0526a89e243_22 e = .met ↔ complete check_a0526a89e243_22 e :=
  met_iff check_a0526a89e243_22 e
example : tests check_a0526a89e243_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第二十四条（节选）　车辆运输的液体、散装物品，应当实行密封、包扎、覆盖，不得泄漏、遗撒。
同案履行及禁止核对
-/
def check_08d869833df1_24 : Rule :=
  ⟨"车辆运输的液体、散装物品，应当", "实行密封、包扎、覆盖", "不得", "泄漏、遗撒", .mustNot⟩
theorem rule_08d869833df1_24 (e : Evidence) :
    review check_08d869833df1_24 e = .met ↔ complete check_08d869833df1_24 e :=
  met_iff check_08d869833df1_24 e
example : tests check_08d869833df1_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第二十八条（节选）　临街建（构）筑物和广场周边的商场、商店、餐馆等的门面应当保持美观规范，不得擅自超出门窗或者墙体外立面进行店外生产、作业、摆卖、摆放、展示、促销、宣传等活动。
同案履行及禁止核对
-/
def check_08d869833df1_28 : Rule :=
  ⟨"临街建（构）筑物和广场周边的商场、商店、餐馆等的门面应当", "保持美观规范", "不得", "擅自超出门窗或者墙体外立面进行店外生产、作业、摆卖、摆放、展示、促销、宣传等活动", .mustNot⟩
theorem rule_08d869833df1_28 (e : Evidence) :
    review check_08d869833df1_28 e = .met ↔ complete check_08d869833df1_28 e :=
  met_iff check_08d869833df1_28 e
example : tests check_08d869833df1_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
