import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第二十八条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的意见进行统一审议，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_abeffa6fad7c_28 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行统一审议，提出法规解释草案表决稿"⟩
theorem rule_abeffa6fad7c_28 (e : Evidence) :
    review check_abeffa6fad7c_28 e = .recorded ↔ e.scope check_abeffa6fad7c_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_abeffa6fad7c_28 e = .yes ∧ e.record check_abeffa6fad7c_28.action = .yes ∧
      e.follows check_abeffa6fad7c_28.basis check_abeffa6fad7c_28.action = .yes :=
  recorded_iff check_abeffa6fad7c_28 e
example : tests check_abeffa6fad7c_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第三条（节选）　重点管理区由市、县（市、区）人民政府根据城镇发展情况进行确定、调整，并向社会公布。
所据情况和办理记录
-/
def check_0785eb40962d_3 : Rule :=
  ⟨"重点管理区由市、县（市、区）人民政府", .circumstance, "根据城镇发展情况", "进行确定、调整，并向社会公布"⟩
theorem rule_0785eb40962d_3 (e : Evidence) :
    review check_0785eb40962d_3 e = .recorded ↔ e.scope check_0785eb40962d_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0785eb40962d_3 e = .yes ∧ e.record check_0785eb40962d_3.action = .yes ∧
      e.follows check_0785eb40962d_3.basis check_0785eb40962d_3.action = .yes :=
  recorded_iff check_0785eb40962d_3 e
example : tests check_0785eb40962d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第三条（节选）　风景区、风景协调区的范围依据省人民政府批准的《敬亭山风景名胜区总体规划》划定，并设立界标，向社会公布。
明示办理依据和办理记录
-/
def check_44669932dc69_3 : Rule :=
  ⟨"风景区、风景协调区的范围", .standard, "依据省人民政府批准的《敬亭山风景名胜区总体规划》", "划定，并设立界标，向社会公布"⟩
theorem rule_44669932dc69_3 (e : Evidence) :
    review check_44669932dc69_3 e = .recorded ↔ e.scope check_44669932dc69_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_44669932dc69_3 e = .yes ∧ e.record check_44669932dc69_3.action = .yes ∧
      e.follows check_44669932dc69_3.basis check_44669932dc69_3.action = .yes :=
  recorded_iff check_44669932dc69_3 e
example : tests check_44669932dc69_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
