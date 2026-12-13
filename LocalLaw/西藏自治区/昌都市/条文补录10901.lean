import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处、企事业单位、村（居）民委员会，根据工作实际设立爱国卫生组织或配备专（兼）职人员，具体负责本单位的爱国卫生工作。
所据情况和办理记录
-/
def check_3f81fb051c07_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、企事业单位、村（居）民委员会，", .circumstance, "根据工作实际", "设立爱国卫生组织或配备专（兼）职人员，具体负责本单位的爱国卫生工作"⟩
theorem rule_3f81fb051c07_7 (e : Evidence) :
    review check_3f81fb051c07_7 e = .recorded ↔ e.scope check_3f81fb051c07_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3f81fb051c07_7 e = .yes ∧ e.record check_3f81fb051c07_7.action = .yes ∧
      e.follows check_3f81fb051c07_7.basis check_3f81fb051c07_7.action = .yes :=
  recorded_iff check_3f81fb051c07_7 e
example : tests check_3f81fb051c07_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第十六条（节选）　红色资源保护标志的样式由市人民政府文化旅游（文物）主管部门按照相关规定统一制定。
明示办理依据和办理记录
-/
def check_4524668c2df9_16 : Rule :=
  ⟨"红色资源保护标志的样式由市人民政府文化旅游（文物）主管部门", .standard, "按照相关规定", "统一制定"⟩
theorem rule_4524668c2df9_16 (e : Evidence) :
    review check_4524668c2df9_16 e = .recorded ↔ e.scope check_4524668c2df9_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4524668c2df9_16 e = .yes ∧ e.record check_4524668c2df9_16.action = .yes ∧
      e.follows check_4524668c2df9_16.basis check_4524668c2df9_16.action = .yes :=
  recorded_iff check_4524668c2df9_16 e
example : tests check_4524668c2df9_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
