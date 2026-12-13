import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第五十六条（节选）　物业服务企业、业主委员会应当对施工情况进行监督。
对字限定与同案行为核对
-/
def check_a557d4ea7abe_56 : Rule :=
  ⟨"物业服务企业、业主委员会", false, .regarding, "施工情况", "进行", "监督"⟩
theorem rule_a557d4ea7abe_56 (e : Evidence) :
    review check_a557d4ea7abe_56 e = .matched ↔ confirmed check_a557d4ea7abe_56 e :=
  matched_iff check_a557d4ea7abe_56 e
example : tests check_a557d4ea7abe_56 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十三条（节选）　安福武功山管委会应当在吉安武功山景区内设置界碑、界桩、路标、导览图、安全警示、文明旅游等标志，
在字限定与同案行为核对
-/
def check_1c5f80e3536d_13 : Rule :=
  ⟨"安福武功山管委会", false, .setting, "吉安武功山景区内", "设置", "界碑、界桩、路标、导览图、安全警示、文明旅游等标志"⟩
theorem rule_1c5f80e3536d_13 (e : Evidence) :
    review check_1c5f80e3536d_13 e = .matched ↔ confirmed check_1c5f80e3536d_13 e :=
  matched_iff check_1c5f80e3536d_13 e
example : tests check_1c5f80e3536d_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三十五条（节选）　安福武功山管委会应当与萍乡武功山管委会、宜春明月山管委会通过协调机制，
与字限定与同案行为核对
-/
def check_1c5f80e3536d_35 : Rule :=
  ⟨"安福武功山管委会", false, .withParty, "萍乡武功山管委会、宜春明月山管委会通过", "协调", "机制"⟩
theorem rule_1c5f80e3536d_35 (e : Evidence) :
    review check_1c5f80e3536d_35 e = .matched ↔ confirmed check_1c5f80e3536d_35 e :=
  matched_iff check_1c5f80e3536d_35 e
example : tests check_1c5f80e3536d_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
