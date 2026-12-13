import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第三十三条（节选）　前期物业公共服务费由物业买受人按照房屋买卖合同的约定承担，房屋买卖合同未约定的由建设单位承担。
明示办理依据和办理记录
-/
def check_9df7081475d8_33 : Rule :=
  ⟨"前期物业公共服务费由物业买受人", .standard, "按照房屋买卖合同的约定", "承担，房屋买卖合同未约定的由建设单位承担"⟩
theorem rule_9df7081475d8_33 (e : Evidence) :
    review check_9df7081475d8_33 e = .recorded ↔ e.scope check_9df7081475d8_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9df7081475d8_33 e = .yes ∧ e.record check_9df7081475d8_33.action = .yes ∧
      e.follows check_9df7081475d8_33.basis check_9df7081475d8_33.action = .yes :=
  recorded_iff check_9df7081475d8_33 e
example : tests check_9df7081475d8_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第四十六条（节选）　开发区管理机构按照本级人民政府规定的职责做好本区域内的农村公路相关工作。
授权范围和办理记录
-/
def check_0bdce701464a_46 : Rule :=
  ⟨"开发区管理机构", .authorization, "按照本级人民政府规定的职责", "做好本区域内的农村公路相关工作"⟩
theorem rule_0bdce701464a_46 (e : Evidence) :
    review check_0bdce701464a_46 e = .recorded ↔ e.scope check_0bdce701464a_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0bdce701464a_46 e = .yes ∧ e.record check_0bdce701464a_46.action = .yes ∧
      e.follows check_0bdce701464a_46.basis check_0bdce701464a_46.action = .yes :=
  recorded_iff check_0bdce701464a_46 e
example : tests check_0bdce701464a_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第二十条（节选）　对于暂时无法明确责任主体或者责任主体不具备履行责任能力的工业固体废物，由工业固体废物所在地的开发区（园区）、旅游度假区管理机构、乡镇人民政府或者街道办事处根据实际情况具体负责处置，处置费用由责任主体依法承担。
所据情况和办理记录
-/
def check_ba91a7143633_20 : Rule :=
  ⟨"对于暂时无法明确责任主体或者责任主体不具备履行责任能力的工业固体废物，由工业固体废物所在地的开发区（园区）、旅游度假区管理机构、乡镇人民政府或者街道办事处", .circumstance, "根据实际情况", "具体负责处置，处置费用由责任主体依法承担"⟩
theorem rule_ba91a7143633_20 (e : Evidence) :
    review check_ba91a7143633_20 e = .recorded ↔ e.scope check_ba91a7143633_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ba91a7143633_20 e = .yes ∧ e.record check_ba91a7143633_20.action = .yes ∧
      e.follows check_ba91a7143633_20.basis check_ba91a7143633_20.action = .yes :=
  recorded_iff check_ba91a7143633_20 e
example : tests check_ba91a7143633_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第十九条（节选）　信用服务机构按照与社会信用主体的约定，依法采集其市场信用信息。
明示办理依据和办理记录
-/
def check_5079ded6f420_19 : Rule :=
  ⟨"信用服务机构", .standard, "按照与社会信用主体的约定", "依法采集其市场信用信息"⟩
theorem rule_5079ded6f420_19 (e : Evidence) :
    review check_5079ded6f420_19 e = .recorded ↔ e.scope check_5079ded6f420_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5079ded6f420_19 e = .yes ∧ e.record check_5079ded6f420_19.action = .yes ∧
      e.follows check_5079ded6f420_19.basis check_5079ded6f420_19.action = .yes :=
  recorded_iff check_5079ded6f420_19 e
example : tests check_5079ded6f420_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
