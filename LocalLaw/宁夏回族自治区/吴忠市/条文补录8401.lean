import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第五条（节选）　市、县级人民政府住房和城乡建设部门具体负责海绵城市建设的协调指导和监督管理等工作。
机构职责及分工核对
-/
def check_437c84a13893_5 : Rule :=
  ⟨"市、县级人民政府住房和城乡建设部门", .specific, none, "海绵城市建设的协调指导和监督管理等工作"⟩
theorem rule_437c84a13893_5 (e : Evidence) :
    review check_437c84a13893_5 e = .responsible ↔ withinRemit check_437c84a13893_5 e :=
  responsible_iff check_437c84a13893_5 e
example : tests check_437c84a13893_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
