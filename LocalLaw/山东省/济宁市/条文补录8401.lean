import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第四条（节选）　市、大运河沿线县（区）人民政府负责本行政区域内大运河文化遗产保护、传承和利用工作，
属地管辖及办理职责核对
-/
def check_1f90e138c4ab_4 : Rule :=
  ⟨"市、大运河沿线县（区）人民政府", .ordinary, some "本行政区域内", "大运河文化遗产保护、传承和利用工作"⟩
theorem rule_1f90e138c4ab_4 (e : Evidence) :
    review check_1f90e138c4ab_4 e = .responsible ↔ withinRemit check_1f90e138c4ab_4 e :=
  responsible_iff check_1f90e138c4ab_4 e
example : tests check_1f90e138c4ab_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二十四条（节选）　沿河县（市、区）人民政府负责本辖区河段堤顶路（桥）的管理、养护，
属地管辖及办理职责核对
-/
def check_e4bb4907277a_24 : Rule :=
  ⟨"沿河县（市、区）人民政府", .ordinary, some "本辖区", "河段堤顶路（桥）的管理、养护"⟩
theorem rule_e4bb4907277a_24 (e : Evidence) :
    review check_e4bb4907277a_24 e = .responsible ↔ withinRemit check_e4bb4907277a_24 e :=
  responsible_iff check_e4bb4907277a_24 e
example : tests check_e4bb4907277a_24 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第五条（节选）　乡镇人民政府、街道办事处负责本辖区消防工作，
属地管辖及办理职责核对
-/
def check_63a70e1be7d2_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .ordinary, some "本辖区", "消防工作"⟩
theorem rule_63a70e1be7d2_5 (e : Evidence) :
    review check_63a70e1be7d2_5 e = .responsible ↔ withinRemit check_63a70e1be7d2_5 e :=
  responsible_iff check_63a70e1be7d2_5 e
example : tests check_63a70e1be7d2_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
