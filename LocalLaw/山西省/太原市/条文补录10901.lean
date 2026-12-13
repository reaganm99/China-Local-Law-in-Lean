import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第五条（节选）　住房公积金按照住房公积金管理委员会决策、住房公积金管理中心运作、银行专户存储、财政监督的原则进行管理。
明示办理依据和办理记录
-/
def check_9910a0d76cfa_5 : Rule :=
  ⟨"住房公积金", .standard, "按照住房公积金管理委员会决策、住房公积金管理中心运作、银行专户存储、财政监督的原则", "进行管理"⟩
theorem rule_9910a0d76cfa_5 (e : Evidence) :
    review check_9910a0d76cfa_5 e = .recorded ↔ e.scope check_9910a0d76cfa_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9910a0d76cfa_5 e = .yes ∧ e.record check_9910a0d76cfa_5.action = .yes ∧
      e.follows check_9910a0d76cfa_5.basis check_9910a0d76cfa_5.action = .yes :=
  recorded_iff check_9910a0d76cfa_5 e
example : tests check_9910a0d76cfa_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十九条（节选）　城乡社区综合服务设施的供暖、水电、燃气等费用按照当地居民使用价格标准收取。
明示办理依据和办理记录
-/
def check_d8e921adfebe_49 : Rule :=
  ⟨"城乡社区综合服务设施的供暖、水电、燃气等费用", .standard, "按照当地居民使用价格标准", "收取"⟩
theorem rule_d8e921adfebe_49 (e : Evidence) :
    review check_d8e921adfebe_49 e = .recorded ↔ e.scope check_d8e921adfebe_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d8e921adfebe_49 e = .yes ∧ e.record check_d8e921adfebe_49.action = .yes ∧
      e.follows check_d8e921adfebe_49.basis check_d8e921adfebe_49.action = .yes :=
  recorded_iff check_d8e921adfebe_49 e
example : tests check_d8e921adfebe_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第五十四条（节选）　开发区（园区）管理委员会按照本条例关于县（市、区）人民政府及其有关部门管理职责的规定，负责做好各自管理范围内的残疾人工作。
明示办理依据和办理记录
-/
def check_5adcd3d18e69_54 : Rule :=
  ⟨"开发区（园区）管理委员会", .standard, "按照本条例关于县（市、区）人民政府及其有关部门管理职责的规定", "负责做好各自管理范围内的残疾人工作"⟩
theorem rule_5adcd3d18e69_54 (e : Evidence) :
    review check_5adcd3d18e69_54 e = .recorded ↔ e.scope check_5adcd3d18e69_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5adcd3d18e69_54 e = .yes ∧ e.record check_5adcd3d18e69_54.action = .yes ∧
      e.follows check_5adcd3d18e69_54.basis check_5adcd3d18e69_54.action = .yes :=
  recorded_iff check_5adcd3d18e69_54 e
example : tests check_5adcd3d18e69_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第二十七条（节选）　建设单位依照法律、法规规定的程序通过招投标的方式选聘物业服务企业签订前期物业服务合同。
明示办理依据和办理记录
-/
def check_a9475638fdb3_27 : Rule :=
  ⟨"建设单位", .standard, "依照法律、法规规定的程序", "通过招投标的方式选聘物业服务企业签订前期物业服务合同"⟩
theorem rule_a9475638fdb3_27 (e : Evidence) :
    review check_a9475638fdb3_27 e = .recorded ↔ e.scope check_a9475638fdb3_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a9475638fdb3_27 e = .yes ∧ e.record check_a9475638fdb3_27.action = .yes ∧
      e.follows check_a9475638fdb3_27.basis check_a9475638fdb3_27.action = .yes :=
  recorded_iff check_a9475638fdb3_27 e
example : tests check_a9475638fdb3_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第二十七条（节选）　专项资金由市科技行政管理部门按照国家规定的方式进行管理，接受市财政部门的监督。
明示办理依据和办理记录
-/
def check_4bca7d91571b_27 : Rule :=
  ⟨"专项资金由市科技行政管理部门", .standard, "按照国家规定的方式", "进行管理，接受市财政部门的监督"⟩
theorem rule_4bca7d91571b_27 (e : Evidence) :
    review check_4bca7d91571b_27 e = .recorded ↔ e.scope check_4bca7d91571b_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4bca7d91571b_27 e = .yes ∧ e.record check_4bca7d91571b_27.action = .yes ∧
      e.follows check_4bca7d91571b_27.basis check_4bca7d91571b_27.action = .yes :=
  recorded_iff check_4bca7d91571b_27 e
example : tests check_4bca7d91571b_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第七十五条（节选）　市人民代表大会常务委员会根据工作需要，设立基层立法联系点，深入听取基层群众和有关方面对法律、法规草案和地方立法工作的意见和建议。
所据情况和办理记录
-/
def check_ed9f88aacf0d_75 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据工作需要", "设立基层立法联系点，深入听取基层群众和有关方面对法律、法规草案和地方立法工作的意见和建议"⟩
theorem rule_ed9f88aacf0d_75 (e : Evidence) :
    review check_ed9f88aacf0d_75 e = .recorded ↔ e.scope check_ed9f88aacf0d_75.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ed9f88aacf0d_75 e = .yes ∧ e.record check_ed9f88aacf0d_75.action = .yes ∧
      e.follows check_ed9f88aacf0d_75.basis check_ed9f88aacf0d_75.action = .yes :=
  recorded_iff check_ed9f88aacf0d_75 e
example : tests check_ed9f88aacf0d_75 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
