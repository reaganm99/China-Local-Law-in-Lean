import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第三条（节选）　本条例所称市场开办者，是指依法投资开办农贸市场或者从事市场经营服务管理的自然人、法人和非法人组织。
定义的列明主体择一核对
-/
def check_1ceda34ac6d6_3 : Rule :=
  ⟨"市场开办者", "依法投资开办农贸市场或者从事市场经营服务管理", "自然人", ["法人", "非法人组织"]⟩
theorem rule_1ceda34ac6d6_3 (e : Evidence) :
    review check_1ceda34ac6d6_3 e = .matched ↔ fits check_1ceda34ac6d6_3 e :=
  matched_iff check_1ceda34ac6d6_3 e
example : tests check_1ceda34ac6d6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第二条（节选）　本条例所称民宿，是指利用村（居）民的住宅以及村集体用房等开办，经营用客房最高四层且建筑面积不超过八百平方米，为消费者提供体验当地自然景观、特色文化与生产生活方式的小型住宿场所。
定义的属类与限定语核对
-/
def check_81b656b923e3_2 : Rule :=
  ⟨"民宿", "利用村（居）民的住宅以及村集体用房等开办，经营用客房最高四层且建筑面积不超过八百平方米，为消费者提供体验当地自然景观、特色文化与生产生活方式", "小型住宿场所", []⟩
theorem rule_81b656b923e3_2 (e : Evidence) :
    review check_81b656b923e3_2 e = .matched ↔ fits check_81b656b923e3_2 e :=
  matched_iff check_81b656b923e3_2 e
example : tests check_81b656b923e3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
