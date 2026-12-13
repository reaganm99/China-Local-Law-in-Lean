import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十二条（节选）　农业综合部门和经济综合主管部门共同负责编制用于农业企业技术改造资金的使用计划，
机构职责及分工核对
-/
def check_f9c95c2d7e41_22 : Rule :=
  ⟨"农业综合部门和经济综合主管部门", .joint, none, "编制用于农业企业技术改造资金的使用计划"⟩
theorem rule_f9c95c2d7e41_22 (e : Evidence) :
    review check_f9c95c2d7e41_22 e = .responsible ↔ withinRemit check_f9c95c2d7e41_22 e :=
  responsible_iff check_f9c95c2d7e41_22 e
example : tests check_f9c95c2d7e41_22 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
