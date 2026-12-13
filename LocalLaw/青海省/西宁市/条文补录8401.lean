import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第四条（节选）　市、县（区）精神文明建设工作机构具体负责本行政区域内文明行为促进工作的规划计划、指导协调、督促检查和评估通报。
属地管辖及办理职责核对
-/
def check_c36ce0762149_4 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构", .specific, some "本行政区域内", "文明行为促进工作的规划计划、指导协调、督促检查和评估通报"⟩
theorem rule_c36ce0762149_4 (e : Evidence) :
    review check_c36ce0762149_4 e = .responsible ↔ withinRemit check_c36ce0762149_4 e :=
  responsible_iff check_c36ce0762149_4 e
example : tests check_c36ce0762149_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十三条（节选）　市、县（区）人民政府统一负责旅游安全工作，
机构职责及分工核对
-/
def check_282bce5024c0_33 : Rule :=
  ⟨"市、县（区）人民政府", .unified, none, "旅游安全工作"⟩
theorem rule_282bce5024c0_33 (e : Evidence) :
    review check_282bce5024c0_33 e = .responsible ↔ withinRemit check_282bce5024c0_33 e :=
  responsible_iff check_282bce5024c0_33 e
example : tests check_282bce5024c0_33 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
