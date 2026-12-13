import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第二条（节选）　本条例所称政务服务，是指行政机关和其他负有政务服务职责的机构（以下统称政务服务机构）根据自然人、法人和非法人组织（以下统称申请人）的申请，依法办理相关行政权力事项和公共服务事项的活动。
定义的属类与限定语核对
-/
def check_04c9c217521d_2 : Rule :=
  ⟨"政务服务", "行政机关和其他负有政务服务职责的机构（以下统称政务服务机构）根据自然人、法人和非法人组织（以下统称申请人）的申请，依法办理相关行政权力事项和公共服务事项", "活动", []⟩
theorem rule_04c9c217521d_2 (e : Evidence) :
    review check_04c9c217521d_2 e = .matched ↔ fits check_04c9c217521d_2 e :=
  matched_iff check_04c9c217521d_2 e
example : tests check_04c9c217521d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第三条（节选）　本条例所称海绵城市是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_643663e2c9d1_3 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_643663e2c9d1_3 (e : Evidence) :
    review check_643663e2c9d1_3 e = .matched ↔ fits check_643663e2c9d1_3 e :=
  matched_iff check_643663e2c9d1_3 e
example : tests check_643663e2c9d1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
