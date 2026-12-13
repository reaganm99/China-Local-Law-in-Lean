import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第三十三条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_e41234da860d_33 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_e41234da860d_33 (e : Evidence) :
    review check_e41234da860d_33 e = .matched ↔ confirmed check_e41234da860d_33 e :=
  matched_iff check_e41234da860d_33 e
example : tests check_e41234da860d_33 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当与人民法院建立企业破产处置联动机制，
与字限定与同案行为核对
-/
def check_3c6a2eefc720_44 : Rule :=
  ⟨"市、县（市、区）人民政府", false, .withParty, "人民法院", "建立", "企业破产处置联动机制"⟩
theorem rule_3c6a2eefc720_44 (e : Evidence) :
    review check_3c6a2eefc720_44 e = .matched ↔ confirmed check_3c6a2eefc720_44 e :=
  matched_iff check_3c6a2eefc720_44 e
example : tests check_3c6a2eefc720_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
