import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五条（节选）　按照统筹管理、分级负责的原则，建立权责明确、部门协调、运行高效的自贸试验区管理体制。
明示办理依据和办理记录
-/
def check_42a3bf1a96dd_5 : Rule :=
  ⟨"", .standard, "按照统筹管理、分级负责的原则", "建立权责明确、部门协调、运行高效的自贸试验区管理体制"⟩
theorem rule_42a3bf1a96dd_5 (e : Evidence) :
    review check_42a3bf1a96dd_5 e = .recorded ↔ e.scope check_42a3bf1a96dd_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_42a3bf1a96dd_5 e = .yes ∧ e.record check_42a3bf1a96dd_5.action = .yes ∧
      e.follows check_42a3bf1a96dd_5.basis check_42a3bf1a96dd_5.action = .yes :=
  recorded_iff check_42a3bf1a96dd_5 e
example : tests check_42a3bf1a96dd_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第十二条（节选）　法制委员会根据省人民代表大会各代表团或者常务委员会组成人员、有关专门委员会的审议意见和各方面提出的意见，对地方性法规案进行统一审议，提出审议结果的报告、法规草案修改稿、修改情况的说明和法规草案表决稿等。
所据情况和办理记录
-/
def check_d82efa15a255_12 : Rule :=
  ⟨"法制委员会", .circumstance, "根据省人民代表大会各代表团或者常务委员会组成人员、有关专门委员会的审议意见和各方面提出的意见", "对地方性法规案进行统一审议，提出审议结果的报告、法规草案修改稿、修改情况的说明和法规草案表决稿等"⟩
theorem rule_d82efa15a255_12 (e : Evidence) :
    review check_d82efa15a255_12 e = .recorded ↔ e.scope check_d82efa15a255_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d82efa15a255_12 e = .yes ∧ e.record check_d82efa15a255_12.action = .yes ∧
      e.follows check_d82efa15a255_12.basis check_d82efa15a255_12.action = .yes :=
  recorded_iff check_d82efa15a255_12 e
example : tests check_d82efa15a255_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第六条（节选）　县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下简称有关专工委）依据各自职责，负责有关规范性文件的审查工作。
授权范围和办理记录
-/
def check_062169a98956_6 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下简称有关专工委）", .authorization, "依据各自职责", "负责有关规范性文件的审查工作"⟩
theorem rule_062169a98956_6 (e : Evidence) :
    review check_062169a98956_6 e = .recorded ↔ e.scope check_062169a98956_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_062169a98956_6 e = .yes ∧ e.record check_062169a98956_6.action = .yes ∧
      e.follows check_062169a98956_6.basis check_062169a98956_6.action = .yes :=
  recorded_iff check_062169a98956_6 e
example : tests check_062169a98956_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十五条（节选）　划拨土地使用权实行有偿使用的审批权限，按照本实施办法第二十七条的审批权限执行。
授权范围和办理记录
-/
def check_4631bcea6ac5_35 : Rule :=
  ⟨"划拨土地使用权实行有偿使用的审批权限，", .authorization, "按照本实施办法第二十七条的审批权限", "执行"⟩
theorem rule_4631bcea6ac5_35 (e : Evidence) :
    review check_4631bcea6ac5_35 e = .recorded ↔ e.scope check_4631bcea6ac5_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4631bcea6ac5_35 e = .yes ∧ e.record check_4631bcea6ac5_35.action = .yes ∧
      e.follows check_4631bcea6ac5_35.basis check_4631bcea6ac5_35.action = .yes :=
  recorded_iff check_4631bcea6ac5_35 e
