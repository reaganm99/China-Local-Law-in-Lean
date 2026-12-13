import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第七条（节选）　宁安市人民政府具体负责渤海上京遗址的保护、管理和利用等工作。
机构职责及分工核对
-/
def check_65200513a5f1_7 : Rule :=
  ⟨"宁安市人民政府", .specific, none, "渤海上京遗址的保护、管理和利用等工作"⟩
theorem rule_65200513a5f1_7 (e : Evidence) :
    review check_65200513a5f1_7 e = .responsible ↔ withinRemit check_65200513a5f1_7 e :=
  responsible_iff check_65200513a5f1_7 e
example : tests check_65200513a5f1_7 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
