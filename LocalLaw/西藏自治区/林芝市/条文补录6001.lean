import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十四条（节选）　提名人、推荐人应当向会议介绍候选人的基本情况和提名、推荐理由，并对代表提出的问题作必要的说明。
同案两步履行核对
-/
def check_bbf407120c28_44 : Rule :=
  ⟨"提名人、推荐人应当", "向会议介绍候选人的基本情况和提名、推荐理由", "并", "对代表提出的问题作必要的说明", .must⟩
theorem rule_bbf407120c28_44 (e : Evidence) :
    review check_bbf407120c28_44 e = .met ↔ complete check_bbf407120c28_44 e :=
  met_iff check_bbf407120c28_44 e
example : tests check_bbf407120c28_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第二十条（节选）　可移动红色文化资源，应当登记建档，并在符合保护要求的专门场所或者设施妥善保管。
同案两步履行核对
-/
def check_baf2b0814e43_20 : Rule :=
  ⟨"可移动红色文化资源，应当", "登记建档", "并", "在符合保护要求的专门场所或者设施妥善保管", .must⟩
theorem rule_baf2b0814e43_20 (e : Evidence) :
    review check_baf2b0814e43_20 e = .met ↔ complete check_baf2b0814e43_20 e :=
  met_iff check_baf2b0814e43_20 e
example : tests check_baf2b0814e43_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
