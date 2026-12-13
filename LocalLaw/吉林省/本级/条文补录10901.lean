import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第三十八条（节选）　专门委员会根据工作需要设立相应的处、室作为办事机构，在专门委员会领导下工作。
所据情况和办理记录
-/
def check_3f7a809d3a08_38 : Rule :=
  ⟨"专门委员会", .circumstance, "根据工作需要", "设立相应的处、室作为办事机构，在专门委员会领导下工作"⟩
theorem rule_3f7a809d3a08_38 (e : Evidence) :
    review check_3f7a809d3a08_38 e = .recorded ↔ e.scope check_3f7a809d3a08_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3f7a809d3a08_38 e = .yes ∧ e.record check_3f7a809d3a08_38.action = .yes ∧
      e.follows check_3f7a809d3a08_38.basis check_3f7a809d3a08_38.action = .yes :=
  recorded_iff check_3f7a809d3a08_38 e
example : tests check_3f7a809d3a08_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十条（节选）　常务委员会举行会议时，召开全体会议、分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_f38deb8c9401_10 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议、分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_f38deb8c9401_10 (e : Evidence) :
    review check_f38deb8c9401_10 e = .recorded ↔ e.scope check_f38deb8c9401_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f38deb8c9401_10 e = .yes ∧ e.record check_f38deb8c9401_10.action = .yes ∧
      e.follows check_f38deb8c9401_10.basis check_f38deb8c9401_10.action = .yes :=
  recorded_iff check_f38deb8c9401_10 e
example : tests check_f38deb8c9401_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十三条（节选）　因城镇发展需要将公路改为城镇道路时，由交通运输主管部门和市政主管部门提出意见后，按照公路规划和国土空间规划的审批程序审批。
明示办理依据和办理记录
-/
def check_7a7bb120f123_23 : Rule :=
  ⟨"因城镇发展需要将公路改为城镇道路时，由交通运输主管部门和市政主管部门提出意见后，", .standard, "按照公路规划和国土空间规划的审批程序", "审批"⟩
theorem rule_7a7bb120f123_23 (e : Evidence) :
    review check_7a7bb120f123_23 e = .recorded ↔ e.scope check_7a7bb120f123_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7a7bb120f123_23 e = .yes ∧ e.record check_7a7bb120f123_23.action = .yes ∧
      e.follows check_7a7bb120f123_23.basis check_7a7bb120f123_23.action = .yes :=
  recorded_iff check_7a7bb120f123_23 e
example : tests check_7a7bb120f123_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第二条（节选）　国家机关、事业单位、社会团体和与其建立劳动关系的劳动者，订立、履行、变更、解除或者终止劳动合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_3d8c3a79e706_2 : Rule :=
  ⟨"国家机关、事业单位、社会团体和与其建立劳动关系的劳动者，订立、履行、变更、解除或者终止劳动合同，", .standard, "依照本条例", "执行"⟩
theorem rule_3d8c3a79e706_2 (e : Evidence) :
    review check_3d8c3a79e706_2 e = .recorded ↔ e.scope check_3d8c3a79e706_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3d8c3a79e706_2 e = .yes ∧ e.record check_3d8c3a79e706_2.action = .yes ∧
      e.follows check_3d8c3a79e706_2.basis check_3d8c3a79e706_2.action = .yes :=
  recorded_iff check_3d8c3a79e706_2 e
example : tests check_3d8c3a79e706_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第五条（节选）　县级以上人大专门委员会和常委会其他工作机构（以下称相关专工委）依据各自职责，负责规范性文件审查工作。
授权范围和办理记录
-/
def check_cb0b626188a9_5 : Rule :=
  ⟨"县级以上人大专门委员会和常委会其他工作机构（以下称相关专工委）", .authorization, "依据各自职责", "负责规范性文件审查工作"⟩
