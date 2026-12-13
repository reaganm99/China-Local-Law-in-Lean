import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第三十五条（节选）　农村义务教育阶段校舍建设、维修、改造所需资金，由市、县人民政府共同承担，省人民政府根据预算资金安排和各地区财力状况等情况，给予奖励性补助。
所据情况和办理记录
-/
def check_97cce4475a5f_35 : Rule :=
  ⟨"农村义务教育阶段校舍建设、维修、改造所需资金，由市、县人民政府共同承担，省人民政府", .circumstance, "根据预算资金安排和各地区财力状况等情况", "给予奖励性补助"⟩
theorem rule_97cce4475a5f_35 (e : Evidence) :
    review check_97cce4475a5f_35 e = .recorded ↔ e.scope check_97cce4475a5f_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_97cce4475a5f_35 e = .yes ∧ e.record check_97cce4475a5f_35.action = .yes ∧
      e.follows check_97cce4475a5f_35.basis check_97cce4475a5f_35.action = .yes :=
  recorded_iff check_97cce4475a5f_35 e
example : tests check_97cce4475a5f_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六十二条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_98337048664b_62 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_98337048664b_62 (e : Evidence) :
    review check_98337048664b_62 e = .recorded ↔ e.scope check_98337048664b_62.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_98337048664b_62 e = .yes ∧ e.record check_98337048664b_62.action = .yes ∧
      e.follows check_98337048664b_62.basis check_98337048664b_62.action = .yes :=
  recorded_iff check_98337048664b_62 e
example : tests check_98337048664b_62 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第八十九条（节选）　省人民代表大会常务委员会根据实际需要，设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_98337048664b_89 : Rule :=
  ⟨"省人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_98337048664b_89 (e : Evidence) :
    review check_98337048664b_89 e = .recorded ↔ e.scope check_98337048664b_89.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_98337048664b_89 e = .yes ∧ e.record check_98337048664b_89.action = .yes ∧
      e.follows check_98337048664b_89.basis check_98337048664b_89.action = .yes :=
  recorded_iff check_98337048664b_89 e
example : tests check_98337048664b_89 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第三条（节选）　劳动和社会保障行政部门按照规定设立的经办失业保险业务的机构（以下简称失业保险经办机构）具体承办失业保险工作。
明示办理依据和办理记录
-/
def check_3aadb7c6210c_3 : Rule :=
  ⟨"劳动和社会保障行政部门", .standard, "按照规定", "设立的经办失业保险业务的机构（以下简称失业保险经办机构）具体承办失业保险工作"⟩
theorem rule_3aadb7c6210c_3 (e : Evidence) :
    review check_3aadb7c6210c_3 e = .recorded ↔ e.scope check_3aadb7c6210c_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3aadb7c6210c_3 e = .yes ∧ e.record check_3aadb7c6210c_3.action = .yes ∧
      e.follows check_3aadb7c6210c_3.basis check_3aadb7c6210c_3.action = .yes :=
  recorded_iff check_3aadb7c6210c_3 e
example : tests check_3aadb7c6210c_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第十八条（节选）　失业保险金的标准，按照当地最低工资标准一定比例确定。
明示办理依据和办理记录
-/
def check_3aadb7c6210c_18 : Rule :=
  ⟨"失业保险金的标准，", .standard, "按照当地最低工资标准一定比例", "确定"⟩
theorem rule_3aadb7c6210c_18 (e : Evidence) :
    review check_3aadb7c6210c_18 e = .recorded ↔ e.scope check_3aadb7c6210c_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3aadb7c6210c_18 e = .yes ∧ e.record check_3aadb7c6210c_18.action = .yes ∧
      e.follows check_3aadb7c6210c_18.basis check_3aadb7c6210c_18.action = .yes :=
  recorded_iff check_3aadb7c6210c_18 e
example : tests check_3aadb7c6210c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第二十六条（节选）　市、县人民政府依照省人民政府下达的政府债务限额，提出本级人民政府债务收入使用计划，编制预算调整方案。
明示办理依据和办理记录
-/
def check_1310e570443d_26 : Rule :=
  ⟨"市、县人民政府", .standard, "依照省人民政府下达的政府债务限额", "提出本级人民政府债务收入使用计划，编制预算调整方案"⟩
theorem rule_1310e570443d_26 (e : Evidence) :
    review check_1310e570443d_26 e = .recorded ↔ e.scope check_1310e570443d_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1310e570443d_26 e = .yes ∧ e.record check_1310e570443d_26.action = .yes ∧
      e.follows check_1310e570443d_26.basis check_1310e570443d_26.action = .yes :=
  recorded_iff check_1310e570443d_26 e
example : tests check_1310e570443d_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
