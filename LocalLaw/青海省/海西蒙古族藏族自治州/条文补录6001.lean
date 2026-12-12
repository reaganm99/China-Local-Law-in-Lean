import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十六条（节选）　州、县（市）人民政府、大柴旦行委应当制定与国际、国家、省、州相关标准相衔接的生态旅游地方标准，推动生态旅游规范化发展。
并列行动分别核对
-/
def check_4c63a627c2ee_16 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委应当", "制定与国际、国家、省、州相关标准相衔接的生态旅游地方标准", "", "推动生态旅游规范化发展", .must⟩
theorem rule_4c63a627c2ee_16 (e : Evidence) :
    review check_4c63a627c2ee_16 e = .met ↔ complete check_4c63a627c2ee_16 e :=
  met_iff check_4c63a627c2ee_16 e
example : tests check_4c63a627c2ee_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
