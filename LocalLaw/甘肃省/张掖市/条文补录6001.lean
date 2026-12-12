import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第三十七条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织，应当开展本行业、本领域信用评价，实施信用分级分类管理。
并列行动分别核对
-/
def check_409d5a319aa2_37 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织，应当", "开展本行业、本领域信用评价", "", "实施信用分级分类管理", .must⟩
theorem rule_409d5a319aa2_37 (e : Evidence) :
    review check_409d5a319aa2_37 e = .met ↔ complete check_409d5a319aa2_37 e :=
  met_iff check_409d5a319aa2_37 e
example : tests check_409d5a319aa2_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
