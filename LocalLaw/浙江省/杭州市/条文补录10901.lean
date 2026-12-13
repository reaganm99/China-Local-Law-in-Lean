import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十四条（节选）　人民调解委员会根据民间纠纷的不同情况和特点，决定实行简易调解或者庭式调解。
所据情况和办理记录
-/
def check_dffff1f9936f_34 : Rule :=
  ⟨"人民调解委员会", .circumstance, "根据民间纠纷的不同情况和特点", "决定实行简易调解或者庭式调解"⟩
theorem rule_dffff1f9936f_34 (e : Evidence) :
    review check_dffff1f9936f_34 e = .recorded ↔ e.scope check_dffff1f9936f_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dffff1f9936f_34 e = .yes ∧ e.record check_dffff1f9936f_34.action = .yes ∧
      e.follows check_dffff1f9936f_34.basis check_dffff1f9936f_34.action = .yes :=
  recorded_iff check_dffff1f9936f_34 e
example : tests check_dffff1f9936f_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第五十一条（节选）　实行企业化管理的事业单位、个体经济组织、民办非企业单位等组织进行工资集体协商和签订、履行、变更、解除工资专项集体合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_e54f0ca5cc62_51 : Rule :=
  ⟨"实行企业化管理的事业单位、个体经济组织、民办非企业单位等组织进行工资集体协商和签订、履行、变更、解除工资专项集体合同，", .standard, "依照本条例", "执行"⟩
theorem rule_e54f0ca5cc62_51 (e : Evidence) :
    review check_e54f0ca5cc62_51 e = .recorded ↔ e.scope check_e54f0ca5cc62_51.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e54f0ca5cc62_51 e = .yes ∧ e.record check_e54f0ca5cc62_51.action = .yes ∧
      e.follows check_e54f0ca5cc62_51.basis check_e54f0ca5cc62_51.action = .yes :=
  recorded_iff check_e54f0ca5cc62_51 e
example : tests check_e54f0ca5cc62_51 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第三十条（节选）　市区的重大建设项目的建设工程设计方案由市建设、城乡规划主管部门共同组织相关部门按照各自法定职责进行审查，具体办法由市人民政府另行制定。
授权范围和办理记录
-/
def check_6e1d1f706004_30 : Rule :=
  ⟨"市区的重大建设项目的建设工程设计方案由市建设、城乡规划主管部门共同组织相关部门", .authorization, "按照各自法定职责", "进行审查，具体办法由市人民政府另行制定"⟩
theorem rule_6e1d1f706004_30 (e : Evidence) :
    review check_6e1d1f706004_30 e = .recorded ↔ e.scope check_6e1d1f706004_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e1d1f706004_30 e = .yes ∧ e.record check_6e1d1f706004_30.action = .yes ∧
      e.follows check_6e1d1f706004_30.basis check_6e1d1f706004_30.action = .yes :=
  recorded_iff check_6e1d1f706004_30 e
example : tests check_6e1d1f706004_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十四条（节选）　实行困难家庭子女、孤儿、残疾儿童学前教育资助制度，具体按照市财政部门、教育部门制定的标准执行。
明示办理依据和办理记录
-/
def check_6414920be96c_34 : Rule :=
  ⟨"实行困难家庭子女、孤儿、残疾儿童学前教育资助制度，具体", .standard, "按照市财政部门、教育部门制定的标准", "执行"⟩
theorem rule_6414920be96c_34 (e : Evidence) :
    review check_6414920be96c_34 e = .recorded ↔ e.scope check_6414920be96c_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6414920be96c_34 e = .yes ∧ e.record check_6414920be96c_34.action = .yes ∧
      e.follows check_6414920be96c_34.basis check_6414920be96c_34.action = .yes :=
  recorded_iff check_6414920be96c_34 e
example : tests check_6414920be96c_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第九条（节选）　居民委员会由主任、副主任和委员共五至九人组成，具体成员人数由当地人民政府的派出机关根据居民委员会的规模和工作需要确定。
所据情况和办理记录
-/
def check_ce621314ae84_9 : Rule :=
  ⟨"居民委员会由主任、副主任和委员共五至九人组成，具体成员人数由当地人民政府的派出机关", .circumstance, "根据居民委员会的规模和工作需要", "确定"⟩
theorem rule_ce621314ae84_9 (e : Evidence) :
    review check_ce621314ae84_9 e = .recorded ↔ e.scope check_ce621314ae84_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce621314ae84_9 e = .yes ∧ e.record check_ce621314ae84_9.action = .yes ∧
      e.follows check_ce621314ae84_9.basis check_ce621314ae84_9.action = .yes :=
  recorded_iff check_ce621314ae84_9 e
example : tests check_ce621314ae84_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第十三条（节选）　政府投资建设的智慧应用项目按照项目申报、预审、预算安排、可行性研究报告审批、实施方案确认、预算调整、建设进度、绩效评估和审计等环节，实施全过程监督管理。
明示办理依据和办理记录
-/
def check_f7d7a0ce10e0_13 : Rule :=
  ⟨"政府投资建设的智慧应用项目", .standard, "按照项目申报、预审、预算安排、可行性研究报告审批、实施方案", "确认、预算调整、建设进度、绩效评估和审计等环节，实施全过程监督管理"⟩
theorem rule_f7d7a0ce10e0_13 (e : Evidence) :
    review check_f7d7a0ce10e0_13 e = .recorded ↔ e.scope check_f7d7a0ce10e0_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f7d7a0ce10e0_13 e = .yes ∧ e.record check_f7d7a0ce10e0_13.action = .yes ∧
      e.follows check_f7d7a0ce10e0_13.basis check_f7d7a0ce10e0_13.action = .yes :=
  recorded_iff check_f7d7a0ce10e0_13 e
example : tests check_f7d7a0ce10e0_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第十七条（节选）　停靠点建设和管理的具体办法由市交通运输主管部门会同市文化广电旅游、体育等部门依照本条例另行制定。
明示办理依据和办理记录
-/
def check_c5fc6d525c75_17 : Rule :=
  ⟨"停靠点建设和管理的具体办法由市交通运输主管部门会同市文化广电旅游、体育等部门", .standard, "依照本条例", "另行制定"⟩
theorem rule_c5fc6d525c75_17 (e : Evidence) :
    review check_c5fc6d525c75_17 e = .recorded ↔ e.scope check_c5fc6d525c75_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c5fc6d525c75_17 e = .yes ∧ e.record check_c5fc6d525c75_17.action = .yes ∧
      e.follows check_c5fc6d525c75_17.basis check_c5fc6d525c75_17.action = .yes :=
  recorded_iff check_c5fc6d525c75_17 e
example : tests check_c5fc6d525c75_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第三条（节选）　市人民代表大会及其常务委员会依照法律规定的权限制定地方性法规。
授权范围和办理记录
-/
def check_5a09125f22fb_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .authorization, "依照法律规定的权限", "制定地方性法规"⟩
theorem rule_5a09125f22fb_3 (e : Evidence) :
    review check_5a09125f22fb_3 e = .recorded ↔ e.scope check_5a09125f22fb_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5a09125f22fb_3 e = .yes ∧ e.record check_5a09125f22fb_3.action = .yes ∧
      e.follows check_5a09125f22fb_3.basis check_5a09125f22fb_3.action = .yes :=
  recorded_iff check_5a09125f22fb_3 e
example : tests check_5a09125f22fb_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
