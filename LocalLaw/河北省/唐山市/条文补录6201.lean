import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四十九条（节选）　二次供水水质受到污染时，二次供水设施维护单位应当立即报告当地人民政府城市供水主管部门和卫生健康行政主管部门，
履行时间限定核对
-/
def check_8f7c494d0a49_49 : Rule :=
  ⟨"二次供水水质受到污染时，二次供水设施维护单位应当", "报告当地人民政府城市供水主管部门和卫生健康行政主管部门", .immediate, none⟩
theorem rule_8f7c494d0a49_49 (e : Evidence) :
    review check_8f7c494d0a49_49 e = .met ↔ fulfilled check_8f7c494d0a49_49 e :=
  met_iff check_8f7c494d0a49_49 e
example : tests check_8f7c494d0a49_49 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
