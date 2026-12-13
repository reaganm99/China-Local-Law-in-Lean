import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第四条（节选）　市、县（市）区精神文明建设工作机构具体负责本行政区域内文明行为促进工作的规划、指导、协调、监督。
属地管辖及办理职责核对
-/
def check_23b6aaa64ac6_4 : Rule :=
  ⟨"市、县（市）区精神文明建设工作机构", .specific, some "本行政区域内", "文明行为促进工作的规划、指导、协调、监督"⟩
theorem rule_23b6aaa64ac6_4 (e : Evidence) :
    review check_23b6aaa64ac6_4 e = .responsible ↔ withinRemit check_23b6aaa64ac6_4 e :=
  responsible_iff check_23b6aaa64ac6_4 e
example : tests check_23b6aaa64ac6_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第七条（节选）　县（市）区人民政府环境卫生主管部门按照职责分工，负责本行政区域内生活垃圾分类投放、收集、运输、处置的协调管理、监督检查等工作。
属地管辖及办理职责核对
-/
def check_9309fe406a6e_7 : Rule :=
  ⟨"县（市）区人民政府环境卫生主管部门", .division, some "本行政区域内", "生活垃圾分类投放、收集、运输、处置的协调管理、监督检查等工作"⟩
theorem rule_9309fe406a6e_7 (e : Evidence) :
    review check_9309fe406a6e_7 e = .responsible ↔ withinRemit check_9309fe406a6e_7 e :=
  responsible_iff check_9309fe406a6e_7 e
example : tests check_9309fe406a6e_7 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
