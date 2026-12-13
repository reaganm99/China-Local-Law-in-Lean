import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十一条（节选）　财政部门具体负责监督检查工作，
机构职责及分工核对
-/
def check_875437753adb_21 : Rule :=
  ⟨"财政部门", .specific, none, "监督检查工作"⟩
theorem rule_875437753adb_21 (e : Evidence) :
    review check_875437753adb_21 e = .responsible ↔ withinRemit check_875437753adb_21 e :=
  responsible_iff check_875437753adb_21 e
example : tests check_875437753adb_21 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
