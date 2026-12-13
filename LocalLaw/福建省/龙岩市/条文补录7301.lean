import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第三条（节选）　本条例所称农村人居环境治理是指以村庄规划、农房建设管控、厕所建设和改造、垃圾和农业废弃物治理、污水治理以及村容村貌提升为主要内容，对农村人居环境进行规划、建设、整治、管护和监督的活动。
定义的属类与限定语核对
-/
def check_3599a8bb4526_3 : Rule :=
  ⟨"农村人居环境治理", "以村庄规划、农房建设管控、厕所建设和改造、垃圾和农业废弃物治理、污水治理以及村容村貌提升为主要内容，对农村人居环境进行规划、建设、整治、管护和监督", "活动", []⟩
theorem rule_3599a8bb4526_3 (e : Evidence) :
    review check_3599a8bb4526_3 e = .matched ↔ fits check_3599a8bb4526_3 e :=
  matched_iff check_3599a8bb4526_3 e
example : tests check_3599a8bb4526_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_3b8c7ecd69cf_3 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_3b8c7ecd69cf_3 (e : Evidence) :
    review check_3b8c7ecd69cf_3 e = .matched ↔ fits check_3b8c7ecd69cf_3 e :=
  matched_iff check_3b8c7ecd69cf_3 e
example : tests check_3b8c7ecd69cf_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
