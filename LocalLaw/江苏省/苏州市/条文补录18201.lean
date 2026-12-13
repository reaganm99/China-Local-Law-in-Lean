import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第一条（节选）　为了绿化美化城市，改善生态环境，增进全民身心健康，建设宜居苏州、美丽苏州，推进碳中和，根据国务院《城市绿化条例》《江苏省城市绿化管理条例》等法律、法规，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_9df9532956e3_1 : Rule :=
  ⟨"为了绿化美化城市，改善生态环境，增进全民身心健康，建设宜居苏州、美丽苏州，推进碳中和，根据国务院《城市绿化条例》《江苏省城市绿化管理条例》等法律、法规，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_9df9532956e3_1 (e : Evidence) :
    review check_9df9532956e3_1 e = .recorded ↔ e.scope check_9df9532956e3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9df9532956e3_1 e = .yes ∧ e.record check_9df9532956e3_1.action = .yes ∧
      e.follows check_9df9532956e3_1.basis check_9df9532956e3_1.action = .yes :=
  recorded_iff check_9df9532956e3_1 e
example : tests check_9df9532956e3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第一条（节选）　为了防治环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》和国务院《烟花爆竹安全管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
地方制定条款中的本地实际
-/
def check_0e1e336e9ed1_1 : Rule :=
  ⟨"为了防治环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》和国务院《烟花爆竹安全管理条例》等有关法律、法规的规定，", .circumstance, "结合本市实际", "制定本条例"⟩
theorem rule_0e1e336e9ed1_1 (e : Evidence) :
    review check_0e1e336e9ed1_1 e = .recorded ↔ e.scope check_0e1e336e9ed1_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0e1e336e9ed1_1 e = .yes ∧ e.record check_0e1e336e9ed1_1.action = .yes ∧
      e.follows check_0e1e336e9ed1_1.basis check_0e1e336e9ed1_1.action = .yes :=
  recorded_iff check_0e1e336e9ed1_1 e
example : tests check_0e1e336e9ed1_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
