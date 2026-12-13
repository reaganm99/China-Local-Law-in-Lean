import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第七条（节选）　岩溶泉域所涉及乡（镇）人民政府、街道办事处对辖区内发现的损害岩溶泉域水资源保护行为应当及时向上一级人民政府和有关部门报告。
履行时间限定核对
-/
def check_d0f08edf5771_7 : Rule :=
  ⟨"岩溶泉域所涉及乡（镇）人民政府、街道办事处对辖区内发现的损害岩溶泉域水资源保护行为应当", "向上一级人民政府和有关部门报告", .timely, none⟩
theorem rule_d0f08edf5771_7 (e : Evidence) :
    review check_d0f08edf5771_7 e = .met ↔ fulfilled check_d0f08edf5771_7 e :=
  met_iff check_d0f08edf5771_7 e
example : tests check_d0f08edf5771_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