example : tests check_4631bcea6ac5_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第四十六条（节选）　县级以上人民政府住房和城乡建设主管部门会同生态环境主管部门，根据土壤环境质量状况调查结果，确定建设用地用途，实施分类管理。
所据情况和办理记录
-/
def check_b306c911ce54_46 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门会同生态环境主管部门，", .circumstance, "根据土壤环境质量状况调查结果", "确定建设用地用途，实施分类管理"⟩
theorem rule_b306c911ce54_46 (e : Evidence) :
    review check_b306c911ce54_46 e = .recorded ↔ e.scope check_b306c911ce54_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b306c911ce54_46 e = .yes ∧ e.record check_b306c911ce54_46.action = .yes ∧
      e.follows check_b306c911ce54_46.basis check_b306c911ce54_46.action = .yes :=
  recorded_iff check_b306c911ce54_46 e
example : tests check_b306c911ce54_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二十九条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团根据安排，组织开展代表主题活动，推动解决关系人民群众切身利益、社会普遍关注的问题，服务经济社会高质量发展。
明示办理依据和办理记录
-/
def check_8ce4bcdbcd26_29 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .standard, "根据安排", "组织开展代表主题活动，推动解决关系人民群众切身利益、社会普遍关注的问题，服务经济社会高质量发展"⟩
theorem rule_8ce4bcdbcd26_29 (e : Evidence) :
    review check_8ce4bcdbcd26_29 e = .recorded ↔ e.scope check_8ce4bcdbcd26_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8ce4bcdbcd26_29 e = .yes ∧ e.record check_8ce4bcdbcd26_29.action = .yes ∧
      e.follows check_8ce4bcdbcd26_29.basis check_8ce4bcdbcd26_29.action = .yes :=
  recorded_iff check_8ce4bcdbcd26_29 e
example : tests check_8ce4bcdbcd26_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十六条（节选）　县级以上的地方各级人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_8ce4bcdbcd26_36 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_8ce4bcdbcd26_36 (e : Evidence) :
    review check_8ce4bcdbcd26_36 e = .recorded ↔ e.scope check_8ce4bcdbcd26_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8ce4bcdbcd26_36 e = .yes ∧ e.record check_8ce4bcdbcd26_36.action = .yes ∧
      e.follows check_8ce4bcdbcd26_36.basis check_8ce4bcdbcd26_36.action = .yes :=
  recorded_iff check_8ce4bcdbcd26_36 e
example : tests check_8ce4bcdbcd26_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第五条（节选）　常务委员会工作机构、办事机构根据常务委员会或者主任会议的决定，承办监督工作的具体事项。
明示办理依据和办理记录
-/
def check_7398f4c8ec8c_5 : Rule :=
  ⟨"常务委员会工作机构、办事机构", .standard, "根据常务委员会或者主任会议的决定", "承办监督工作的具体事项"⟩
theorem rule_7398f4c8ec8c_5 (e : Evidence) :
    review check_7398f4c8ec8c_5 e = .recorded ↔ e.scope check_7398f4c8ec8c_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7398f4c8ec8c_5 e = .yes ∧ e.record check_7398f4c8ec8c_5.action = .yes ∧
      e.follows check_7398f4c8ec8c_5.basis check_7398f4c8ec8c_5.action = .yes :=
  recorded_iff check_7398f4c8ec8c_5 e
example : tests check_7398f4c8ec8c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第六条（节选）　县级以上人民政府有关部门在本级人民政府的领导下，按照防洪责任制的分工，负责有关的防汛抗洪工作。
授权范围和办理记录
-/
def check_b04108c9d107_6 : Rule :=
  ⟨"县级以上人民政府有关部门在本级人民政府的领导下，", .authorization, "按照防洪责任制的分工", "负责有关的防汛抗洪工作"⟩
theorem rule_b04108c9d107_6 (e : Evidence) :
    review check_b04108c9d107_6 e = .recorded ↔ e.scope check_b04108c9d107_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b04108c9d107_6 e = .yes ∧ e.record check_b04108c9d107_6.action = .yes ∧
      e.follows check_b04108c9d107_6.basis check_b04108c9d107_6.action = .yes :=
  recorded_iff check_b04108c9d107_6 e
