import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十条（节选）　列入年度计划的，按照计划进行审议。
明示办理依据和办理记录
-/
def check_c70c2068c099_10 : Rule :=
  ⟨"列入年度计划的，", .standard, "按照计划", "进行审议"⟩
theorem rule_c70c2068c099_10 (e : Evidence) :
    review check_c70c2068c099_10 e = .recorded ↔ e.scope check_c70c2068c099_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c70c2068c099_10 e = .yes ∧ e.record check_c70c2068c099_10.action = .yes ∧
      e.follows check_c70c2068c099_10.basis check_c70c2068c099_10.action = .yes :=
  recorded_iff check_c70c2068c099_10 e
example : tests check_c70c2068c099_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第十八条（节选）　市人民代表大会会议设立秘书处，秘书处由秘书长和副秘书长若干人组成，根据需要设立若干工作组。
所据情况和办理记录
-/
def check_7088bbed4a44_18 : Rule :=
  ⟨"市人民代表大会会议设立秘书处，秘书处由秘书长和副秘书长若干人组成，", .circumstance, "根据需要", "设立若干工作组"⟩
theorem rule_7088bbed4a44_18 (e : Evidence) :
    review check_7088bbed4a44_18 e = .recorded ↔ e.scope check_7088bbed4a44_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7088bbed4a44_18 e = .yes ∧ e.record check_7088bbed4a44_18.action = .yes ∧
      e.follows check_7088bbed4a44_18.basis check_7088bbed4a44_18.action = .yes :=
  recorded_iff check_7088bbed4a44_18 e
example : tests check_7088bbed4a44_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第三十条（节选）　代表建议、批评和意见的办理，按照《海口市人民代表大会代表建议、批评和意见办理规定》执行。
明示办理依据和办理记录
-/
def check_7088bbed4a44_30 : Rule :=
  ⟨"代表建议、批评和意见的办理，", .standard, "按照《海口市人民代表大会代表建议、批评和意见办理规定》", "执行"⟩
theorem rule_7088bbed4a44_30 (e : Evidence) :
    review check_7088bbed4a44_30 e = .recorded ↔ e.scope check_7088bbed4a44_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7088bbed4a44_30 e = .yes ∧ e.record check_7088bbed4a44_30.action = .yes ∧
      e.follows check_7088bbed4a44_30.basis check_7088bbed4a44_30.action = .yes :=
  recorded_iff check_7088bbed4a44_30 e
example : tests check_7088bbed4a44_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第五十一条（节选）　地方性法规解释草案经市人大常委会会议审议，由市人民代表大会法制委员会根据市人大常委会组成人员的审议意见进行统一审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_8857ef91bd5b_51 : Rule :=
  ⟨"地方性法规解释草案经市人大常委会会议审议，由市人民代表大会法制委员会", .circumstance, "根据市人大常委会组成人员的审议意见", "进行统一审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_8857ef91bd5b_51 (e : Evidence) :
    review check_8857ef91bd5b_51 e = .recorded ↔ e.scope check_8857ef91bd5b_51.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8857ef91bd5b_51 e = .yes ∧ e.record check_8857ef91bd5b_51.action = .yes ∧
      e.follows check_8857ef91bd5b_51.basis check_8857ef91bd5b_51.action = .yes :=
  recorded_iff check_8857ef91bd5b_51 e
example : tests check_8857ef91bd5b_51 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
