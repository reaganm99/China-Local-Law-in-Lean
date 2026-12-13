import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第四条（节选）　本条例所称农村自建房，是指建筑面积在300平方米以内、两层以下、跨度小于6米的村民自建用房。
定义的属类与限定语核对
-/
def check_f22978287496_4 : Rule :=
  ⟨"农村自建房", "建筑面积在300平方米以内、两层以下、跨度小于6米", "村民自建用房", []⟩
theorem rule_f22978287496_4 (e : Evidence) :
    review check_f22978287496_4 e = .matched ↔ fits check_f22978287496_4 e :=
  matched_iff check_f22978287496_4 e
example : tests check_f22978287496_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第四十四条（节选）　本条例所称城市绿线，是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_2d6f0502d85c_44 : Rule :=
  ⟨"城市绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_2d6f0502d85c_44 (e : Evidence) :
    review check_2d6f0502d85c_44 e = .matched ↔ fits check_2d6f0502d85c_44 e :=
  matched_iff check_2d6f0502d85c_44 e
example : tests check_2d6f0502d85c_44 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_e810d1c5a589_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会文明进步", "行为", []⟩
theorem rule_e810d1c5a589_3 (e : Evidence) :
    review check_e810d1c5a589_3 e = .matched ↔ fits check_e810d1c5a589_3 e :=
  matched_iff check_e810d1c5a589_3 e
example : tests check_e810d1c5a589_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第三条（节选）　本条例所称民宿，是指经营者利用当地民居、闲置资源或者其他设施开办的，为消费者提供体验当地自然、文化与生产生活方式的小型住宿场所。
定义的属类与限定语核对
-/
def check_2f93ba61a67d_3 : Rule :=
  ⟨"民宿", "经营者利用当地民居、闲置资源或者其他设施开办的，为消费者提供体验当地自然、文化与生产生活方式", "小型住宿场所", []⟩
theorem rule_2f93ba61a67d_3 (e : Evidence) :
    review check_2f93ba61a67d_3 e = .matched ↔ fits check_2f93ba61a67d_3 e :=
  matched_iff check_2f93ba61a67d_3 e
example : tests check_2f93ba61a67d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