example : tests check_b04108c9d107_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第四十八条（节选）　发挥行业组织在建筑业诚信体系建设中的作用，鼓励行业组织按照诚信建设的基本要求，建立行业自律规范及企业信用等级评价制度，对建筑市场相关主体的信用等级进行评价，推进行业诚信建设。
明示办理依据和办理记录
-/
def check_6f4ef5f0be3e_48 : Rule :=
  ⟨"发挥行业组织在建筑业诚信体系建设中的作用，鼓励行业组织", .standard, "按照诚信建设的基本要求", "建立行业自律规范及企业信用等级评价制度，对建筑市场相关主体的信用等级进行评价，推进行业诚信建设"⟩
theorem rule_6f4ef5f0be3e_48 (e : Evidence) :
    review check_6f4ef5f0be3e_48 e = .recorded ↔ e.scope check_6f4ef5f0be3e_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6f4ef5f0be3e_48 e = .yes ∧ e.record check_6f4ef5f0be3e_48.action = .yes ∧
      e.follows check_6f4ef5f0be3e_48.basis check_6f4ef5f0be3e_48.action = .yes :=
  recorded_iff check_6f4ef5f0be3e_48 e
example : tests check_6f4ef5f0be3e_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第三十二条（节选）　企业购置用于建筑节能专用设备的投资额，依法按照一定比例实行税额抵免。
明示办理依据和办理记录
-/
def check_eb0208c26ead_32 : Rule :=
  ⟨"企业购置用于建筑节能专用设备的投资额，依法", .standard, "按照一定比例", "实行税额抵免"⟩
theorem rule_eb0208c26ead_32 (e : Evidence) :
    review check_eb0208c26ead_32 e = .recorded ↔ e.scope check_eb0208c26ead_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb0208c26ead_32 e = .yes ∧ e.record check_eb0208c26ead_32.action = .yes ∧
      e.follows check_eb0208c26ead_32.basis check_eb0208c26ead_32.action = .yes :=
  recorded_iff check_eb0208c26ead_32 e
example : tests check_eb0208c26ead_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第五条（节选）　县级以上人民政府有关部门按照职责，共同做好气候资源保护和利用相关工作。
授权范围和办理记录
-/
def check_abc73e5515db_5 : Rule :=
  ⟨"县级以上人民政府有关部门", .authorization, "按照职责", "共同做好气候资源保护和利用相关工作"⟩
theorem rule_abc73e5515db_5 (e : Evidence) :
    review check_abc73e5515db_5 e = .recorded ↔ e.scope check_abc73e5515db_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_abc73e5515db_5 e = .yes ∧ e.record check_abc73e5515db_5.action = .yes ∧
      e.follows check_abc73e5515db_5.basis check_abc73e5515db_5.action = .yes :=
  recorded_iff check_abc73e5515db_5 e
example : tests check_abc73e5515db_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第七条（节选）　省人民政府生态环境主管部门会同发展改革、水行政等有关部门，根据国家流域水生态环境保护规划和本地实际情况，编制本省行政区域内跨县（市、区）江河、湖泊的流域水生态环境保护规划，报省人民政府批准，并报国务院生态环境主管部门备案。
所据情况和办理记录
-/
def check_11584eabb1f8_7 : Rule :=
  ⟨"省人民政府生态环境主管部门会同发展改革、水行政等有关部门，", .circumstance, "根据国家流域水生态环境保护规划和本地实际情况", "编制本省行政区域内跨县（市、区）江河、湖泊的流域水生态环境保护规划，报省人民政府批准，并报国务院生态环境主管部门备案"⟩
theorem rule_11584eabb1f8_7 (e : Evidence) :
    review check_11584eabb1f8_7 e = .recorded ↔ e.scope check_11584eabb1f8_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_11584eabb1f8_7 e = .yes ∧ e.record check_11584eabb1f8_7.action = .yes ∧
      e.follows check_11584eabb1f8_7.basis check_11584eabb1f8_7.action = .yes :=
  recorded_iff check_11584eabb1f8_7 e
