import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四十九条（节选）　开发区、园区管委会、农林牧渔场、农林牧渔分场依照本条例执行。
明示办理依据和办理记录
-/
def check_9ba7285563b9_49 : Rule :=
  ⟨"开发区、园区管委会、农林牧渔场、农林牧渔分场", .standard, "依照本条例", "执行"⟩
theorem rule_9ba7285563b9_49 (e : Evidence) :
    review check_9ba7285563b9_49 e = .recorded ↔ e.scope check_9ba7285563b9_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9ba7285563b9_49 e = .yes ∧ e.record check_9ba7285563b9_49.action = .yes ∧
      e.follows check_9ba7285563b9_49.basis check_9ba7285563b9_49.action = .yes :=
  recorded_iff check_9ba7285563b9_49 e
example : tests check_9ba7285563b9_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二十八条（节选）　开发区（园区）管委会依照本条例执行。
明示办理依据和办理记录
-/
def check_76077ec60450_28 : Rule :=
  ⟨"开发区（园区）管委会", .standard, "依照本条例", "执行"⟩
theorem rule_76077ec60450_28 (e : Evidence) :
    review check_76077ec60450_28 e = .recorded ↔ e.scope check_76077ec60450_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_76077ec60450_28 e = .yes ∧ e.record check_76077ec60450_28.action = .yes ∧
      e.follows check_76077ec60450_28.basis check_76077ec60450_28.action = .yes :=
  recorded_iff check_76077ec60450_28 e
example : tests check_76077ec60450_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四十八条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_d308f6e77b95_48 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_d308f6e77b95_48 (e : Evidence) :
    review check_d308f6e77b95_48 e = .recorded ↔ e.scope check_d308f6e77b95_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d308f6e77b95_48 e = .yes ∧ e.record check_d308f6e77b95_48.action = .yes ∧
      e.follows check_d308f6e77b95_48.basis check_d308f6e77b95_48.action = .yes :=
  recorded_iff check_d308f6e77b95_48 e
example : tests check_d308f6e77b95_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第三十一条（节选）　市属开发区管理委员会按照市人民政府授权的管理范围，履行本条例规定的大气污染防治责任。
明示办理依据和办理记录
-/
def check_ccb20c851112_31 : Rule :=
  ⟨"市属开发区管理委员会", .standard, "按照市人民政府授权的管理范围", "履行本条例规定的大气污染防治责任"⟩
theorem rule_ccb20c851112_31 (e : Evidence) :
    review check_ccb20c851112_31 e = .recorded ↔ e.scope check_ccb20c851112_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ccb20c851112_31 e = .yes ∧ e.record check_ccb20c851112_31.action = .yes ∧
      e.follows check_ccb20c851112_31.basis check_ccb20c851112_31.action = .yes :=
  recorded_iff check_ccb20c851112_31 e
example : tests check_ccb20c851112_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
