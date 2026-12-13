import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第六十三条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案、立法工作的意见，加强与社会公众的沟通。
所据情况和办理记录
-/
def check_6d9f1df4566d_63 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案、立法工作的意见，加强与社会公众的沟通"⟩
theorem rule_6d9f1df4566d_63 (e : Evidence) :
    review check_6d9f1df4566d_63 e = .recorded ↔ e.scope check_6d9f1df4566d_63.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6d9f1df4566d_63 e = .yes ∧ e.record check_6d9f1df4566d_63.action = .yes ∧
      e.follows check_6d9f1df4566d_63.basis check_6d9f1df4566d_63.action = .yes :=
  recorded_iff check_6d9f1df4566d_63 e
example : tests check_6d9f1df4566d_63 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第六条（节选）　常务委员会根据需要，设立办事机构和工作机构。
所据情况和办理记录
-/
def check_1e6d29cf4ee6_6 : Rule :=
  ⟨"常务委员会", .circumstance, "根据需要", "设立办事机构和工作机构"⟩
theorem rule_1e6d29cf4ee6_6 (e : Evidence) :
    review check_1e6d29cf4ee6_6 e = .recorded ↔ e.scope check_1e6d29cf4ee6_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1e6d29cf4ee6_6 e = .yes ∧ e.record check_1e6d29cf4ee6_6.action = .yes ∧
      e.follows check_1e6d29cf4ee6_6.basis check_1e6d29cf4ee6_6.action = .yes :=
  recorded_iff check_1e6d29cf4ee6_6 e
example : tests check_1e6d29cf4ee6_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十八条（节选）　常务委员会根据工作需要，设立法制工作委员会、预算工作委员会、代表工作委员会等工作机构。
所据情况和办理记录
-/
def check_1e6d29cf4ee6_48 : Rule :=
  ⟨"常务委员会", .circumstance, "根据工作需要", "设立法制工作委员会、预算工作委员会、代表工作委员会等工作机构"⟩
theorem rule_1e6d29cf4ee6_48 (e : Evidence) :
    review check_1e6d29cf4ee6_48 e = .recorded ↔ e.scope check_1e6d29cf4ee6_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1e6d29cf4ee6_48 e = .yes ∧ e.record check_1e6d29cf4ee6_48.action = .yes ∧
      e.follows check_1e6d29cf4ee6_48.basis check_1e6d29cf4ee6_48.action = .yes :=
  recorded_iff check_1e6d29cf4ee6_48 e
example : tests check_1e6d29cf4ee6_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十五条（节选）　常务委员会举行会议前，有关专门委员会根据主任会议的决定，对拟定会议审议的议程进行调查研究，提出报告，印发常务委员会会议。
明示办理依据和办理记录
-/
def check_225dcff0277c_25 : Rule :=
  ⟨"常务委员会举行会议前，有关专门委员会", .standard, "根据主任会议的决定", "对拟定会议审议的议程进行调查研究，提出报告，印发常务委员会会议"⟩
theorem rule_225dcff0277c_25 (e : Evidence) :
    review check_225dcff0277c_25 e = .recorded ↔ e.scope check_225dcff0277c_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_225dcff0277c_25 e = .yes ∧ e.record check_225dcff0277c_25.action = .yes ∧
      e.follows check_225dcff0277c_25.basis check_225dcff0277c_25.action = .yes :=
  recorded_iff check_225dcff0277c_25 e
example : tests check_225dcff0277c_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第十四条（节选）　因行政区划变更、城乡建设或者自然变化等原因，使原地名废弃的，市和旗县区人民政府地名行政主管部门根据地名管理权限公告注销。
授权范围和办理记录
-/
def check_9eac690d36ba_14 : Rule :=
  ⟨"因行政区划变更、城乡建设或者自然变化等原因，使原地名废弃的，市和旗县区人民政府地名行政主管部门", .authorization, "根据地名管理权限", "公告注销"⟩
theorem rule_9eac690d36ba_14 (e : Evidence) :
    review check_9eac690d36ba_14 e = .recorded ↔ e.scope check_9eac690d36ba_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9eac690d36ba_14 e = .yes ∧ e.record check_9eac690d36ba_14.action = .yes ∧
      e.follows check_9eac690d36ba_14.basis check_9eac690d36ba_14.action = .yes :=
  recorded_iff check_9eac690d36ba_14 e
