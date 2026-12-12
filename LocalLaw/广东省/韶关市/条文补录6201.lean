import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十三条（节选）　城市环境卫生、市政工程、园林绿化等公共设施市政工程，满足建设标准的应当优先采用建筑垃圾综合利用再生产品。
履行方式限定核对
-/
def check_48c968b262ab_23 : Rule :=
  ⟨"城市环境卫生、市政工程、园林绿化等公共设施市政工程，满足建设标准的应当", "采用建筑垃圾综合利用再生产品", .priority, none⟩
theorem rule_48c968b262ab_23 (e : Evidence) :
    review check_48c968b262ab_23 e = .met ↔ fulfilled check_48c968b262ab_23 e :=
  met_iff check_48c968b262ab_23 e
example : tests check_48c968b262ab_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
