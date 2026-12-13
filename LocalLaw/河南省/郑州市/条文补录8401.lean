import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第三十四条（节选）　县（市）、区人民政府负责本辖区内农村房屋使用安全监督管理工作，
属地管辖及办理职责核对
-/
def check_46296775661d_34 : Rule :=
  ⟨"县（市）、区人民政府", .ordinary, some "本辖区内", "农村房屋使用安全监督管理工作"⟩
theorem rule_46296775661d_34 (e : Evidence) :
    review check_46296775661d_34 e = .responsible ↔ withinRemit check_46296775661d_34 e :=
  responsible_iff check_46296775661d_34 e
example : tests check_46296775661d_34 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第五条（节选）　市、县（市、区）节约用水管理机构具体负责节约用水管理工作。
机构职责及分工核对
-/
def check_93431f97273a_5 : Rule :=
  ⟨"市、县（市、区）节约用水管理机构", .specific, none, "节约用水管理工作"⟩
theorem rule_93431f97273a_5 (e : Evidence) :
    review check_93431f97273a_5 e = .responsible ↔ withinRemit check_93431f97273a_5 e :=
  responsible_iff check_93431f97273a_5 e
example : tests check_93431f97273a_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
