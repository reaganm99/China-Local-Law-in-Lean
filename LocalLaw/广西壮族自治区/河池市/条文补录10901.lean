import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第七条（节选）　本市行政区域内根据实际需要设立秸秆露天禁烧区和限烧区。
所据情况和办理记录
-/
def check_fff945b99c09_7 : Rule :=
  ⟨"本市行政区域内", .circumstance, "根据实际需要", "设立秸秆露天禁烧区和限烧区"⟩
theorem rule_fff945b99c09_7 (e : Evidence) :
    review check_fff945b99c09_7 e = .recorded ↔ e.scope check_fff945b99c09_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fff945b99c09_7 e = .yes ∧ e.record check_fff945b99c09_7.action = .yes ∧
      e.follows check_fff945b99c09_7.basis check_fff945b99c09_7.action = .yes :=
  recorded_iff check_fff945b99c09_7 e
example : tests check_fff945b99c09_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十二条（节选）　经常务委员会会议审议的法规草案，由常务委员会法制工作机构根据常务委员会组成人员的审议意见和各方面的意见进行研究，向法制和监察司法委员会提出法规草案修改建议稿。
所据情况和办理记录
-/
def check_905f717b5231_42 : Rule :=
  ⟨"经常务委员会会议审议的法规草案，由常务委员会法制工作机构", .circumstance, "根据常务委员会组成人员的审议意见和各方面的意见", "进行研究，向法制和监察司法委员会提出法规草案修改建议稿"⟩
theorem rule_905f717b5231_42 (e : Evidence) :
    review check_905f717b5231_42 e = .recorded ↔ e.scope check_905f717b5231_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_905f717b5231_42 e = .yes ∧ e.record check_905f717b5231_42.action = .yes ∧
      e.follows check_905f717b5231_42.basis check_905f717b5231_42.action = .yes :=
  recorded_iff check_905f717b5231_42 e
example : tests check_905f717b5231_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第六十条（节选）　地方性法规解释草案经常务委员会会议审议，由法制和监察司法委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_905f717b5231_60 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制和监察司法委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_905f717b5231_60 (e : Evidence) :
    review check_905f717b5231_60 e = .recorded ↔ e.scope check_905f717b5231_60.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_905f717b5231_60 e = .yes ∧ e.record check_905f717b5231_60.action = .yes ∧
      e.follows check_905f717b5231_60.basis check_905f717b5231_60.action = .yes :=
  recorded_iff check_905f717b5231_60 e
example : tests check_905f717b5231_60 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第七十一条（节选）　常务委员会根据立法工作需要建立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_905f717b5231_71 : Rule :=
  ⟨"常务委员会", .circumstance, "根据立法工作需要", "建立基层立法联系点，推动基层立法联系点与人大代表履职活动中心、人大代表联络站等融合建设，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_905f717b5231_71 (e : Evidence) :
    review check_905f717b5231_71 e = .recorded ↔ e.scope check_905f717b5231_71.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_905f717b5231_71 e = .yes ∧ e.record check_905f717b5231_71.action = .yes ∧
      e.follows check_905f717b5231_71.basis check_905f717b5231_71.action = .yes :=
  recorded_iff check_905f717b5231_71 e
example : tests check_905f717b5231_71 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
