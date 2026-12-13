import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第七十二条（节选）　常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_d7aad9c26b2b_72 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究"⟩
theorem rule_d7aad9c26b2b_72 (e : Evidence) :
    review check_d7aad9c26b2b_72 e = .matched ↔ confirmed check_d7aad9c26b2b_72 e :=
  matched_iff check_d7aad9c26b2b_72 e
example : tests check_d7aad9c26b2b_72 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第二十四条（节选）　行政机关、司法机关应当为市场主体化解纠纷提供多元解决方式，
为字限定与同案行为核对
-/
def check_be9b4bb2d1ff_24 : Rule :=
  ⟨"行政机关、司法机关", false, .forParty, "市场主体化解纠纷", "提供", "多元解决方式"⟩
theorem rule_be9b4bb2d1ff_24 (e : Evidence) :
    review check_be9b4bb2d1ff_24 e = .matched ↔ confirmed check_be9b4bb2d1ff_24 e :=
  matched_iff check_be9b4bb2d1ff_24 e
example : tests check_be9b4bb2d1ff_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