theorem rule_cb0b626188a9_5 (e : Evidence) :
    review check_cb0b626188a9_5 e = .recorded ↔ e.scope check_cb0b626188a9_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cb0b626188a9_5 e = .yes ∧ e.record check_cb0b626188a9_5.action = .yes ∧
      e.follows check_cb0b626188a9_5.basis check_cb0b626188a9_5.action = .yes :=
  recorded_iff check_cb0b626188a9_5 e
example : tests check_cb0b626188a9_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五十四条（节选）　省人民政府或者省人民政府自然资源主管部门根据授权，对市（州）、县（市）人民政府耕地保护情况、土地节约集约利用情况、国土空间规划编制和实施情况、国家有关土地管理重大决策落实情况、土地管理法律、法规执行情况、其他土地利用和土地管理等情况实施督察。
授权范围和办理记录
-/
def check_818527fe48c0_54 : Rule :=
  ⟨"省人民政府或者省人民政府自然资源主管部门", .authorization, "根据授权", "对市（州）、县（市）人民政府耕地保护情况、土地节约集约利用情况、国土空间规划编制和实施情况、国家有关土地管理重大决策落实情况、土地管理法律、法规执行情况、其他土地利用和土地管理等情况实施督察"⟩
theorem rule_818527fe48c0_54 (e : Evidence) :
    review check_818527fe48c0_54 e = .recorded ↔ e.scope check_818527fe48c0_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_818527fe48c0_54 e = .yes ∧ e.record check_818527fe48c0_54.action = .yes ∧
      e.follows check_818527fe48c0_54.basis check_818527fe48c0_54.action = .yes :=
  recorded_iff check_818527fe48c0_54 e
example : tests check_818527fe48c0_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第六十一条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_cd18224d19e5_61 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_cd18224d19e5_61 (e : Evidence) :
    review check_cd18224d19e5_61 e = .recorded ↔ e.scope check_cd18224d19e5_61.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cd18224d19e5_61 e = .yes ∧ e.record check_cd18224d19e5_61.action = .yes ∧
      e.follows check_cd18224d19e5_61.basis check_cd18224d19e5_61.action = .yes :=
  recorded_iff check_cd18224d19e5_61 e
example : tests check_cd18224d19e5_61 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八十四条（节选）　常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_cd18224d19e5_84 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_cd18224d19e5_84 (e : Evidence) :
    review check_cd18224d19e5_84 e = .recorded ↔ e.scope check_cd18224d19e5_84.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cd18224d19e5_84 e = .yes ∧ e.record check_cd18224d19e5_84.action = .yes ∧
      e.follows check_cd18224d19e5_84.basis check_cd18224d19e5_84.action = .yes :=
  recorded_iff check_cd18224d19e5_84 e
example : tests check_cd18224d19e5_84 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八十七条（节选）　省人民代表大会常务委员会批准民族自治地方自治条例和单行条例程序，依照《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》执行。
明示办理依据和办理记录
-/
def check_cd18224d19e5_87 : Rule :=
  ⟨"省人民代表大会常务委员会批准民族自治地方自治条例和单行条例程序，", .standard, "依照《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》", "执行"⟩
theorem rule_cd18224d19e5_87 (e : Evidence) :
    review check_cd18224d19e5_87 e = .recorded ↔ e.scope check_cd18224d19e5_87.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cd18224d19e5_87 e = .yes ∧ e.record check_cd18224d19e5_87.action = .yes ∧
      e.follows check_cd18224d19e5_87.basis check_cd18224d19e5_87.action = .yes :=
  recorded_iff check_cd18224d19e5_87 e
example : tests check_cd18224d19e5_87 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第四十三条（节选）　连接地方铁路的专用铁路和铁路专用线依照本条例进行管理。
明示办理依据和办理记录
-/
def check_3e23d8a78fae_43 : Rule :=
  ⟨"连接地方铁路的专用铁路和铁路专用线", .standard, "依照本条例", "进行管理"⟩
