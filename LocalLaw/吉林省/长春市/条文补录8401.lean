import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第五条（节选）　市、县（市）区营商环境建设工作机构负责本行政区域内优化营商环境工作的指导服务、监督检查，
属地管辖及办理职责核对
-/
def check_45549668c7df_5 : Rule :=
  ⟨"市、县（市）区营商环境建设工作机构", .ordinary, some "本行政区域内", "优化营商环境工作的指导服务、监督检查"⟩
theorem rule_45549668c7df_5 (e : Evidence) :
    review check_45549668c7df_5 e = .responsible ↔ withinRemit check_45549668c7df_5 e :=
  responsible_iff check_45549668c7df_5 e
example : tests check_45549668c7df_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第六条（节选）　其他有关部门和单位在各自职责范围内负责气象灾害防御相关工作。
机构职责及分工核对
-/
def check_496f77c7568f_6 : Rule :=
  ⟨"其他有关部门和单位", .division, none, "气象灾害防御相关工作"⟩
theorem rule_496f77c7568f_6 (e : Evidence) :
    review check_496f77c7568f_6 e = .responsible ↔ withinRemit check_496f77c7568f_6 e :=
  responsible_iff check_496f77c7568f_6 e
example : tests check_496f77c7568f_6 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第九条（节选）　市和双阳区、九台区燃气主管部门、发展和改革部门按照各自职责负责协调燃气气源供应，
机构职责及分工核对
-/
def check_efdbfeede6b7_9 : Rule :=
  ⟨"市和双阳区、九台区燃气主管部门、发展和改革部门", .division, none, "协调燃气气源供应"⟩
theorem rule_efdbfeede6b7_9 (e : Evidence) :
    review check_efdbfeede6b7_9 e = .responsible ↔ withinRemit check_efdbfeede6b7_9 e :=
  responsible_iff check_efdbfeede6b7_9 e
example : tests check_efdbfeede6b7_9 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
