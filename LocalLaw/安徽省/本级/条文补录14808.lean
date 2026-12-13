import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三十九条（节选）　县级以上人民政府水行政主管部门应当对用水单位取水工程建设、取排水情况、地下水取水工程施工进行现场巡查和监督，
对字限定与同案行为核对
-/
def check_d947b7882b46_39 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", false, .regarding, "用水单位取水工程建设、取排水情况、地下水取水工程施工", "进行", "现场巡查和监督"⟩
theorem rule_d947b7882b46_39 (e : Evidence) :
    review check_d947b7882b46_39 e = .matched ↔ confirmed check_d947b7882b46_39 e :=
  matched_iff check_d947b7882b46_39 e
example : tests check_d947b7882b46_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
