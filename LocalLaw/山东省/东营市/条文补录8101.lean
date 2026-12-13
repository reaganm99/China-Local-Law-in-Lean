import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第七十条（节选）　市人民代表大会常务委员会工作机构可以对地方性法规的有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_797c8ad1598d_70 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", true, .regarding, "地方性法规的有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_797c8ad1598d_70 (e : Evidence) :
    review check_797c8ad1598d_70 e = .matched ↔ confirmed check_797c8ad1598d_70 e :=
  matched_iff check_797c8ad1598d_70 e
example : tests check_797c8ad1598d_70 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十五条（节选）　市、县（区）精神文明建设工作机构应当将文明行为促进工作纳入文明城市创建工作总体布局。
将字限定与同案行为核对
-/
def check_e77ecc27275b_25 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构", false, .object, "文明行为促进工作", "纳入", "文明城市创建工作总体布局"⟩
theorem rule_e77ecc27275b_25 (e : Evidence) :
    review check_e77ecc27275b_25 e = .matched ↔ confirmed check_e77ecc27275b_25 e :=
  matched_iff check_e77ecc27275b_25 e
example : tests check_e77ecc27275b_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十九条（节选）　住房城建管理、生态环境、自然资源和规划等主管部门应当将文明行为促进工作纳入各自管理职责，
将字限定与同案行为核对
-/
def check_e77ecc27275b_29 : Rule :=
  ⟨"住房城建管理、生态环境、自然资源和规划等主管部门", false, .object, "文明行为促进工作", "纳入", "各自管理职责"⟩
theorem rule_e77ecc27275b_29 (e : Evidence) :
    review check_e77ecc27275b_29 e = .matched ↔ confirmed check_e77ecc27275b_29 e :=
  matched_iff check_e77ecc27275b_29 e
example : tests check_e77ecc27275b_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
