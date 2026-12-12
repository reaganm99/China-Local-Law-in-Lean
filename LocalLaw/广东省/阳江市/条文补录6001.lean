import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第十二条（节选）　阳春市人民政府文物主管部门应当利用展示场所开展宣传推广、教育教学、社会实践活动，运用新技术、新材料、新方法提升遗址展示水平。
并列行动分别核对
-/
def check_e518e128b07e_12 : Rule :=
  ⟨"阳春市人民政府文物主管部门应当", "利用展示场所开展宣传推广、教育教学、社会实践活动", "", "运用新技术、新材料、新方法提升遗址展示水平", .must⟩
theorem rule_e518e128b07e_12 (e : Evidence) :
    review check_e518e128b07e_12 e = .met ↔ complete check_e518e128b07e_12 e :=
  met_iff check_e518e128b07e_12 e
example : tests check_e518e128b07e_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
