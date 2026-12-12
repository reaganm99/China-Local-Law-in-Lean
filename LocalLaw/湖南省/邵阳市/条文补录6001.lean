import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十六条（节选）　在资江流域从事水产养殖的单位和个人应当保护水域生态环境，不得在资江干流及其支流天然水域进行围栏围网（含网箱）养殖和投肥投饵养殖活动。
同案履行及禁止核对
-/
def check_35b2af2797c6_16 : Rule :=
  ⟨"在资江流域从事水产养殖的单位和个人应当", "保护水域生态环境", "不得", "在资江干流及其支流天然水域进行围栏围网（含网箱）养殖和投肥投饵养殖活动", .mustNot⟩
theorem rule_35b2af2797c6_16 (e : Evidence) :
    review check_35b2af2797c6_16 e = .met ↔ complete check_35b2af2797c6_16 e :=
  met_iff check_35b2af2797c6_16 e
example : tests check_35b2af2797c6_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
