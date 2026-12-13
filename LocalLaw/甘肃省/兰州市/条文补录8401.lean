import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《兰州市保护城市重点公共绿地的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
原文节选
第四条（节选）　市、区规划、建设行政主管部门在各自职责范围内负责绿化用地规划和有关建(构)筑物的审批，
机构职责及分工核对
-/
def check_e67948b6bf9f_4 : Rule :=
  ⟨"市、区规划、建设行政主管部门", .division, none, "绿化用地规划和有关建(构)筑物的审批"⟩
theorem rule_e67948b6bf9f_4 (e : Evidence) :
    review check_e67948b6bf9f_4 e = .responsible ↔ withinRemit check_e67948b6bf9f_4 e :=
  responsible_iff check_e67948b6bf9f_4 e
example : tests check_e67948b6bf9f_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
