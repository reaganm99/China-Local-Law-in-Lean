import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第三十四条（节选）　犬只收容留检场所应当对走失、无主、养犬人送交、依法没收、未年审、注销养犬登记证的犬只等进行收容。
对字限定与同案行为核对
-/
def check_e400bf82e349_34 : Rule :=
  ⟨"犬只收容留检场所", false, .regarding, "走失、无主、养犬人送交、依法没收、未年审、注销养犬登记证的犬只等", "进行", "收容"⟩
theorem rule_e400bf82e349_34 (e : Evidence) :
    review check_e400bf82e349_34 e = .matched ↔ confirmed check_e400bf82e349_34 e :=
  matched_iff check_e400bf82e349_34 e
example : tests check_e400bf82e349_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
