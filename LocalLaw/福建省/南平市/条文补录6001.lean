import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第三十五条（节选）　常务委员会审议法规案，应当通过多种形式征求有关的各级人民代表大会代表、县（市、区）人民代表大会常务委员会以及基层立法联系点的意见，并反馈有关情况。
同案两步履行核对
-/
def check_650a97aa7304_35 : Rule :=
  ⟨"常务委员会审议法规案，应当", "通过多种形式征求有关的各级人民代表大会代表、县（市、区）人民代表大会常务委员会以及基层立法联系点的意见", "并", "反馈有关情况", .must⟩
theorem rule_650a97aa7304_35 (e : Evidence) :
    review check_650a97aa7304_35 e = .met ↔ complete check_650a97aa7304_35 e :=
  met_iff check_650a97aa7304_35 e
example : tests check_650a97aa7304_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第三十条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理，不得直接排入公共水域、厕所、市政管道或者混入其他类型生活垃圾。
同案履行及禁止核对
-/
def check_0d5594b6f57e_30 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，应当", "将厨余垃圾交由具备相应资质条件的单位进行无害化处理", "不得", "直接排入公共水域、厕所、市政管道或者混入其他类型生活垃圾", .mustNot⟩
theorem rule_0d5594b6f57e_30 (e : Evidence) :
    review check_0d5594b6f57e_30 e = .met ↔ complete check_0d5594b6f57e_30 e :=
  met_iff check_0d5594b6f57e_30 e
example : tests check_0d5594b6f57e_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第三十三条（节选）　公众应当爱护和正确使用环境卫生设施，维护环境卫生设施整洁、卫生。
并列行动分别核对
-/
def check_0d5594b6f57e_33 : Rule :=
  ⟨"公众应当", "爱护和正确使用环境卫生设施", "", "维护环境卫生设施整洁、卫生", .must⟩
theorem rule_0d5594b6f57e_33 (e : Evidence) :
    review check_0d5594b6f57e_33 e = .met ↔ complete check_0d5594b6f57e_33 e :=
  met_iff check_0d5594b6f57e_33 e
example : tests check_0d5594b6f57e_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
