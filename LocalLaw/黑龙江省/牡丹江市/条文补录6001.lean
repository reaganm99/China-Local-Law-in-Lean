import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第六十一条（节选）　起草地方性法规草案，拟设定行政许可、行政强制或者拟对法律、行政法规规定的违法行为补充设定行政处罚的，起草单位应当采取听证会、论证会等形式广泛听取意见，并向制定机关说明设定的必要性、可能产生的影响以及听取和采纳意见的情况。
同案两步履行核对
-/
def check_6a4070e826e5_61 : Rule :=
  ⟨"起草地方性法规草案，拟设定行政许可、行政强制或者拟对法律、行政法规规定的违法行为补充设定行政处罚的，起草单位应当", "采取听证会、论证会等形式广泛听取意见", "并", "向制定机关说明设定的必要性、可能产生的影响以及听取和采纳意见的情况", .must⟩
theorem rule_6a4070e826e5_61 (e : Evidence) :
    review check_6a4070e826e5_61 e = .met ↔ complete check_6a4070e826e5_61 e :=
  met_iff check_6a4070e826e5_61 e
example : tests check_6a4070e826e5_61 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第十条（节选）　筹备组成员应当妥善保管和使用有关资料，不得泄露业主信息或者将业主信息用于与筹备首次业主大会会议无关的活动。
同案履行及禁止核对
-/
def check_e0f78c6b535f_10 : Rule :=
  ⟨"筹备组成员应当", "妥善保管和使用有关资料", "不得", "泄露业主信息或者将业主信息用于与筹备首次业主大会会议无关的活动", .mustNot⟩
theorem rule_e0f78c6b535f_10 (e : Evidence) :
    review check_e0f78c6b535f_10 e = .met ↔ complete check_e0f78c6b535f_10 e :=
  met_iff check_e0f78c6b535f_10 e
example : tests check_e0f78c6b535f_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
