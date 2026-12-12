import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二十九条（节选）　城市新区开发、旧城区改造，新建工业区、集贸市场等大型公共建筑，应当按照规定和标准配套建设各类环境卫生设施，并与主体工程同步设计、同步施工、同步验收、同步交付使用。
同案两步履行核对
-/
def check_9c84fe52b9f0_29 : Rule :=
  ⟨"城市新区开发、旧城区改造，新建工业区、集贸市场等大型公共建筑，应当", "按照规定和标准配套建设各类环境卫生设施", "并", "与主体工程同步设计、同步施工、同步验收、同步交付使用", .must⟩
theorem rule_9c84fe52b9f0_29 (e : Evidence) :
    review check_9c84fe52b9f0_29 e = .met ↔ complete check_9c84fe52b9f0_29 e :=
  met_iff check_9c84fe52b9f0_29 e
example : tests check_9c84fe52b9f0_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第十七条（节选）　红旗渠保护工程施工应当按照文物行政部门批准的保护方案进行，不得擅自变更。
同案履行及禁止核对
-/
def check_b7491f1d1ecf_17 : Rule :=
  ⟨"红旗渠保护工程施工应当", "按照文物行政部门批准的保护方案进行", "不得", "擅自变更", .mustNot⟩
theorem rule_b7491f1d1ecf_17 (e : Evidence) :
    review check_b7491f1d1ecf_17 e = .met ↔ complete check_b7491f1d1ecf_17 e :=
  met_iff check_b7491f1d1ecf_17 e
example : tests check_b7491f1d1ecf_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
