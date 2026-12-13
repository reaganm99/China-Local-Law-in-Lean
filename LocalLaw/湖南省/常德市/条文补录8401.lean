import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文节选
第五条（节选）　乡镇人民政府、街道办事处负责本辖区流浪犬控制和处置、犬只尸体收集和处理工作；
属地管辖及办理职责核对
-/
def check_eb20ec0ccf3c_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .ordinary, some "本辖区", "流浪犬控制和处置、犬只尸体收集和处理工作"⟩
theorem rule_eb20ec0ccf3c_5 (e : Evidence) :
    review check_eb20ec0ccf3c_5 e = .responsible ↔ withinRemit check_eb20ec0ccf3c_5 e :=
  responsible_iff check_eb20ec0ccf3c_5 e
example : tests check_eb20ec0ccf3c_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第三条（节选）　市、县（市、区）精神文明建设指导委员会工作机构具体负责指导、协调、监督、检查、评估本行政区域文明行为促进工作。
机构职责及分工核对
-/
def check_4abf8979d4ce_3 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会工作机构", .specific, none, "指导、协调、监督、检查、评估本行政区域文明行为促进工作"⟩
theorem rule_4abf8979d4ce_3 (e : Evidence) :
    review check_4abf8979d4ce_3 e = .responsible ↔ withinRemit check_4abf8979d4ce_3 e :=
  responsible_iff check_4abf8979d4ce_3 e
example : tests check_4abf8979d4ce_3 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