example : tests check_11584eabb1f8_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第九条（节选）　县级以上人民政府测绘行政主管部门会同本级人民政府其他有关部门根据上级人民政府的基础测绘规划和本地实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准和上一级测绘行政主管部门备案后组织实施，并接受上级测绘行政主管部门的监督管理。
所据情况和办理记录
-/
def check_ee0d4604dfa3_9 : Rule :=
  ⟨"县级以上人民政府测绘行政主管部门会同本级人民政府其他有关部门", .circumstance, "根据上级人民政府的基础测绘规划和本地实际情况", "组织编制本行政区域的基础测绘规划，报本级人民政府批准和上一级测绘行政主管部门备案后组织实施，并接受上级测绘行政主管部门的监督管理"⟩
theorem rule_ee0d4604dfa3_9 (e : Evidence) :
    review check_ee0d4604dfa3_9 e = .recorded ↔ e.scope check_ee0d4604dfa3_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ee0d4604dfa3_9 e = .yes ∧ e.record check_ee0d4604dfa3_9.action = .yes ∧
      e.follows check_ee0d4604dfa3_9.basis check_ee0d4604dfa3_9.action = .yes :=
  recorded_iff check_ee0d4604dfa3_9 e
example : tests check_ee0d4604dfa3_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第十七条（节选）　科协所属学会根据国家机关、企业事业单位的委托，依法组织开展科技咨询、科技项目评估、成果鉴定、损失鉴定、参与技术标准制定等事务。
授权范围和办理记录
-/
def check_bdaaecb9f166_17 : Rule :=
  ⟨"科协所属学会", .authorization, "根据国家机关、企业事业单位的委托", "依法组织开展科技咨询、科技项目评估、成果鉴定、损失鉴定、参与技术标准制定等事务"⟩
theorem rule_bdaaecb9f166_17 (e : Evidence) :
    review check_bdaaecb9f166_17 e = .recorded ↔ e.scope check_bdaaecb9f166_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bdaaecb9f166_17 e = .yes ∧ e.record check_bdaaecb9f166_17.action = .yes ∧
      e.follows check_bdaaecb9f166_17.basis check_bdaaecb9f166_17.action = .yes :=
  recorded_iff check_bdaaecb9f166_17 e
example : tests check_bdaaecb9f166_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第四十七条（节选）　用人单位分支机构经法定代表人书面授权，与本单位职工就劳动关系有关事项进行集体协商和订立、履行、变更、解除或者终止集体合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_a22c73038ed0_47 : Rule :=
  ⟨"用人单位分支机构经法定代表人书面授权，与本单位职工就劳动关系有关事项进行集体协商和订立、履行、变更、解除或者终止集体合同，", .standard, "依照本条例", "执行"⟩
theorem rule_a22c73038ed0_47 (e : Evidence) :
    review check_a22c73038ed0_47 e = .recorded ↔ e.scope check_a22c73038ed0_47.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a22c73038ed0_47 e = .yes ∧ e.record check_a22c73038ed0_47.action = .yes ∧
      e.follows check_a22c73038ed0_47.basis check_a22c73038ed0_47.action = .yes :=
  recorded_iff check_a22c73038ed0_47 e
example : tests check_a22c73038ed0_47 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第二十二条（节选）　县级以上人民政府文化主管部门根据专家评审委员会的审议意见和公示结果，拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化主管部门备案。
所据情况和办理记录
-/
def check_2bdfbe7f95fd_22 : Rule :=
  ⟨"县级以上人民政府文化主管部门", .circumstance, "根据专家评审委员会的审议意见和公示结果", "拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化主管部门备案"⟩
theorem rule_2bdfbe7f95fd_22 (e : Evidence) :
    review check_2bdfbe7f95fd_22 e = .recorded ↔ e.scope check_2bdfbe7f95fd_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2bdfbe7f95fd_22 e = .yes ∧ e.record check_2bdfbe7f95fd_22.action = .yes ∧
      e.follows check_2bdfbe7f95fd_22.basis check_2bdfbe7f95fd_22.action = .yes :=
  recorded_iff check_2bdfbe7f95fd_22 e
example : tests check_2bdfbe7f95fd_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
