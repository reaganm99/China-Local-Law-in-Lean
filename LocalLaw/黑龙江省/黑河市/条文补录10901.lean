import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第五条（节选）　市人民代表大会常务委员会（以下简称常务委员会）根据实际需要，通过聘请立法专家、设立基层立法联系点等措施，深入听取基层群众和有关方面对地方性法规草案以及立法工作的意见。
所据情况和办理记录
-/
def check_d1e809aaf680_5 : Rule :=
  ⟨"市人民代表大会常务委员会（以下简称常务委员会）", .circumstance, "根据实际需要", "通过聘请立法专家、设立基层立法联系点等措施，深入听取基层群众和有关方面对地方性法规草案以及立法工作的意见"⟩
theorem rule_d1e809aaf680_5 (e : Evidence) :
    review check_d1e809aaf680_5 e = .recorded ↔ e.scope check_d1e809aaf680_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d1e809aaf680_5 e = .yes ∧ e.record check_d1e809aaf680_5.action = .yes ∧
      e.follows check_d1e809aaf680_5.basis check_d1e809aaf680_5.action = .yes :=
  recorded_iff check_d1e809aaf680_5 e
example : tests check_d1e809aaf680_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第二十九条（节选）　五大连池风景名胜区自然保护区反餐饮浪费及其监督管理活动，依照本条例执行。
明示办理依据和办理记录
-/
def check_4bab1cb1801d_29 : Rule :=
  ⟨"五大连池风景名胜区自然保护区反餐饮浪费及其监督管理活动，", .standard, "依照本条例", "执行"⟩
theorem rule_4bab1cb1801d_29 (e : Evidence) :
    review check_4bab1cb1801d_29 e = .recorded ↔ e.scope check_4bab1cb1801d_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4bab1cb1801d_29 e = .yes ∧ e.record check_4bab1cb1801d_29.action = .yes ∧
      e.follows check_4bab1cb1801d_29.basis check_4bab1cb1801d_29.action = .yes :=
  recorded_iff check_4bab1cb1801d_29 e
example : tests check_4bab1cb1801d_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第三十二条（节选）　五大连池风景名胜区自然保护区寒区试车产业服务工作，依照本条例执行。
明示办理依据和办理记录
-/
def check_886aef6abb1e_32 : Rule :=
  ⟨"五大连池风景名胜区自然保护区寒区试车产业服务工作，", .standard, "依照本条例", "执行"⟩
theorem rule_886aef6abb1e_32 (e : Evidence) :
    review check_886aef6abb1e_32 e = .recorded ↔ e.scope check_886aef6abb1e_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_886aef6abb1e_32 e = .yes ∧ e.record check_886aef6abb1e_32.action = .yes ∧
      e.follows check_886aef6abb1e_32.basis check_886aef6abb1e_32.action = .yes :=
  recorded_iff check_886aef6abb1e_32 e
example : tests check_886aef6abb1e_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第六十六条（节选）　五大连池风景名胜区自然保护区市容和环境卫生管理依照本条例执行。
明示办理依据和办理记录
-/
def check_0667f4dd3dec_66 : Rule :=
  ⟨"五大连池风景名胜区自然保护区市容和环境卫生管理", .standard, "依照本条例", "执行"⟩
theorem rule_0667f4dd3dec_66 (e : Evidence) :
    review check_0667f4dd3dec_66 e = .recorded ↔ e.scope check_0667f4dd3dec_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0667f4dd3dec_66 e = .yes ∧ e.record check_0667f4dd3dec_66.action = .yes ∧
      e.follows check_0667f4dd3dec_66.basis check_0667f4dd3dec_66.action = .yes :=
  recorded_iff check_0667f4dd3dec_66 e
example : tests check_0667f4dd3dec_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第三十三条（节选）　五大连池风景名胜区自然保护区网格化管理服务以及相关活动，依照本条例执行。
明示办理依据和办理记录
-/
def check_0b076f2f1946_33 : Rule :=
  ⟨"五大连池风景名胜区自然保护区网格化管理服务以及相关活动，", .standard, "依照本条例", "执行"⟩
theorem rule_0b076f2f1946_33 (e : Evidence) :
    review check_0b076f2f1946_33 e = .recorded ↔ e.scope check_0b076f2f1946_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0b076f2f1946_33 e = .yes ∧ e.record check_0b076f2f1946_33.action = .yes ∧
      e.follows check_0b076f2f1946_33.basis check_0b076f2f1946_33.action = .yes :=
  recorded_iff check_0b076f2f1946_33 e
example : tests check_0b076f2f1946_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
