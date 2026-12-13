import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第五十条（节选）　市人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_97552dd6ac9a_50 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_97552dd6ac9a_50 (e : Evidence) :
    review check_97552dd6ac9a_50 e = .matched ↔ confirmed check_97552dd6ac9a_50 e :=
  matched_iff check_97552dd6ac9a_50 e
example : tests check_97552dd6ac9a_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十条（节选）　机关、企事业单位应当对其用地范围内的公共活动区域采取绿化、道路硬化等措施防治扬尘污染。
对字限定与同案行为核对
-/
def check_9cc4ad6b4b80_10 : Rule :=
  ⟨"机关、企事业单位", false, .regarding, "其用地范围内的公共活动区域", "采取", "绿化、道路硬化等措施防治扬尘污染"⟩
theorem rule_9cc4ad6b4b80_10 (e : Evidence) :
    review check_9cc4ad6b4b80_10 e = .matched ↔ confirmed check_9cc4ad6b4b80_10 e :=
  matched_iff check_9cc4ad6b4b80_10 e
example : tests check_9cc4ad6b4b80_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
