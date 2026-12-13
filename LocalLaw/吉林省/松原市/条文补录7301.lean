import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第三条（节选）　本条例所称热电联产是指热电厂同时生产电能和可用热能的联合生产方式。
定义的属类与限定语核对
-/
def check_940757cafb8c_3 : Rule :=
  ⟨"热电联产", "热电厂同时生产电能和可用热能", "联合生产方式", []⟩
theorem rule_940757cafb8c_3 (e : Evidence) :
    review check_940757cafb8c_3 e = .matched ↔ fits check_940757cafb8c_3 e :=
  matched_iff check_940757cafb8c_3 e
example : tests check_940757cafb8c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路、绿地、水系等对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_cf90b48eede3_3 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路、绿地、水系等对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_cf90b48eede3_3 (e : Evidence) :
    review check_cf90b48eede3_3 e = .matched ↔ fits check_cf90b48eede3_3 e :=
  matched_iff check_cf90b48eede3_3 e
example : tests check_cf90b48eede3_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
