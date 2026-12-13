import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第三条（节选）　市人民代表大会及其常务委员会依照法律规定的权限制定地方性法规。
授权范围和办理记录
-/
def check_d830d133f043_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .authorization, "依照法律规定的权限", "制定地方性法规"⟩
theorem rule_d830d133f043_3 (e : Evidence) :
    review check_d830d133f043_3 e = .recorded ↔ e.scope check_d830d133f043_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d830d133f043_3 e = .yes ∧ e.record check_d830d133f043_3.action = .yes ∧
      e.follows check_d830d133f043_3.basis check_d830d133f043_3.action = .yes :=
  recorded_iff check_d830d133f043_3 e
example : tests check_d830d133f043_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第十八条（节选）　古树名木的保护和管理依照有关法律、法规和《浙江省古树名木保护办法》执行。
明示办理依据和办理记录
-/
def check_18d95c5a4659_18 : Rule :=
  ⟨"古树名木的保护和管理", .standard, "依照有关法律、法规和《浙江省古树名木保护办法》", "执行"⟩
theorem rule_18d95c5a4659_18 (e : Evidence) :
    review check_18d95c5a4659_18 e = .recorded ↔ e.scope check_18d95c5a4659_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_18d95c5a4659_18 e = .yes ∧ e.record check_18d95c5a4659_18.action = .yes ∧
      e.follows check_18d95c5a4659_18.basis check_18d95c5a4659_18.action = .yes :=
  recorded_iff check_18d95c5a4659_18 e
example : tests check_18d95c5a4659_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第二十二条（节选）　市、县（市、区）人民政府根据本行政区域内电梯安全工作的实际需要，建立电梯重大修理、改造、更新经费筹集机制。
所据情况和办理记录
-/
def check_3bfcc3faa787_22 : Rule :=
  ⟨"市、县（市、区）人民政府", .circumstance, "根据本行政区域内电梯安全工作的实际需要", "建立电梯重大修理、改造、更新经费筹集机制"⟩
theorem rule_3bfcc3faa787_22 (e : Evidence) :
    review check_3bfcc3faa787_22 e = .recorded ↔ e.scope check_3bfcc3faa787_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3bfcc3faa787_22 e = .yes ∧ e.record check_3bfcc3faa787_22.action = .yes ∧
      e.follows check_3bfcc3faa787_22.basis check_3bfcc3faa787_22.action = .yes :=
  recorded_iff check_3bfcc3faa787_22 e
example : tests check_3bfcc3faa787_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
