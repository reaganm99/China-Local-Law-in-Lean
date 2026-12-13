import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第二十七条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行统一审议，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_db41dffc243e_27 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行统一审议，提出法规解释草案表决稿"⟩
theorem rule_db41dffc243e_27 (e : Evidence) :
    review check_db41dffc243e_27 e = .recorded ↔ e.scope check_db41dffc243e_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db41dffc243e_27 e = .yes ∧ e.record check_db41dffc243e_27.action = .yes ∧
      e.follows check_db41dffc243e_27.basis check_db41dffc243e_27.action = .yes :=
  recorded_iff check_db41dffc243e_27 e
example : tests check_db41dffc243e_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第二条（节选）　重点管理区由市、县（区）人民政府根据城镇建设状况、人口密度等情况确定、调整，并向社会公布。
所据情况和办理记录
-/
def check_eca105f5abf1_2 : Rule :=
  ⟨"重点管理区由市、县（区）人民政府", .circumstance, "根据城镇建设状况、人口密度等情况", "确定、调整，并向社会公布"⟩
theorem rule_eca105f5abf1_2 (e : Evidence) :
    review check_eca105f5abf1_2 e = .recorded ↔ e.scope check_eca105f5abf1_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eca105f5abf1_2 e = .yes ∧ e.record check_eca105f5abf1_2.action = .yes ∧
      e.follows check_eca105f5abf1_2.basis check_eca105f5abf1_2.action = .yes :=
  recorded_iff check_eca105f5abf1_2 e
example : tests check_eca105f5abf1_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
