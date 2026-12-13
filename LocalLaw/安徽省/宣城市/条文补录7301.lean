import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三条（节选）　本条例所称城市管理，是指对规划建设、环境保护和园林绿化、市政公用设施、道路交通、市容环境卫生等公共事务和秩序进行管理的活动。
定义的属类与限定语核对
-/
def check_48202f8019e7_3 : Rule :=
  ⟨"城市管理", "对规划建设、环境保护和园林绿化、市政公用设施、道路交通、市容环境卫生等公共事务和秩序进行管理", "活动", []⟩
theorem rule_48202f8019e7_3 (e : Evidence) :
    review check_48202f8019e7_3 e = .matched ↔ fits check_48202f8019e7_3 e :=
  matched_iff check_48202f8019e7_3 e
example : tests check_48202f8019e7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会进步的行为。
定义的属类与限定语核对
-/
def check_ee2f43aacf4d_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会进步", "行为", []⟩
theorem rule_ee2f43aacf4d_3 (e : Evidence) :
    review check_ee2f43aacf4d_3 e = .matched ↔ fits check_ee2f43aacf4d_3 e :=
  matched_iff check_ee2f43aacf4d_3 e
example : tests check_ee2f43aacf4d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
