import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第六条（节选）　市经济和信息化主管部门具体负责本行政区域内智慧城市建设和管理的统筹规划、指导协调等工作，
属地管辖及办理职责核对
-/
def check_9749cb09df81_6 : Rule :=
  ⟨"市经济和信息化主管部门", .specific, some "本行政区域内", "智慧城市建设和管理的统筹规划、指导协调等工作"⟩
theorem rule_9749cb09df81_6 (e : Evidence) :
    review check_9749cb09df81_6 e = .responsible ↔ withinRemit check_9749cb09df81_6 e :=
  responsible_iff check_9749cb09df81_6 e
example : tests check_9749cb09df81_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
