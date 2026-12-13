import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第五十三条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出解释草案表决稿。
所据情况和办理记录
-/
def check_0250b44c6cf1_53 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议，提出解释草案表决稿"⟩
theorem rule_0250b44c6cf1_53 (e : Evidence) :
    review check_0250b44c6cf1_53 e = .recorded ↔ e.scope check_0250b44c6cf1_53.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0250b44c6cf1_53 e = .yes ∧ e.record check_0250b44c6cf1_53.action = .yes ∧
      e.follows check_0250b44c6cf1_53.basis check_0250b44c6cf1_53.action = .yes :=
  recorded_iff check_0250b44c6cf1_53 e
example : tests check_0250b44c6cf1_53 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十五条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案、立法工作的意见。
所据情况和办理记录
-/
def check_0250b44c6cf1_65 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案、立法工作的意见"⟩
theorem rule_0250b44c6cf1_65 (e : Evidence) :
    review check_0250b44c6cf1_65 e = .recorded ↔ e.scope check_0250b44c6cf1_65.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0250b44c6cf1_65 e = .yes ∧ e.record check_0250b44c6cf1_65.action = .yes ∧
      e.follows check_0250b44c6cf1_65.basis check_0250b44c6cf1_65.action = .yes :=
  recorded_iff check_0250b44c6cf1_65 e
example : tests check_0250b44c6cf1_65 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第十五条（节选）　镇人民政府根据镇总体规划的要求，组织编制镇的控制性详细规划，报市、旗县人民政府审批。
明示办理依据和办理记录
-/
def check_4e29d5ce8ad7_15 : Rule :=
  ⟨"镇人民政府", .standard, "根据镇总体规划的要求", "组织编制镇的控制性详细规划，报市、旗县人民政府审批"⟩
theorem rule_4e29d5ce8ad7_15 (e : Evidence) :
    review check_4e29d5ce8ad7_15 e = .recorded ↔ e.scope check_4e29d5ce8ad7_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4e29d5ce8ad7_15 e = .yes ∧ e.record check_4e29d5ce8ad7_15.action = .yes ∧
      e.follows check_4e29d5ce8ad7_15.basis check_4e29d5ce8ad7_15.action = .yes :=
  recorded_iff check_4e29d5ce8ad7_15 e
example : tests check_4e29d5ce8ad7_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第八条（节选）　市、旗县级人民政府城市园林绿化主管部门，依据国土空间总体规划、详细规划、城市绿地系统规划划定绿线，并报同级人民政府批准，向社会公布。
明示办理依据和办理记录
-/
def check_3b4c1bf9b062_8 : Rule :=
  ⟨"市、旗县级人民政府城市园林绿化主管部门，", .standard, "依据国土空间总体规划、详细规划、城市绿地系统规划", "划定绿线，并报同级人民政府批准，向社会公布"⟩
theorem rule_3b4c1bf9b062_8 (e : Evidence) :
    review check_3b4c1bf9b062_8 e = .recorded ↔ e.scope check_3b4c1bf9b062_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3b4c1bf9b062_8 e = .yes ∧ e.record check_3b4c1bf9b062_8.action = .yes ∧
      e.follows check_3b4c1bf9b062_8.basis check_3b4c1bf9b062_8.action = .yes :=
  recorded_iff check_3b4c1bf9b062_8 e
example : tests check_3b4c1bf9b062_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
