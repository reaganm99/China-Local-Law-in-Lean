import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第三十八条（节选）　市政公用设施发生故障时，市政公用设施养护、维修主体应当立即修复，
履行时间限定核对
-/
def check_cf855e6c3864_38 : Rule :=
  ⟨"市政公用设施发生故障时，市政公用设施养护、维修主体应当", "修复", .immediate, none⟩
theorem rule_cf855e6c3864_38 (e : Evidence) :
    review check_cf855e6c3864_38 e = .met ↔ fulfilled check_cf855e6c3864_38 e :=
  met_iff check_cf855e6c3864_38 e
example : tests check_cf855e6c3864_38 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
