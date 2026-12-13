import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十九条（节选）　未成年学生有殴打、辱骂、恐吓、强行索要财物等学生欺凌行为，学校应当对实施或者参与欺凌行为的学生作出教育惩戒或者纪律处分，并对其父母或者其他监护人提出加强管教的要求。
同案两步履行核对
-/
def check_ad2cf94bfbcd_29 : Rule :=
  ⟨"未成年学生有殴打、辱骂、恐吓、强行索要财物等学生欺凌行为，学校应当", "对实施或者参与欺凌行为的学生作出教育惩戒或者纪律处分", "并", "对其父母或者其他监护人提出加强管教的要求", .must⟩
theorem rule_ad2cf94bfbcd_29 (e : Evidence) :
    review check_ad2cf94bfbcd_29 e = .met ↔ complete check_ad2cf94bfbcd_29 e :=
  met_iff check_ad2cf94bfbcd_29 e
example : tests check_ad2cf94bfbcd_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
