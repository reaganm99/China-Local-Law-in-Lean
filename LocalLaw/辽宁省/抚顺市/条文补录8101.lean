import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第三条（节选）　市、县（区）人民政府、社会、学校和家庭应当对未成年人进行理想教育、道德教育、文化教育、纪律和法制教育，
对字限定与同案行为核对
-/
def check_010531181eae_3 : Rule :=
  ⟨"市、县（区）人民政府、社会、学校和家庭", false, .regarding, "未成年人", "进行", "理想教育、道德教育、文化教育、纪律和法制教育"⟩
theorem rule_010531181eae_3 (e : Evidence) :
    review check_010531181eae_3 e = .matched ↔ confirmed check_010531181eae_3 e :=
  matched_iff check_010531181eae_3 e
example : tests check_010531181eae_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十三条（节选）　供水、电、燃料、暖气等单位，应当为特殊困难老年人提供预约上门服务。
为字限定与同案行为核对
-/
def check_1d737ae02982_23 : Rule :=
  ⟨"供水、电、燃料、暖气等单位，", false, .forParty, "特殊困难老年人", "提供", "预约上门服务"⟩
theorem rule_1d737ae02982_23 (e : Evidence) :
    review check_1d737ae02982_23 e = .matched ↔ confirmed check_1d737ae02982_23 e :=
  matched_iff check_1d737ae02982_23 e
example : tests check_1d737ae02982_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
