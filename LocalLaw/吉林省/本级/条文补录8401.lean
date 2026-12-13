import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第八条（节选）　各级统一战线工作部门、民族工作部门负责本地区铸牢中华民族共同体意识、促进民族团结进步等工作的协调推动、组织实施和督促落实。
属地管辖及办理职责核对
-/
def check_a981f432ac65_8 : Rule :=
  ⟨"各级统一战线工作部门、民族工作部门", .ordinary, some "本地区", "铸牢中华民族共同体意识、促进民族团结进步等工作的协调推动、组织实施和督促落实"⟩
theorem rule_a981f432ac65_8 (e : Evidence) :
    review check_a981f432ac65_8 e = .responsible ↔ withinRemit check_a981f432ac65_8 e :=
  responsible_iff check_a981f432ac65_8 e
example : tests check_a981f432ac65_8 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第四十条（节选）　市、州和县级人民政府测绘地理信息主管部门负责本行政区域测绘地理信息统计工作，
属地管辖及办理职责核对
-/
def check_6d08c8f9923f_40 : Rule :=
  ⟨"市、州和县级人民政府测绘地理信息主管部门", .ordinary, some "本行政区域", "测绘地理信息统计工作"⟩
theorem rule_6d08c8f9923f_40 (e : Evidence) :
    review check_6d08c8f9923f_40 e = .responsible ↔ withinRemit check_6d08c8f9923f_40 e :=
  responsible_iff check_6d08c8f9923f_40 e
example : tests check_6d08c8f9923f_40 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
