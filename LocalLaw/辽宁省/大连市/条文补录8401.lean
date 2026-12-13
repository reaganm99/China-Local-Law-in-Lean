import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第四条（节选）　市及区（市）、县科技行政部门，负责本行政区域内发展科技中介服务的统筹、协调、指导和服务工作。
属地管辖及办理职责核对
-/
def check_48f4f5e7cbf3_4 : Rule :=
  ⟨"市及区（市）、县科技行政部门", .ordinary, some "本行政区域内", "发展科技中介服务的统筹、协调、指导和服务工作"⟩
theorem rule_48f4f5e7cbf3_4 (e : Evidence) :
    review check_48f4f5e7cbf3_4 e = .responsible ↔ withinRemit check_48f4f5e7cbf3_4 e :=
  responsible_iff check_48f4f5e7cbf3_4 e
example : tests check_48f4f5e7cbf3_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第五条（节选）　市及风景名胜区所在区（市）县风景名胜区主管部门，按照职责分工负责风景名胜区的保护、利用和统一管理，
机构职责及分工核对
-/
def check_5dda7c4c56ac_5 : Rule :=
  ⟨"市及风景名胜区所在区（市）县风景名胜区主管部门", .division, none, "风景名胜区的保护、利用和统一管理"⟩
theorem rule_5dda7c4c56ac_5 (e : Evidence) :
    review check_5dda7c4c56ac_5 e = .responsible ↔ withinRemit check_5dda7c4c56ac_5 e :=
  responsible_iff check_5dda7c4c56ac_5 e
example : tests check_5dda7c4c56ac_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
