import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第六条（节选）　市、县（区）人民政府林业和草原主管部门具体负责组织实施全市生态公益林的保护、管理、建设和利用工作。
机构职责及分工核对
-/
def check_f5e18b26812c_6 : Rule :=
  ⟨"市、县（区）人民政府林业和草原主管部门", .specific, none, "组织实施全市生态公益林的保护、管理、建设和利用工作"⟩
theorem rule_f5e18b26812c_6 (e : Evidence) :
    review check_f5e18b26812c_6 e = .responsible ↔ withinRemit check_f5e18b26812c_6 e :=
  responsible_iff check_f5e18b26812c_6 e
example : tests check_f5e18b26812c_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
