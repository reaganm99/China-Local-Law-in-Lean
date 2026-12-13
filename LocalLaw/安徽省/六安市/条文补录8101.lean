import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第三十条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_db41dffc243e_30 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_db41dffc243e_30 (e : Evidence) :
    review check_db41dffc243e_30 e = .matched ↔ confirmed check_db41dffc243e_30 e :=
  matched_iff check_db41dffc243e_30 e
example : tests check_db41dffc243e_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第二十八条（节选）　物业服务企业应当在物业管理区域内显著位置设置公示栏，
在字限定与同案行为核对
-/
def check_f884e4c798b8_28 : Rule :=
  ⟨"物业服务企业", false, .setting, "物业管理区域内显著位置", "设置", "公示栏"⟩
theorem rule_f884e4c798b8_28 (e : Evidence) :
    review check_f884e4c798b8_28 e = .matched ↔ confirmed check_f884e4c798b8_28 e :=
  matched_iff check_f884e4c798b8_28 e
example : tests check_f884e4c798b8_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
