import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第五条（节选）　发展改革、住房城乡建设、环境保护、国土资源、城乡规划、经济和信息化等有关部门按照职责分工，负责地下水保护、开发、节约、利用的有关工作。
机构职责及分工核对
-/
def check_399ec06182be_5 : Rule :=
  ⟨"发展改革、住房城乡建设、环境保护、国土资源、城乡规划、经济和信息化等有关部门", .division, none, "地下水保护、开发、节约、利用的有关工作"⟩
theorem rule_399ec06182be_5 (e : Evidence) :
    review check_399ec06182be_5 e = .responsible ↔ withinRemit check_399ec06182be_5 e :=
  responsible_iff check_399ec06182be_5 e
example : tests check_399ec06182be_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
