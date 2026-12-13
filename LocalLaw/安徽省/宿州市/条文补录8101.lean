import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第三十一条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_a743fc9b5b9e_31 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_a743fc9b5b9e_31 (e : Evidence) :
    review check_a743fc9b5b9e_31 e = .matched ↔ confirmed check_a743fc9b5b9e_31 e :=
  matched_iff check_a743fc9b5b9e_31 e
example : tests check_a743fc9b5b9e_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十二条（节选）　市、县（区）应当将宣传和弘扬淮海战役精神作为社会主义精神文明建设的重要内容，
将字限定与同案行为核对
-/
def check_194f2de6a466_22 : Rule :=
  ⟨"市、县（区）", false, .object, "宣传和弘扬淮海战役精神", "作为", "社会主义精神文明建设的重要内容"⟩
theorem rule_194f2de6a466_22 (e : Evidence) :
    review check_194f2de6a466_22 e = .matched ↔ confirmed check_194f2de6a466_22 e :=
  matched_iff check_194f2de6a466_22 e
example : tests check_194f2de6a466_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第三十一条（节选）　市、县（区）党校（行政学院）等干部教育培训机构应当将淮海战役红色主题教育纳入教育课程，
将字限定与同案行为核对
-/
def check_194f2de6a466_31 : Rule :=
  ⟨"市、县（区）党校（行政学院）等干部教育培训机构", false, .object, "淮海战役红色主题教育", "纳入", "教育课程"⟩
theorem rule_194f2de6a466_31 (e : Evidence) :
    review check_194f2de6a466_31 e = .matched ↔ confirmed check_194f2de6a466_31 e :=
  matched_iff check_194f2de6a466_31 e
example : tests check_194f2de6a466_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
