import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第十二条（节选）　县级以上人民政府应当对在本级行政区域内授徒传艺的亚鲁王非物质文化遗产代表性传承人给予必要的经费资助，
对字限定与同案行为核对
-/
def check_4ffdf117a502_12 : Rule :=
  ⟨"县级以上人民政府", false, .regarding, "在本级行政区域内授徒传艺的亚鲁王非物质文化遗产代表性传承人", "给予", "必要的经费资助"⟩
theorem rule_4ffdf117a502_12 (e : Evidence) :
    review check_4ffdf117a502_12 e = .matched ↔ confirmed check_4ffdf117a502_12 e :=
  matched_iff check_4ffdf117a502_12 e
example : tests check_4ffdf117a502_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第十条（节选）　虹山湖公园管理机构应当对虹山湖公园界址进行定桩。
对字限定与同案行为核对
-/
def check_5948e66cd92b_10 : Rule :=
  ⟨"虹山湖公园管理机构", false, .regarding, "虹山湖公园界址", "进行", "定桩"⟩
theorem rule_5948e66cd92b_10 (e : Evidence) :
    review check_5948e66cd92b_10 e = .matched ↔ confirmed check_5948e66cd92b_10 e :=
  matched_iff check_5948e66cd92b_10 e
example : tests check_5948e66cd92b_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
