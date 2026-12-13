import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第九条（节选）　本条例所称前期物业管理，是指业主、业主大会首次选聘物业服务人前，由建设单位选聘物业服务人实施的物业服务与管理。
定义的属类与限定语核对
-/
def check_2c1429b4073b_9 : Rule :=
  ⟨"前期物业管理", "业主、业主大会首次选聘物业服务人前，由建设单位选聘物业服务人实施", "物业服务与管理", []⟩
theorem rule_2c1429b4073b_9 (e : Evidence) :
    review check_2c1429b4073b_9 e = .matched ↔ fits check_2c1429b4073b_9 e :=
  matched_iff check_2c1429b4073b_9 e
example : tests check_2c1429b4073b_9 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
