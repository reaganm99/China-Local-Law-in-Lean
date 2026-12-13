import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第四条（节选）　各区市政行政主管部门按照职责分工负责辖区内市政工程设施的管理。
属地管辖及办理职责核对
-/
def check_18b1a9e58074_4 : Rule :=
  ⟨"各区市政行政主管部门", .division, some "辖区内", "市政工程设施的管理"⟩
theorem rule_18b1a9e58074_4 (e : Evidence) :
    review check_18b1a9e58074_4 e = .responsible ↔ withinRemit check_18b1a9e58074_4 e :=
  responsible_iff check_18b1a9e58074_4 e
example : tests check_18b1a9e58074_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
