import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十二条（节选）　自治州、县（市）应当与相邻地区建立平安建设协作机制，
与字限定与同案行为核对
-/
def check_f6c8d4063a37_12 : Rule :=
  ⟨"自治州、县（市）", false, .withParty, "相邻地区", "建立", "平安建设协作机制"⟩
theorem rule_f6c8d4063a37_12 (e : Evidence) :
    review check_f6c8d4063a37_12 e = .matched ↔ confirmed check_f6c8d4063a37_12 e :=
  matched_iff check_f6c8d4063a37_12 e
example : tests check_f6c8d4063a37_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十八条（节选）　县林业和草原行政主管部门、乡（镇）人民政府应当对已划定的共用牧道的使用情况进行监督管理，
对字限定与同案行为核对
-/
def check_d4116681597b_18 : Rule :=
  ⟨"县林业和草原行政主管部门、乡（镇）人民政府", false, .regarding, "已划定的共用牧道的使用情况", "进行", "监督管理"⟩
theorem rule_d4116681597b_18 (e : Evidence) :
    review check_d4116681597b_18 e = .matched ↔ confirmed check_d4116681597b_18 e :=
  matched_iff check_d4116681597b_18 e
example : tests check_d4116681597b_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
