import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第八条（节选）　市、旗县区人民政府旅游行政主管部门负责本行政区域内旅游资源的普查、评估，
属地管辖及办理职责核对
-/
def check_664afed4335e_8 : Rule :=
  ⟨"市、旗县区人民政府旅游行政主管部门", .ordinary, some "本行政区域内", "旅游资源的普查、评估"⟩
theorem rule_664afed4335e_8 (e : Evidence) :
    review check_664afed4335e_8 e = .responsible ↔ withinRemit check_664afed4335e_8 e :=
  responsible_iff check_664afed4335e_8 e
example : tests check_664afed4335e_8 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
