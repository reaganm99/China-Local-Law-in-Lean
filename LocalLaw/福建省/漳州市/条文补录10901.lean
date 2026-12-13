import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十九条（节选）　市人民政府根据本规定制定实施细则。
明示办理依据和办理记录
-/
def check_9d8a6119fcd8_19 : Rule :=
  ⟨"市人民政府", .standard, "根据本规定", "制定实施细则"⟩
theorem rule_9d8a6119fcd8_19 (e : Evidence) :
    review check_9d8a6119fcd8_19 e = .recorded ↔ e.scope check_9d8a6119fcd8_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9d8a6119fcd8_19 e = .yes ∧ e.record check_9d8a6119fcd8_19.action = .yes ∧
      e.follows check_9d8a6119fcd8_19.basis check_9d8a6119fcd8_19.action = .yes :=
  recorded_iff check_9d8a6119fcd8_19 e
example : tests check_9d8a6119fcd8_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文节选
第十三条（节选）　市人民政府根据本规定制定实施细则。
明示办理依据和办理记录
-/
def check_f3eb0da1cca9_13 : Rule :=
  ⟨"市人民政府", .standard, "根据本规定", "制定实施细则"⟩
theorem rule_f3eb0da1cca9_13 (e : Evidence) :
    review check_f3eb0da1cca9_13 e = .recorded ↔ e.scope check_f3eb0da1cca9_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f3eb0da1cca9_13 e = .yes ∧ e.record check_f3eb0da1cca9_13.action = .yes ∧
      e.follows check_f3eb0da1cca9_13.basis check_f3eb0da1cca9_13.action = .yes :=
  recorded_iff check_f3eb0da1cca9_13 e
example : tests check_f3eb0da1cca9_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第二十五条（节选）　市人民政府根据本规定制定实施细则。
明示办理依据和办理记录
-/
def check_f69eb893d04a_25 : Rule :=
  ⟨"市人民政府", .standard, "根据本规定", "制定实施细则"⟩
theorem rule_f69eb893d04a_25 (e : Evidence) :
    review check_f69eb893d04a_25 e = .recorded ↔ e.scope check_f69eb893d04a_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f69eb893d04a_25 e = .yes ∧ e.record check_f69eb893d04a_25.action = .yes ∧
      e.follows check_f69eb893d04a_25.basis check_f69eb893d04a_25.action = .yes :=
  recorded_iff check_f69eb893d04a_25 e
example : tests check_f69eb893d04a_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第三十七条（节选）　市人民政府根据本办法制定实施细则。
明示办理依据和办理记录
-/
def check_06ea1a0f2454_37 : Rule :=
  ⟨"市人民政府", .standard, "根据本办法", "制定实施细则"⟩
theorem rule_06ea1a0f2454_37 (e : Evidence) :
    review check_06ea1a0f2454_37 e = .recorded ↔ e.scope check_06ea1a0f2454_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_06ea1a0f2454_37 e = .yes ∧ e.record check_06ea1a0f2454_37.action = .yes ∧
      e.follows check_06ea1a0f2454_37.basis check_06ea1a0f2454_37.action = .yes :=
  recorded_iff check_06ea1a0f2454_37 e
example : tests check_06ea1a0f2454_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第二十一条（节选）　市人民政府根据本条例制定实施细则。
明示办理依据和办理记录
-/
def check_04c9c217521d_21 : Rule :=
  ⟨"市人民政府", .standard, "根据本条例", "制定实施细则"⟩
theorem rule_04c9c217521d_21 (e : Evidence) :
    review check_04c9c217521d_21 e = .recorded ↔ e.scope check_04c9c217521d_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_04c9c217521d_21 e = .yes ∧ e.record check_04c9c217521d_21.action = .yes ∧
      e.follows check_04c9c217521d_21.basis check_04c9c217521d_21.action = .yes :=
  recorded_iff check_04c9c217521d_21 e
example : tests check_04c9c217521d_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第三十七条（节选）　市人民政府根据本办法制定实施细则。
明示办理依据和办理记录
-/
def check_cbaa54626751_37 : Rule :=
  ⟨"市人民政府", .standard, "根据本办法", "制定实施细则"⟩
theorem rule_cbaa54626751_37 (e : Evidence) :
    review check_cbaa54626751_37 e = .recorded ↔ e.scope check_cbaa54626751_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cbaa54626751_37 e = .yes ∧ e.record check_cbaa54626751_37.action = .yes ∧
      e.follows check_cbaa54626751_37.basis check_cbaa54626751_37.action = .yes :=
  recorded_iff check_cbaa54626751_37 e
example : tests check_cbaa54626751_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第二十四条（节选）　市人民政府根据本办法制定实施细则。
明示办理依据和办理记录
-/
def check_2b80cc9487a2_24 : Rule :=
  ⟨"市人民政府", .standard, "根据本办法", "制定实施细则"⟩
theorem rule_2b80cc9487a2_24 (e : Evidence) :
    review check_2b80cc9487a2_24 e = .recorded ↔ e.scope check_2b80cc9487a2_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b80cc9487a2_24 e = .yes ∧ e.record check_2b80cc9487a2_24.action = .yes ∧
      e.follows check_2b80cc9487a2_24.basis check_2b80cc9487a2_24.action = .yes :=
  recorded_iff check_2b80cc9487a2_24 e
example : tests check_2b80cc9487a2_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
