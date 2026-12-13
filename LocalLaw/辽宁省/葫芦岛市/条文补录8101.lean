import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二十三条（节选）　委托方应当对起草工作予以支持和指导，
对字限定与同案行为核对
-/
def check_5d22049e413e_23 : Rule :=
  ⟨"委托方", false, .regarding, "起草工作", "予以", "支持和指导"⟩
theorem rule_5d22049e413e_23 (e : Evidence) :
    review check_5d22049e413e_23 e = .matched ↔ confirmed check_5d22049e413e_23 e :=
  matched_iff check_5d22049e413e_23 e
example : tests check_5d22049e413e_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
