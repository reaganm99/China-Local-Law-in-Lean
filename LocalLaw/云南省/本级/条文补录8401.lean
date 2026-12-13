import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第五条（节选）　州（市）、县（市、区）人民政府新型墙体材料行政主管部门，负责本行政区域内发展新型墙体材料的管理工作。
属地管辖及办理职责核对
-/
def check_224995b3831f_5 : Rule :=
  ⟨"州（市）、县（市、区）人民政府新型墙体材料行政主管部门", .ordinary, some "本行政区域内", "发展新型墙体材料的管理工作"⟩
theorem rule_224995b3831f_5 (e : Evidence) :
    review check_224995b3831f_5 e = .responsible ↔ withinRemit check_224995b3831f_5 e :=
  responsible_iff check_224995b3831f_5 e
example : tests check_224995b3831f_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第六条（节选）　其他部门和有关单位按照各自职责，负责本行业、本领域社会信用体系建设工作。
机构职责及分工核对
-/
def check_646339c1cae0_6 : Rule :=
  ⟨"其他部门和有关单位", .division, none, "本行业、本领域社会信用体系建设工作"⟩
theorem rule_646339c1cae0_6 (e : Evidence) :
    review check_646339c1cae0_6 e = .responsible ↔ withinRemit check_646339c1cae0_6 e :=
  responsible_iff check_646339c1cae0_6 e
example : tests check_646339c1cae0_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
