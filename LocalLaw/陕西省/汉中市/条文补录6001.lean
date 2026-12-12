import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第八条（节选）　青木川名镇应当整体保护，不得改变与其相互依存的自然景观和人文环境。
同案履行及禁止核对
-/
def check_eba5f5834ae0_8 : Rule :=
  ⟨"青木川名镇应当", "整体保护", "不得", "改变与其相互依存的自然景观和人文环境", .mustNot⟩
theorem rule_eba5f5834ae0_8 (e : Evidence) :
    review check_eba5f5834ae0_8 e = .met ↔ complete check_eba5f5834ae0_8 e :=
  met_iff check_eba5f5834ae0_8 e
example : tests check_eba5f5834ae0_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
