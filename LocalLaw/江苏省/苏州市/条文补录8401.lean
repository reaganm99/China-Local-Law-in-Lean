import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第十九条（节选）　市容市政、环保管理部门，按照各自职责负责船舶污染物接收、贮存、运输和处置的监督管理。
机构职责及分工核对
-/
def check_633b3e8c3d07_19 : Rule :=
  ⟨"市容市政、环保管理部门", .division, none, "船舶污染物接收、贮存、运输和处置的监督管理"⟩
theorem rule_633b3e8c3d07_19 (e : Evidence) :
    review check_633b3e8c3d07_19 e = .responsible ↔ withinRemit check_633b3e8c3d07_19 e :=
  responsible_iff check_633b3e8c3d07_19 e
example : tests check_633b3e8c3d07_19 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第六条（节选）　市、县级市（区）科技行政主管部门负责本行政区域内科技创新促进活动的统筹规划、组织协调和监督管理，
属地管辖及办理职责核对
-/
def check_89dce6e46fe9_6 : Rule :=
  ⟨"市、县级市（区）科技行政主管部门", .ordinary, some "本行政区域内", "科技创新促进活动的统筹规划、组织协调和监督管理"⟩
theorem rule_89dce6e46fe9_6 (e : Evidence) :
    review check_89dce6e46fe9_6 e = .responsible ↔ withinRemit check_89dce6e46fe9_6 e :=
  responsible_iff check_89dce6e46fe9_6 e
example : tests check_89dce6e46fe9_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