example : tests check_9eac690d36ba_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第五条（节选）　市、区人民政府按照规划组织城市绿化，提高城市绿化覆盖率和绿地质量，严格保护城市绿地，杜绝侵占城市绿地的行为。
明示办理依据和办理记录
-/
def check_e4c762e9c138_5 : Rule :=
  ⟨"市、区人民政府", .standard, "按照规划", "组织城市绿化，提高城市绿化覆盖率和绿地质量，严格保护城市绿地，杜绝侵占城市绿地的行为"⟩
theorem rule_e4c762e9c138_5 (e : Evidence) :
    review check_e4c762e9c138_5 e = .recorded ↔ e.scope check_e4c762e9c138_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e4c762e9c138_5 e = .yes ∧ e.record check_e4c762e9c138_5.action = .yes ∧
      e.follows check_e4c762e9c138_5.basis check_e4c762e9c138_5.action = .yes :=
  recorded_iff check_e4c762e9c138_5 e
example : tests check_e4c762e9c138_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第十二条（节选）　市人民政府绿化行政主管部门按照城市绿地系统规划、控制性详细规划，编制城市绿化建设年度计划，并组织实施。
明示办理依据和办理记录
-/
def check_e4c762e9c138_12 : Rule :=
  ⟨"市人民政府绿化行政主管部门", .standard, "按照城市绿地系统规划、控制性详细规划", "编制城市绿化建设年度计划，并组织实施"⟩
theorem rule_e4c762e9c138_12 (e : Evidence) :
    review check_e4c762e9c138_12 e = .recorded ↔ e.scope check_e4c762e9c138_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e4c762e9c138_12 e = .yes ∧ e.record check_e4c762e9c138_12.action = .yes ∧
      e.follows check_e4c762e9c138_12.basis check_e4c762e9c138_12.action = .yes :=
  recorded_iff check_e4c762e9c138_12 e
example : tests check_e4c762e9c138_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第十八条（节选）　市接诉即办工作管理部门会同有关部门依据相关法律、法规、规章、政策规定和行业标准，确定工单办理时限，并在诉求工单上注明。
明示办理依据和办理记录
-/
def check_31938b23826a_18 : Rule :=
  ⟨"市接诉即办工作管理部门会同有关部门", .standard, "依据相关法律、法规、规章、政策规定和行业标准", "确定工单办理时限，并在诉求工单上注明"⟩
theorem rule_31938b23826a_18 (e : Evidence) :
    review check_31938b23826a_18 e = .recorded ↔ e.scope check_31938b23826a_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_31938b23826a_18 e = .yes ∧ e.record check_31938b23826a_18.action = .yes ∧
      e.follows check_31938b23826a_18.basis check_31938b23826a_18.action = .yes :=
  recorded_iff check_31938b23826a_18 e
example : tests check_31938b23826a_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第三十三条（节选）　呼和浩特市人民政府根据本条例制定实施细则。
明示办理依据和办理记录
-/
def check_6763d18b9d4d_33 : Rule :=
  ⟨"呼和浩特市人民政府", .standard, "根据本条例", "制定实施细则"⟩
theorem rule_6763d18b9d4d_33 (e : Evidence) :
    review check_6763d18b9d4d_33 e = .recorded ↔ e.scope check_6763d18b9d4d_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6763d18b9d4d_33 e = .yes ∧ e.record check_6763d18b9d4d_33.action = .yes ∧
      e.follows check_6763d18b9d4d_33.basis check_6763d18b9d4d_33.action = .yes :=
  recorded_iff check_6763d18b9d4d_33 e
example : tests check_6763d18b9d4d_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十条（节选）　管委会根据市人民政府委托对开发区内建筑市场依法履行监督管理职责，办理工程建设项目审批手续，颁发建筑工程施工许可证。
授权范围和办理记录
-/
def check_0cf026b22bab_20 : Rule :=
  ⟨"管委会", .authorization, "根据市人民政府委托对开发区内建筑市场依法履行监督管理职责", "办理工程建设项目审批手续，颁发建筑工程施工许可证"⟩
theorem rule_0cf026b22bab_20 (e : Evidence) :
    review check_0cf026b22bab_20 e = .recorded ↔ e.scope check_0cf026b22bab_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0cf026b22bab_20 e = .yes ∧ e.record check_0cf026b22bab_20.action = .yes ∧
      e.follows check_0cf026b22bab_20.basis check_0cf026b22bab_20.action = .yes :=
  recorded_iff check_0cf026b22bab_20 e
example : tests check_0cf026b22bab_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
