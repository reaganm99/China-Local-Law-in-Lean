import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二条（节选）　本条例所称农村人居环境治理，是指以农村规划与建设管理、村容村貌治理、生活垃圾治理、厕所改造与粪污治理、生活污水治理、农业废弃物治理、文明乡风建设为主要内容，对农村人居环境进行规范、管理和监督的活动。
定义的属类与限定语核对
-/
def check_e94d9ca5beb4_2 : Rule :=
  ⟨"农村人居环境治理", "以农村规划与建设管理、村容村貌治理、生活垃圾治理、厕所改造与粪污治理、生活污水治理、农业废弃物治理、文明乡风建设为主要内容，对农村人居环境进行规范、管理和监督", "活动", []⟩
theorem rule_e94d9ca5beb4_2 (e : Evidence) :
    review check_e94d9ca5beb4_2 e = .matched ↔ fits check_e94d9ca5beb4_2 e :=
  matched_iff check_e94d9ca5beb4_2 e
example : tests check_e94d9ca5beb4_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
