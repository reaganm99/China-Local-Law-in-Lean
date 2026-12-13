import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第三条（节选）　本条例所称城镇环境卫生管理，是指为了维护城镇道路、街巷、公共场所等区域的环境整洁，对垃圾、粪便等废弃物的收集、运输、处置以及环境卫生设施的规划、建设、维护所进行的管理活动。
定义的属类与限定语核对
-/
def check_421bb1e539e8_3 : Rule :=
  ⟨"城镇环境卫生管理", "为了维护城镇道路、街巷、公共场所等区域的环境整洁，对垃圾、粪便等废弃物的收集、运输、处置以及环境卫生设施的规划、建设、维护所进行", "管理活动", []⟩
theorem rule_421bb1e539e8_3 (e : Evidence) :
    review check_421bb1e539e8_3 e = .matched ↔ fits check_421bb1e539e8_3 e :=
  matched_iff check_421bb1e539e8_3 e
example : tests check_421bb1e539e8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二条（节选）　本条例所称海绵城市是指通过加强城市规划建设管理，充分发挥建筑、道路、绿地、水系等生态系统对雨水的吸纳、蓄渗、净化和缓释作用，有效控制雨水径流，最大化提高雨水资源化利用水平，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_5e3af66f11c0_2 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路、绿地、水系等生态系统对雨水的吸纳、蓄渗、净化和缓释作用，有效控制雨水径流，最大化提高雨水资源化利用水平，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_5e3af66f11c0_2 (e : Evidence) :
    review check_5e3af66f11c0_2 e = .matched ↔ fits check_5e3af66f11c0_2 e :=
  matched_iff check_5e3af66f11c0_2 e
example : tests check_5e3af66f11c0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
