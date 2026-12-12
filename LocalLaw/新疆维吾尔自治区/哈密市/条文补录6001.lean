import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第十一条（节选）　在湿地公园内从事经营项目、旅游服务等活动应当与湿地公园总体规划一致，不得破坏生态环境。
同案履行及禁止核对
-/
def check_593cb5228a2f_11 : Rule :=
  ⟨"在湿地公园内从事经营项目、旅游服务等活动应当", "与湿地公园总体规划一致", "不得", "破坏生态环境", .mustNot⟩
theorem rule_593cb5228a2f_11 (e : Evidence) :
    review check_593cb5228a2f_11 e = .met ↔ complete check_593cb5228a2f_11 e :=
  met_iff check_593cb5228a2f_11 e
example : tests check_593cb5228a2f_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
