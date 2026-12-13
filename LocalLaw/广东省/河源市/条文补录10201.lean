import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第三十一条（节选）　违反本条例第二十六条第三款规定，建设单位、物业服务人、产权人等既有用户提高电价标准或者在电费中加收物业公共部位、共用设施和配套设施的运行维护等费用的，由市场监督管理主管部门依照《中华人民共和国电力法》、《中华人民共和国价格法》有关规定处理。
同版引款前件
-/
def check_b7c49c099cb0_31 : Rule :=
  ⟨⟨"b7c49c099cb0", 26, 3, 0⟩, "建设单位、物业服务人、产权人等既有用户提高电价标准或者在电费中加收物业公共部位、共用设施和配套设施的运行维护等费用的，由市场监督管理主管部门依照《中华人民共和国电力法》、《中华人民共和国价格法》有关规定处理"⟩
theorem rule_b7c49c099cb0_31 (e : Evidence) :
    review check_b7c49c099cb0_31 e = .triggerMatched ↔
      e.basis = check_b7c49c099cb0_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b7c49c099cb0_31.remainder = .yes :=
  trigger_iff check_b7c49c099cb0_31 e
example : tests check_b7c49c099cb0_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
