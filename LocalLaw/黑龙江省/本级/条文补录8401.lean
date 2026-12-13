import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第六条（节选）　绿化委员会下设办公室，具体负责义务植树和城乡造林绿化的组织实施、协调指导、监督管理等日常工作。
机构职责及分工核对
-/
def check_b4b01a578af5_6 : Rule :=
  ⟨"绿化委员会下设办公室", .specific, none, "义务植树和城乡造林绿化的组织实施、协调指导、监督管理等日常工作"⟩
theorem rule_b4b01a578af5_6 (e : Evidence) :
    review check_b4b01a578af5_6 e = .responsible ↔ withinRemit check_b4b01a578af5_6 e :=
  responsible_iff check_b4b01a578af5_6 e
example : tests check_b4b01a578af5_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第二十六条（节选）　工业和信息化、供热行政主管、生态环境主管部门分别负责工业锅炉、供热锅炉、商业经营锅炉淘汰的具体工作。
机构职责及分工核对
-/
def check_97badc8bd6e7_26 : Rule :=
  ⟨"工业和信息化、供热行政主管、生态环境主管部门", .division, none, "工业锅炉、供热锅炉、商业经营锅炉淘汰的具体工作"⟩
theorem rule_97badc8bd6e7_26 (e : Evidence) :
    review check_97badc8bd6e7_26 e = .responsible ↔ withinRemit check_97badc8bd6e7_26 e :=
  responsible_iff check_97badc8bd6e7_26 e
example : tests check_97badc8bd6e7_26 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
