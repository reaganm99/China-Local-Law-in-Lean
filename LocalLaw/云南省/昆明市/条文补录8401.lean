import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十二条（节选）　乡（镇）人民政府、街道办事处具体负责本辖区内城市管理综合行政执法工作。
属地管辖及办理职责核对
-/
def check_e0b7f11ad147_12 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", .specific, some "本辖区内", "城市管理综合行政执法工作"⟩
theorem rule_e0b7f11ad147_12 (e : Evidence) :
    review check_e0b7f11ad147_12 e = .responsible ↔ withinRemit check_e0b7f11ad147_12 e :=
  responsible_iff check_e0b7f11ad147_12 e
example : tests check_e0b7f11ad147_12 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第四条（节选）　市、县（市、区）精神文明建设工作机构具体负责本行政区域内文明行为促进工作的规划实施、指导协调、督促检查和评估通报。
属地管辖及办理职责核对
-/
def check_7299504fe63b_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构", .specific, some "本行政区域内", "文明行为促进工作的规划实施、指导协调、督促检查和评估通报"⟩
theorem rule_7299504fe63b_4 (e : Evidence) :
    review check_7299504fe63b_4 e = .responsible ↔ withinRemit check_7299504fe63b_4 e :=
  responsible_iff check_7299504fe63b_4 e
example : tests check_7299504fe63b_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