theorem rule_3e23d8a78fae_43 (e : Evidence) :
    review check_3e23d8a78fae_43 e = .recorded ↔ e.scope check_3e23d8a78fae_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3e23d8a78fae_43 e = .yes ∧ e.record check_3e23d8a78fae_43.action = .yes ∧
      e.follows check_3e23d8a78fae_43.basis check_3e23d8a78fae_43.action = .yes :=
  recorded_iff check_3e23d8a78fae_43 e
example : tests check_3e23d8a78fae_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十七条（节选）　县级以上地方各级人民代表大会代表根据本级人民代表大会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_1ff4c66268bc_17 : Rule :=
  ⟨"县级以上地方各级人民代表大会代表", .standard, "根据本级人民代表大会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_1ff4c66268bc_17 (e : Evidence) :
    review check_1ff4c66268bc_17 e = .recorded ↔ e.scope check_1ff4c66268bc_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1ff4c66268bc_17 e = .yes ∧ e.record check_1ff4c66268bc_17.action = .yes ∧
      e.follows check_1ff4c66268bc_17.basis check_1ff4c66268bc_17.action = .yes :=
  recorded_iff check_1ff4c66268bc_17 e
example : tests check_1ff4c66268bc_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十五条（节选）　县级以上地方各级人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_1ff4c66268bc_35 : Rule :=
  ⟨"县级以上地方各级人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_1ff4c66268bc_35 (e : Evidence) :
    review check_1ff4c66268bc_35 e = .recorded ↔ e.scope check_1ff4c66268bc_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1ff4c66268bc_35 e = .yes ∧ e.record check_1ff4c66268bc_35.action = .yes ∧
      e.follows check_1ff4c66268bc_35.basis check_1ff4c66268bc_35.action = .yes :=
  recorded_iff check_1ff4c66268bc_35 e
example : tests check_1ff4c66268bc_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第五条（节选）　县级以上人民政府农业、林业、畜牧、特产、农机、水利等行政管理部门（以下统称农业技术推广行政管理部门），在同级人民政府的领导下，按照各自职责，负责本行政区域内有关的农业技术推广工作。
授权范围和办理记录
-/
def check_d713a09afa9a_5 : Rule :=
  ⟨"县级以上人民政府农业、林业、畜牧、特产、农机、水利等行政管理部门（以下统称农业技术推广行政管理部门），在同级人民政府的领导下，", .authorization, "按照各自职责", "负责本行政区域内有关的农业技术推广工作"⟩
theorem rule_d713a09afa9a_5 (e : Evidence) :
    review check_d713a09afa9a_5 e = .recorded ↔ e.scope check_d713a09afa9a_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d713a09afa9a_5 e = .yes ∧ e.record check_d713a09afa9a_5.action = .yes ∧
      e.follows check_d713a09afa9a_5.basis check_d713a09afa9a_5.action = .yes :=
  recorded_iff check_d713a09afa9a_5 e
example : tests check_d713a09afa9a_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二条（节选）　本省各级人民代表大会常务委员会依据宪法、法律和本办法，行使监督职权。
明示办理依据和办理记录
-/
def check_8c311be551e7_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", .standard, "依据宪法、法律和本办法", "行使监督职权"⟩
theorem rule_8c311be551e7_2 (e : Evidence) :
    review check_8c311be551e7_2 e = .recorded ↔ e.scope check_8c311be551e7_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8c311be551e7_2 e = .yes ∧ e.record check_8c311be551e7_2.action = .yes ∧
      e.follows check_8c311be551e7_2.basis check_8c311be551e7_2.action = .yes :=
  recorded_iff check_8c311be551e7_2 e
example : tests check_8c311be551e7_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第五条（节选）　县级以上人民政府有关部门按照职责分工，负责本行政区域内水资源开发、利用、节约和保护的有关工作。
授权范围和办理记录
-/
def check_417957edae3a_5 : Rule :=
  ⟨"县级以上人民政府有关部门", .authorization, "按照职责分工", "负责本行政区域内水资源开发、利用、节约和保护的有关工作"⟩
