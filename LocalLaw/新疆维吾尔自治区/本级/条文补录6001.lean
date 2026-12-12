import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十三条（节选）　新建、扩建民用建筑，建设单位应当将建筑物内的通信管线和配线设施以及建设项目用地范围内的通信管道纳入建设项目的设计文件，并随主体工程同步施工和验收。
同案两步履行核对
-/
def check_3afcb192b6e7_13 : Rule :=
  ⟨"新建、扩建民用建筑，建设单位应当", "将建筑物内的通信管线和配线设施以及建设项目用地范围内的通信管道纳入建设项目的设计文件", "并", "随主体工程同步施工和验收", .must⟩
theorem rule_3afcb192b6e7_13 (e : Evidence) :
    review check_3afcb192b6e7_13 e = .met ↔ complete check_3afcb192b6e7_13 e :=
  met_iff check_3afcb192b6e7_13 e
example : tests check_3afcb192b6e7_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
