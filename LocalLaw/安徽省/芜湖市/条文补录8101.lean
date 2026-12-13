import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第三十一条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_abaac634bcf3_31 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_abaac634bcf3_31 (e : Evidence) :
    review check_abaac634bcf3_31 e = .matched ↔ confirmed check_abaac634bcf3_31 e :=
  matched_iff check_abaac634bcf3_31 e
example : tests check_abaac634bcf3_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第三十二条（节选）　市、县（市）区人民政府应当与同级人民检察院建立健全联动机制，
与字限定与同案行为核对
-/
def check_8ab36ce845a7_32 : Rule :=
  ⟨"市、县（市）区人民政府", false, .withParty, "同级人民检察院", "建立", "健全联动机制"⟩
theorem rule_8ab36ce845a7_32 (e : Evidence) :
    review check_8ab36ce845a7_32 e = .matched ↔ confirmed check_8ab36ce845a7_32 e :=
  matched_iff check_8ab36ce845a7_32 e
example : tests check_8ab36ce845a7_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