theorem rule_417957edae3a_5 (e : Evidence) :
    review check_417957edae3a_5 e = .recorded ↔ e.scope check_417957edae3a_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_417957edae3a_5 e = .yes ∧ e.record check_417957edae3a_5.action = .yes ∧
      e.follows check_417957edae3a_5.basis check_417957edae3a_5.action = .yes :=
  recorded_iff check_417957edae3a_5 e
example : tests check_417957edae3a_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十条（节选）　保护站根据保护局授权，具体负责协调、指导、监督本辖区自然资源和环境的保护治理工作。
授权范围和办理记录
-/
def check_bed2be018281_10 : Rule :=
  ⟨"保护站", .authorization, "根据保护局授权", "具体负责协调、指导、监督本辖区自然资源和环境的保护治理工作"⟩
theorem rule_bed2be018281_10 (e : Evidence) :
    review check_bed2be018281_10 e = .recorded ↔ e.scope check_bed2be018281_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bed2be018281_10 e = .yes ∧ e.record check_bed2be018281_10.action = .yes ∧
      e.follows check_bed2be018281_10.basis check_bed2be018281_10.action = .yes :=
  recorded_iff check_bed2be018281_10 e
example : tests check_bed2be018281_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第九条（节选）　省人民政府林业和草原主管部门根据需要建立林木种质资源库、林木种质资源保护区、林木种质资源保护地，明确林木种质资源保护的种类和保护范围并予以公告。
所据情况和办理记录
-/
def check_5ef15016643f_9 : Rule :=
  ⟨"省人民政府林业和草原主管部门", .circumstance, "根据需要", "建立林木种质资源库、林木种质资源保护区、林木种质资源保护地，明确林木种质资源保护的种类和保护范围并予以公告"⟩
theorem rule_5ef15016643f_9 (e : Evidence) :
    review check_5ef15016643f_9 e = .recorded ↔ e.scope check_5ef15016643f_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5ef15016643f_9 e = .yes ∧ e.record check_5ef15016643f_9.action = .yes ∧
      e.follows check_5ef15016643f_9.basis check_5ef15016643f_9.action = .yes :=
  recorded_iff check_5ef15016643f_9 e
example : tests check_5ef15016643f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第六条（节选）　县级以上人民政府有关部门按照职责分工管理本行政区域内本部门、本行业的标准化工作。
授权范围和办理记录
-/
def check_ba6f621dd53e_6 : Rule :=
  ⟨"县级以上人民政府有关部门", .authorization, "按照职责分工", "管理本行政区域内本部门、本行业的标准化工作"⟩
theorem rule_ba6f621dd53e_6 (e : Evidence) :
    review check_ba6f621dd53e_6 e = .recorded ↔ e.scope check_ba6f621dd53e_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ba6f621dd53e_6 e = .yes ∧ e.record check_ba6f621dd53e_6.action = .yes ∧
      e.follows check_ba6f621dd53e_6.basis check_ba6f621dd53e_6.action = .yes :=
  recorded_iff check_ba6f621dd53e_6 e
example : tests check_ba6f621dd53e_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第四条（节选）　本省县级以上行政区域设立总河长，根据需要设立副总河长。
所据情况和办理记录
-/
def check_9a0e18412545_4 : Rule :=
  ⟨"本省县级以上行政区域设立总河长，", .circumstance, "根据需要", "设立副总河长"⟩
theorem rule_9a0e18412545_4 (e : Evidence) :
    review check_9a0e18412545_4 e = .recorded ↔ e.scope check_9a0e18412545_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9a0e18412545_4 e = .yes ∧ e.record check_9a0e18412545_4.action = .yes ∧
      e.follows check_9a0e18412545_4.basis check_9a0e18412545_4.action = .yes :=
  recorded_iff check_9a0e18412545_4 e
