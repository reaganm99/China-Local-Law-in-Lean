import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第二十三条（节选）　市、县（市、区）人民政府发展和改革、工业和信息化、农业农村和科技等主管部门按照各自职责，负责秸秆燃料化利用相关工作，
机构职责及分工核对
-/
def check_cc5b01ca839c_23 : Rule :=
  ⟨"市、县（市、区）人民政府发展和改革、工业和信息化、农业农村和科技等主管部门", .division, none, "秸秆燃料化利用相关工作"⟩
theorem rule_cc5b01ca839c_23 (e : Evidence) :
    review check_cc5b01ca839c_23 e = .responsible ↔ withinRemit check_cc5b01ca839c_23 e :=
  responsible_iff check_cc5b01ca839c_23 e
example : tests check_cc5b01ca839c_23 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
