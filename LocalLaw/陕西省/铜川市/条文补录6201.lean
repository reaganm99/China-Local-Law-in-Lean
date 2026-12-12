import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十四条（节选）　国家机关、国有企业、事业单位以及使用财政性资金的其他组织应当优先采购可循环利用、资源化利用的办公用品，
履行方式限定核对
-/
def check_b3e9e3a88205_24 : Rule :=
  ⟨"国家机关、国有企业、事业单位以及使用财政性资金的其他组织应当", "采购可循环利用、资源化利用的办公用品", .priority, none⟩
theorem rule_b3e9e3a88205_24 (e : Evidence) :
    review check_b3e9e3a88205_24 e = .met ↔ fulfilled check_b3e9e3a88205_24 e :=
  met_iff check_b3e9e3a88205_24 e
example : tests check_b3e9e3a88205_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
