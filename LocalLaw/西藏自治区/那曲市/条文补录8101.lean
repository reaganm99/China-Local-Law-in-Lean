import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第六十六条（节选）　市人民代表大会常务委员会法制工作委员会可以对有关地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_ad4a4313dbf9_66 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_ad4a4313dbf9_66 (e : Evidence) :
    review check_ad4a4313dbf9_66 e = .matched ↔ confirmed check_ad4a4313dbf9_66 e :=
  matched_iff check_ad4a4313dbf9_66 e
example : tests check_ad4a4313dbf9_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第十九条（节选）　市、县（区）精神文明建设工作机构开展群众性精神文明创建活动、先进典型评选表彰，应当将文明行为促进工作和文明行为表现情况纳入推选条件、评选标准。
将字限定与同案行为核对
-/
def check_ab5c970de08e_19 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构开展群众性精神文明创建活动、先进典型评选表彰，", false, .object, "文明行为促进工作和文明行为表现情况", "纳入", "推选条件、评选标准"⟩
theorem rule_ab5c970de08e_19 (e : Evidence) :
    review check_ab5c970de08e_19 e = .matched ↔ confirmed check_ab5c970de08e_19 e :=
  matched_iff check_ab5c970de08e_19 e
example : tests check_ab5c970de08e_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
