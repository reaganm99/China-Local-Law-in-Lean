import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第三十条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行统一审议，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_22728c35aecf_30 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行统一审议，提出法规解释草案表决稿"⟩
theorem rule_22728c35aecf_30 (e : Evidence) :
    review check_22728c35aecf_30 e = .recorded ↔ e.scope check_22728c35aecf_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_22728c35aecf_30 e = .yes ∧ e.record check_22728c35aecf_30.action = .yes ∧
      e.follows check_22728c35aecf_30.basis check_22728c35aecf_30.action = .yes :=
  recorded_iff check_22728c35aecf_30 e
example : tests check_22728c35aecf_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第二条（节选）　限制养犬区由市、县（区）人民政府根据城镇建设状况、人口密度等情况确定、调整，并向社会公布。
所据情况和办理记录
-/
def check_1697c28ebab5_2 : Rule :=
  ⟨"限制养犬区由市、县（区）人民政府", .circumstance, "根据城镇建设状况、人口密度等情况", "确定、调整，并向社会公布"⟩
theorem rule_1697c28ebab5_2 (e : Evidence) :
    review check_1697c28ebab5_2 e = .recorded ↔ e.scope check_1697c28ebab5_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1697c28ebab5_2 e = .yes ∧ e.record check_1697c28ebab5_2.action = .yes ∧
      e.follows check_1697c28ebab5_2.basis check_1697c28ebab5_2.action = .yes :=
  recorded_iff check_1697c28ebab5_2 e
example : tests check_1697c28ebab5_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十七条（节选）　民宿客房规模依照旅游民宿国家标准及有关要求执行，单幢建筑的客房数量一般不超过14间（套）。
明示办理依据和办理记录
-/
def check_2b9aee0fd7bf_17 : Rule :=
  ⟨"民宿客房规模", .standard, "依照旅游民宿国家标准及有关要求", "执行，单幢建筑的客房数量一般不超过14间（套）"⟩
theorem rule_2b9aee0fd7bf_17 (e : Evidence) :
    review check_2b9aee0fd7bf_17 e = .recorded ↔ e.scope check_2b9aee0fd7bf_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b9aee0fd7bf_17 e = .yes ∧ e.record check_2b9aee0fd7bf_17.action = .yes ∧
      e.follows check_2b9aee0fd7bf_17.basis check_2b9aee0fd7bf_17.action = .yes :=
  recorded_iff check_2b9aee0fd7bf_17 e
example : tests check_2b9aee0fd7bf_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
