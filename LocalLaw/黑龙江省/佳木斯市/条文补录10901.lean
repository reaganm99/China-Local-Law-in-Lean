import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十二条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众、有关方面对地方性法规草案以及立法工作的意见。
所据情况和办理记录
-/
def check_90be3d8a3bbb_12 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众、有关方面对地方性法规草案以及立法工作的意见"⟩
theorem rule_90be3d8a3bbb_12 (e : Evidence) :
    review check_90be3d8a3bbb_12 e = .recorded ↔ e.scope check_90be3d8a3bbb_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_90be3d8a3bbb_12 e = .yes ∧ e.record check_90be3d8a3bbb_12.action = .yes ∧
      e.follows check_90be3d8a3bbb_12.basis check_90be3d8a3bbb_12.action = .yes :=
  recorded_iff check_90be3d8a3bbb_12 e
example : tests check_90be3d8a3bbb_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第七十四条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_90be3d8a3bbb_74 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_90be3d8a3bbb_74 (e : Evidence) :
    review check_90be3d8a3bbb_74 e = .recorded ↔ e.scope check_90be3d8a3bbb_74.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_90be3d8a3bbb_74 e = .yes ∧ e.record check_90be3d8a3bbb_74.action = .yes ∧
      e.follows check_90be3d8a3bbb_74.basis check_90be3d8a3bbb_74.action = .yes :=
  recorded_iff check_90be3d8a3bbb_74 e
example : tests check_90be3d8a3bbb_74 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第十一条（节选）　市、县（市）城市绿化行政主管部门按照城市绿地系统规划编制城市绿地建设年度计划并组织实施。
明示办理依据和办理记录
-/
def check_ef3f9f89286a_11 : Rule :=
  ⟨"市、县（市）城市绿化行政主管部门", .standard, "按照城市绿地系统规划", "编制城市绿地建设年度计划并组织实施"⟩
theorem rule_ef3f9f89286a_11 (e : Evidence) :
    review check_ef3f9f89286a_11 e = .recorded ↔ e.scope check_ef3f9f89286a_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ef3f9f89286a_11 e = .yes ∧ e.record check_ef3f9f89286a_11.action = .yes ∧
      e.follows check_ef3f9f89286a_11.basis check_ef3f9f89286a_11.action = .yes :=
  recorded_iff check_ef3f9f89286a_11 e
example : tests check_ef3f9f89286a_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第十三条（节选）　业主在物业管理中的权利、义务，依照法律、法规规定以及管理规约、物业服务合同约定确定。
明示办理依据和办理记录
-/
def check_1e496df3e292_13 : Rule :=
  ⟨"业主在物业管理中的权利、义务，", .standard, "依照法律、法规规定以及管理规约、物业服务合同约定", "确定"⟩
theorem rule_1e496df3e292_13 (e : Evidence) :
    review check_1e496df3e292_13 e = .recorded ↔ e.scope check_1e496df3e292_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1e496df3e292_13 e = .yes ∧ e.record check_1e496df3e292_13.action = .yes ∧
      e.follows check_1e496df3e292_13.basis check_1e496df3e292_13.action = .yes :=
  recorded_iff check_1e496df3e292_13 e
example : tests check_1e496df3e292_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
