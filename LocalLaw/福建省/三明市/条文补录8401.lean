import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第四条（节选）　市、县（市、区）精神文明建设工作指导机构具体负责本行政区域内公共文明行为促进工作的规划、指导、协调、监督和评估。
属地管辖及办理职责核对
-/
def check_1ad5a704dfeb_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作指导机构", .specific, some "本行政区域内", "公共文明行为促进工作的规划、指导、协调、监督和评估"⟩
theorem rule_1ad5a704dfeb_4 (e : Evidence) :
    review check_1ad5a704dfeb_4 e = .responsible ↔ withinRemit check_1ad5a704dfeb_4 e :=
  responsible_iff check_1ad5a704dfeb_4 e
example : tests check_1ad5a704dfeb_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
