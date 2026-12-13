import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第四条（节选）　市、县（市、区）精神文明建设指导委员会工作机构负责本行政区域内文明行为促进工作的组织实施、督促检查。
属地管辖及办理职责核对
-/
def check_e047652abb26_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会工作机构", .ordinary, some "本行政区域内", "文明行为促进工作的组织实施、督促检查"⟩
theorem rule_e047652abb26_4 (e : Evidence) :
    review check_e047652abb26_4 e = .responsible ↔ withinRemit check_e047652abb26_4 e :=
  responsible_iff check_e047652abb26_4 e
example : tests check_e047652abb26_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

end LocalLaw.Supplement
