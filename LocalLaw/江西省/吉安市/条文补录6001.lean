import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第二十六条（节选）　新区开发、旧城改建、住宅小区建设、道路改扩以及建设其他大型公用建筑等项目，应当按照设置规划和设置标准配套建设垃圾转运站等环境卫生设施，并与其主体工程同时设计、同时施工、同时验收、同时投入使用。
同案两步履行核对
-/
def check_8c7b31f3f7b5_26 : Rule :=
  ⟨"新区开发、旧城改建、住宅小区建设、道路改扩以及建设其他大型公用建筑等项目，应当", "按照设置规划和设置标准配套建设垃圾转运站等环境卫生设施", "并", "与其主体工程同时设计、同时施工、同时验收、同时投入使用", .must⟩
theorem rule_8c7b31f3f7b5_26 (e : Evidence) :
    review check_8c7b31f3f7b5_26 e = .met ↔ complete check_8c7b31f3f7b5_26 e :=
  met_iff check_8c7b31f3f7b5_26 e
example : tests check_8c7b31f3f7b5_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
