import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第四十一条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_3b295c1678ae_41 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_3b295c1678ae_41 (e : Evidence) :
    review check_3b295c1678ae_41 e = .recorded ↔ e.scope check_3b295c1678ae_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3b295c1678ae_41 e = .yes ∧ e.record check_3b295c1678ae_41.action = .yes ∧
      e.follows check_3b295c1678ae_41.basis check_3b295c1678ae_41.action = .yes :=
  recorded_iff check_3b295c1678ae_41 e
example : tests check_3b295c1678ae_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第六条（节选）　市、县（市、区）人民政府发展和改革、财政、自然资源、生态环境、交通运输、水务、林业和草原、审计、市场监督管理、气象等部门和机构，按照各自职责负责海绵城市建设管理相关工作。
授权范围和办理记录
-/
def check_472b7fc01d59_6 : Rule :=
  ⟨"市、县（市、区）人民政府发展和改革、财政、自然资源、生态环境、交通运输、水务、林业和草原、审计、市场监督管理、气象等部门和机构，", .authorization, "按照各自职责", "负责海绵城市建设管理相关工作"⟩
theorem rule_472b7fc01d59_6 (e : Evidence) :
    review check_472b7fc01d59_6 e = .recorded ↔ e.scope check_472b7fc01d59_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_472b7fc01d59_6 e = .yes ∧ e.record check_472b7fc01d59_6.action = .yes ∧
      e.follows check_472b7fc01d59_6.basis check_472b7fc01d59_6.action = .yes :=
  recorded_iff check_472b7fc01d59_6 e
example : tests check_472b7fc01d59_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第二十三条（节选）　市发展和改革主管部门根据住宅性质和当地实际情况制定物业服务项目收费标准政府指导价，每两年公布一次。
所据情况和办理记录
-/
def check_a9ee6ca36ba4_23 : Rule :=
  ⟨"市发展和改革主管部门", .circumstance, "根据住宅性质和当地实际情况", "制定物业服务项目收费标准政府指导价，每两年公布一次"⟩
theorem rule_a9ee6ca36ba4_23 (e : Evidence) :
    review check_a9ee6ca36ba4_23 e = .recorded ↔ e.scope check_a9ee6ca36ba4_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a9ee6ca36ba4_23 e = .yes ∧ e.record check_a9ee6ca36ba4_23.action = .yes ∧
      e.follows check_a9ee6ca36ba4_23.basis check_a9ee6ca36ba4_23.action = .yes :=
  recorded_iff check_a9ee6ca36ba4_23 e
example : tests check_a9ee6ca36ba4_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
