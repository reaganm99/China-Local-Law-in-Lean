import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第十八条（节选）　按照规划确定的商丘古城建设控制地带，坚持渐进式更新模式，新建、改建和扩建建筑物、构筑物，其布局、高度、体量、造型、色彩和建筑密度等，应当与归德府古城景观、风貌协调一致。
与字限定与同案行为核对
-/
def check_a385226236e7_18 : Rule :=
  ⟨"按照规划确定的商丘古城建设控制地带，坚持渐进式更新模式，新建、改建和扩建建筑物、构筑物，其布局、高度、体量、造型、色彩和建筑密度等，", false, .withParty, "归德府古城景观、风貌", "协调", "一致"⟩
theorem rule_a385226236e7_18 (e : Evidence) :
    review check_a385226236e7_18 e = .matched ↔ confirmed check_a385226236e7_18 e :=
  matched_iff check_a385226236e7_18 e
example : tests check_a385226236e7_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第二十八条（节选）　市、县（市）、区人民政府应当对中小学校、幼儿园建设资金进行严格监管，
对字限定与同案行为核对
-/
def check_66a9bb86ca12_28 : Rule :=
  ⟨"市、县（市）、区人民政府", false, .regarding, "中小学校、幼儿园建设资金", "进行", "严格监管"⟩
theorem rule_66a9bb86ca12_28 (e : Evidence) :
    review check_66a9bb86ca12_28 e = .matched ↔ confirmed check_66a9bb86ca12_28 e :=
  matched_iff check_66a9bb86ca12_28 e
example : tests check_66a9bb86ca12_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十三条（节选）　市、县（市、区）应当将宣传和弘扬淮海战役精神作为社会主义精神文明建设的重要内容，
将字限定与同案行为核对
-/
def check_797cf8e6ff6f_23 : Rule :=
  ⟨"市、县（市、区）", false, .object, "宣传和弘扬淮海战役精神", "作为", "社会主义精神文明建设的重要内容"⟩
theorem rule_797cf8e6ff6f_23 (e : Evidence) :
    review check_797cf8e6ff6f_23 e = .matched ↔ confirmed check_797cf8e6ff6f_23 e :=
  matched_iff check_797cf8e6ff6f_23 e
example : tests check_797cf8e6ff6f_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十一条（节选）　市、县（市、区）党校（行政学院）等干部教育培训机构应当将淮海战役红色主题教育纳入教学内容，
将字限定与同案行为核对
-/
def check_797cf8e6ff6f_31 : Rule :=
  ⟨"市、县（市、区）党校（行政学院）等干部教育培训机构", false, .object, "淮海战役红色主题教育", "纳入", "教学内容"⟩
theorem rule_797cf8e6ff6f_31 (e : Evidence) :
    review check_797cf8e6ff6f_31 e = .matched ↔ confirmed check_797cf8e6ff6f_31 e :=
  matched_iff check_797cf8e6ff6f_31 e
example : tests check_797cf8e6ff6f_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
