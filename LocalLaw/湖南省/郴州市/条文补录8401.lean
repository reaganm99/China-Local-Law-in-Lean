import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第四条（节选）　市、县（市、区）精神文明建设工作机构具体负责指导、协调、监督、检查、评估本行政区域文明行为促进工作。
机构职责及分工核对
-/
def check_d2315485ce1c_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构", .specific, none, "指导、协调、监督、检查、评估本行政区域文明行为促进工作"⟩
theorem rule_d2315485ce1c_4 (e : Evidence) :
    review check_d2315485ce1c_4 e = .responsible ↔ withinRemit check_d2315485ce1c_4 e :=
  responsible_iff check_d2315485ce1c_4 e
example : tests check_d2315485ce1c_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