example : tests check_9a0e18412545_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第十九条（节选）　县级以上人民政府地质矿产主管部门是采矿登记管理机关，按照国家和省规定的权限，实行分级依法审批和颁发采矿许可证。
授权范围和办理记录
-/
def check_14d6367da2ce_19 : Rule :=
  ⟨"县级以上人民政府地质矿产主管部门是采矿登记管理机关，", .authorization, "按照国家和省规定的权限", "实行分级依法审批和颁发采矿许可证"⟩
theorem rule_14d6367da2ce_19 (e : Evidence) :
    review check_14d6367da2ce_19 e = .recorded ↔ e.scope check_14d6367da2ce_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_14d6367da2ce_19 e = .yes ∧ e.record check_14d6367da2ce_19.action = .yes ∧
      e.follows check_14d6367da2ce_19.basis check_14d6367da2ce_19.action = .yes :=
  recorded_iff check_14d6367da2ce_19 e
example : tests check_14d6367da2ce_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第十六条（节选）　县级以上人民政府地质矿产主管部门在接到采矿权人提交的闭坑报告后，按照大型矿山在六个月内、中型矿山在三个月内、小型矿山在一个月内的时限，组织有关部门对闭坑报告进行审查和现场检查验收。
明示办理依据和办理记录
-/
def check_60f8bc77ca1d_16 : Rule :=
  ⟨"县级以上人民政府地质矿产主管部门在接到采矿权人提交的闭坑报告后，", .standard, "按照大型矿山在六个月内、中型矿山在三个月内、小型矿山在一个月内的时限", "组织有关部门对闭坑报告进行审查和现场检查验收"⟩
theorem rule_60f8bc77ca1d_16 (e : Evidence) :
    review check_60f8bc77ca1d_16 e = .recorded ↔ e.scope check_60f8bc77ca1d_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_60f8bc77ca1d_16 e = .yes ∧ e.record check_60f8bc77ca1d_16.action = .yes ∧
      e.follows check_60f8bc77ca1d_16.basis check_60f8bc77ca1d_16.action = .yes :=
  recorded_iff check_60f8bc77ca1d_16 e
example : tests check_60f8bc77ca1d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十一条（节选）　县级以上人民政府粮食和储备主管部门依照法定职责，对粮食经营者从事粮食收购、储存、运输活动和政策性粮食的购销活动，以及执行国家粮食流通统计制度的情况进行监督检查。
授权范围和办理记录
-/
def check_48e77c1b2f4f_41 : Rule :=
  ⟨"县级以上人民政府粮食和储备主管部门", .authorization, "依照法定职责", "对粮食经营者从事粮食收购、储存、运输活动和政策性粮食的购销活动，以及执行国家粮食流通统计制度的情况进行监督检查"⟩
theorem rule_48e77c1b2f4f_41 (e : Evidence) :
    review check_48e77c1b2f4f_41 e = .recorded ↔ e.scope check_48e77c1b2f4f_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_48e77c1b2f4f_41 e = .yes ∧ e.record check_48e77c1b2f4f_41.action = .yes ∧
      e.follows check_48e77c1b2f4f_41.basis check_48e77c1b2f4f_41.action = .yes :=
  recorded_iff check_48e77c1b2f4f_41 e
example : tests check_48e77c1b2f4f_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第二十条（节选）　直接从江河、湖泊或者地下取用水资源的，按照批准的取水许可和取水计划执行。
明示办理依据和办理记录
-/
def check_79cf5b887d7a_20 : Rule :=
  ⟨"直接从江河、湖泊或者地下取用水资源的，", .standard, "按照批准的取水许可和取水计划", "执行"⟩
theorem rule_79cf5b887d7a_20 (e : Evidence) :
    review check_79cf5b887d7a_20 e = .recorded ↔ e.scope check_79cf5b887d7a_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_79cf5b887d7a_20 e = .yes ∧ e.record check_79cf5b887d7a_20.action = .yes ∧
      e.follows check_79cf5b887d7a_20.basis check_79cf5b887d7a_20.action = .yes :=
  recorded_iff check_79cf5b887d7a_20 e
