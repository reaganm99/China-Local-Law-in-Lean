import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第三十六条（节选）　经营快递业务的企业应当对从业人员在法律法规、职业道德、服务规范、业务技能、安全生产、信息安全、安全驾驶等方面加强教育和培训，
对字限定与同案行为核对
-/
def check_f974640b952f_36 : Rule :=
  ⟨"经营快递业务的企业", false, .regarding, "从业人员在法律法规、职业道德、服务规范、业务技能、安全生产、信息安全、安全驾驶等方面", "加强", "教育和培训"⟩
theorem rule_f974640b952f_36 (e : Evidence) :
    review check_f974640b952f_36 e = .matched ↔ confirmed check_f974640b952f_36 e :=
  matched_iff check_f974640b952f_36 e
example : tests check_f974640b952f_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
