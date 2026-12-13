import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第七条（节选）　起草小组应当对法规的调整范围、涉及的主要矛盾和解决措施、权利义务关系等问题进行调查研究和论证，
对字限定与同案行为核对
-/
def check_22728c35aecf_7 : Rule :=
  ⟨"起草小组", false, .regarding, "法规的调整范围、涉及的主要矛盾和解决措施、权利义务关系等问题", "进行", "调查研究和论证"⟩
theorem rule_22728c35aecf_7 (e : Evidence) :
    review check_22728c35aecf_7 e = .matched ↔ confirmed check_22728c35aecf_7 e :=
  matched_iff check_22728c35aecf_7 e
example : tests check_22728c35aecf_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第三十三条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_22728c35aecf_33 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_22728c35aecf_33 (e : Evidence) :
    review check_22728c35aecf_33 e = .matched ↔ confirmed check_22728c35aecf_33 e :=
  matched_iff check_22728c35aecf_33 e
example : tests check_22728c35aecf_33 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