example : tests check_79cf5b887d7a_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第十四条（节选）　省发展改革部门会同省工业和信息化、省质量技术监督等部门按照国家要求，及时公布淘汰的用能产品、设备和生产工艺目录。
明示办理依据和办理记录
-/
def check_208942c30fe6_14 : Rule :=
  ⟨"省发展改革部门会同省工业和信息化、省质量技术监督等部门", .standard, "按照国家要求", "及时公布淘汰的用能产品、设备和生产工艺目录"⟩
theorem rule_208942c30fe6_14 (e : Evidence) :
    review check_208942c30fe6_14 e = .recorded ↔ e.scope check_208942c30fe6_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_208942c30fe6_14 e = .yes ∧ e.record check_208942c30fe6_14.action = .yes ∧
      e.follows check_208942c30fe6_14.basis check_208942c30fe6_14.action = .yes :=
  recorded_iff check_208942c30fe6_14 e
example : tests check_208942c30fe6_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第五条（节选）　行政执法部门中承担监督职能的机构依照法定职责，负责本系统行政执法监督的具体工作。
授权范围和办理记录
-/
def check_bf93147cfd79_5 : Rule :=
  ⟨"行政执法部门中承担监督职能的机构", .authorization, "依照法定职责", "负责本系统行政执法监督的具体工作"⟩
theorem rule_bf93147cfd79_5 (e : Evidence) :
    review check_bf93147cfd79_5 e = .recorded ↔ e.scope check_bf93147cfd79_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bf93147cfd79_5 e = .yes ∧ e.record check_bf93147cfd79_5.action = .yes ∧
      e.follows check_bf93147cfd79_5.basis check_bf93147cfd79_5.action = .yes :=
  recorded_iff check_bf93147cfd79_5 e
example : tests check_bf93147cfd79_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四十四条（节选）　预算部门会同财政部门，按照审查意见的要求，及时调整和完善部门预算草案，并在规定时限内向本级人民代表大会财政经济委员会、常务委员会有关工作机构反馈研究处理情况。
明示办理依据和办理记录
-/
def check_18f635aab24a_44 : Rule :=
  ⟨"预算部门会同财政部门，", .standard, "按照审查意见的要求", "及时调整和完善部门预算草案，并在规定时限内向本级人民代表大会财政经济委员会、常务委员会有关工作机构反馈研究处理情况"⟩
theorem rule_18f635aab24a_44 (e : Evidence) :
    review check_18f635aab24a_44 e = .recorded ↔ e.scope check_18f635aab24a_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_18f635aab24a_44 e = .yes ∧ e.record check_18f635aab24a_44.action = .yes ∧
      e.follows check_18f635aab24a_44.basis check_18f635aab24a_44.action = .yes :=
  recorded_iff check_18f635aab24a_44 e
example : tests check_18f635aab24a_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四十八条（节选）　预算部门会同财政部门，按照审查意见要求，及时调整和完善部门决算草案，并在规定时限内向本级人民代表大会财政经济委员会、常务委员会有关工作机构反馈研究处理情况。
明示办理依据和办理记录
-/
def check_18f635aab24a_48 : Rule :=
  ⟨"预算部门会同财政部门，", .standard, "按照审查意见要求", "及时调整和完善部门决算草案，并在规定时限内向本级人民代表大会财政经济委员会、常务委员会有关工作机构反馈研究处理情况"⟩
theorem rule_18f635aab24a_48 (e : Evidence) :
    review check_18f635aab24a_48 e = .recorded ↔ e.scope check_18f635aab24a_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_18f635aab24a_48 e = .yes ∧ e.record check_18f635aab24a_48.action = .yes ∧
      e.follows check_18f635aab24a_48.basis check_18f635aab24a_48.action = .yes :=
  recorded_iff check_18f635aab24a_48 e
example : tests check_18f635aab24a_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
