import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十六条（节选）　常务委员会根据省人民检察院检察长的建议，决定撤换下级人民检察院检察长、副检察长和检察委员会委员的职务。
所据情况和办理记录
-/
def check_8e9e37f1adf5_36 : Rule :=
  ⟨"常务委员会", .circumstance, "根据省人民检察院检察长的建议", "决定撤换下级人民检察院检察长、副检察长和检察委员会委员的职务"⟩
theorem rule_8e9e37f1adf5_36 (e : Evidence) :
    review check_8e9e37f1adf5_36 e = .recorded ↔ e.scope check_8e9e37f1adf5_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8e9e37f1adf5_36 e = .yes ∧ e.record check_8e9e37f1adf5_36.action = .yes ∧
      e.follows check_8e9e37f1adf5_36.basis check_8e9e37f1adf5_36.action = .yes :=
  recorded_iff check_8e9e37f1adf5_36 e
example : tests check_8e9e37f1adf5_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第十四条（节选）　常务委员会举行会议时，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_b7c33371cae0_14 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_b7c33371cae0_14 (e : Evidence) :
    review check_b7c33371cae0_14 e = .recorded ↔ e.scope check_b7c33371cae0_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b7c33371cae0_14 e = .yes ∧ e.record check_b7c33371cae0_14.action = .yes ∧
      e.follows check_b7c33371cae0_14.basis check_b7c33371cae0_14.action = .yes :=
  recorded_iff check_b7c33371cae0_14 e
example : tests check_b7c33371cae0_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十一条（节选）　法规案的提出和审议，依照《山西省地方立法条例》执行。
明示办理依据和办理记录
-/
def check_0e2a86c0d302_31 : Rule :=
  ⟨"法规案的提出和审议，", .standard, "依照《山西省地方立法条例》", "执行"⟩
theorem rule_0e2a86c0d302_31 (e : Evidence) :
    review check_0e2a86c0d302_31 e = .recorded ↔ e.scope check_0e2a86c0d302_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0e2a86c0d302_31 e = .yes ∧ e.record check_0e2a86c0d302_31.action = .yes ∧
      e.follows check_0e2a86c0d302_31.basis check_0e2a86c0d302_31.action = .yes :=
  recorded_iff check_0e2a86c0d302_31 e
example : tests check_0e2a86c0d302_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第二十条（节选）　省主管农业机械化工作的部门会同省财政、发展和改革等部门，根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整。
明示办理依据和办理记录
-/
def check_b56e1dea9421_20 : Rule :=
  ⟨"省主管农业机械化工作的部门会同省财政、发展和改革等部门，", .standard, "根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则", "确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整"⟩
theorem rule_b56e1dea9421_20 (e : Evidence) :
    review check_b56e1dea9421_20 e = .recorded ↔ e.scope check_b56e1dea9421_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b56e1dea9421_20 e = .yes ∧ e.record check_b56e1dea9421_20.action = .yes ∧
      e.follows check_b56e1dea9421_20.basis check_b56e1dea9421_20.action = .yes :=
  recorded_iff check_b56e1dea9421_20 e
example : tests check_b56e1dea9421_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第二条（节选）　本省行政区域内的国家机关、事业单位、社会团体和与其建立劳动关系的劳动者，订立、履行、变更、解除或者终止劳动合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_7eb5d47f2ead_2 : Rule :=
  ⟨"本省行政区域内的国家机关、事业单位、社会团体和与其建立劳动关系的劳动者，订立、履行、变更、解除或者终止劳动合同，", .standard, "依照本条例", "执行"⟩
theorem rule_7eb5d47f2ead_2 (e : Evidence) :
    review check_7eb5d47f2ead_2 e = .recorded ↔ e.scope check_7eb5d47f2ead_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7eb5d47f2ead_2 e = .yes ∧ e.record check_7eb5d47f2ead_2.action = .yes ∧
      e.follows check_7eb5d47f2ead_2.basis check_7eb5d47f2ead_2.action = .yes :=
  recorded_iff check_7eb5d47f2ead_2 e
example : tests check_7eb5d47f2ead_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第十条（节选）　县级以上人民代表大会专门委员会、常委会其他工作机构（以下统称相关委员会），依据各自职责，负责对有关规范性文件开展同步审查等工作。
授权范围和办理记录
-/
def check_53cb005f1437_10 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常委会其他工作机构（以下统称相关委员会），", .authorization, "依据各自职责", "负责对有关规范性文件开展同步审查等工作"⟩
theorem rule_53cb005f1437_10 (e : Evidence) :
    review check_53cb005f1437_10 e = .recorded ↔ e.scope check_53cb005f1437_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_53cb005f1437_10 e = .yes ∧ e.record check_53cb005f1437_10.action = .yes ∧
      e.follows check_53cb005f1437_10.basis check_53cb005f1437_10.action = .yes :=
  recorded_iff check_53cb005f1437_10 e
example : tests check_53cb005f1437_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第七十五条（节选）　设区的市的人民代表大会及其常务委员会修改、废止法规，按照本章规定的程序报请批准。
明示办理依据和办理记录
-/
def check_5801dd930fe3_75 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会修改、废止法规，", .standard, "按照本章规定的程序", "报请批准"⟩
theorem rule_5801dd930fe3_75 (e : Evidence) :
    review check_5801dd930fe3_75 e = .recorded ↔ e.scope check_5801dd930fe3_75.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5801dd930fe3_75 e = .yes ∧ e.record check_5801dd930fe3_75.action = .yes ∧
      e.follows check_5801dd930fe3_75.basis check_5801dd930fe3_75.action = .yes :=
  recorded_iff check_5801dd930fe3_75 e
example : tests check_5801dd930fe3_75 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九十三条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_5801dd930fe3_93 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_5801dd930fe3_93 (e : Evidence) :
    review check_5801dd930fe3_93 e = .recorded ↔ e.scope check_5801dd930fe3_93.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5801dd930fe3_93 e = .yes ∧ e.record check_5801dd930fe3_93.action = .yes ∧
      e.follows check_5801dd930fe3_93.basis check_5801dd930fe3_93.action = .yes :=
  recorded_iff check_5801dd930fe3_93 e
example : tests check_5801dd930fe3_93 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第一百零三条（节选）　省人民代表大会常务委员会和设区的市的人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_5801dd930fe3_103 : Rule :=
  ⟨"省人民代表大会常务委员会和设区的市的人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_5801dd930fe3_103 (e : Evidence) :
    review check_5801dd930fe3_103 e = .recorded ↔ e.scope check_5801dd930fe3_103.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5801dd930fe3_103 e = .yes ∧ e.record check_5801dd930fe3_103.action = .yes ∧
      e.follows check_5801dd930fe3_103.basis check_5801dd930fe3_103.action = .yes :=
  recorded_iff check_5801dd930fe3_103 e
example : tests check_5801dd930fe3_103 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第三条（节选）　县级以上人民政府城市供水主管部门按照职责分工负责本行政区域内的城市供水和节约用水工作。
授权范围和办理记录
-/
def check_30a492a1f802_3 : Rule :=
  ⟨"县级以上人民政府城市供水主管部门", .authorization, "按照职责分工", "负责本行政区域内的城市供水和节约用水工作"⟩
theorem rule_30a492a1f802_3 (e : Evidence) :
    review check_30a492a1f802_3 e = .recorded ↔ e.scope check_30a492a1f802_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_30a492a1f802_3 e = .yes ∧ e.record check_30a492a1f802_3.action = .yes ∧
      e.follows check_30a492a1f802_3.basis check_30a492a1f802_3.action = .yes :=
  recorded_iff check_30a492a1f802_3 e
example : tests check_30a492a1f802_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二十八条（节选）　县级以上人民政府教育行政部门和学校按照各自的管理权限负责教师的职务评聘、交流、考核、奖惩等工作。
授权范围和办理记录
-/
def check_2a9cad52974b_28 : Rule :=
  ⟨"县级以上人民政府教育行政部门和学校", .authorization, "按照各自的管理权限", "负责教师的职务评聘、交流、考核、奖惩等工作"⟩
theorem rule_2a9cad52974b_28 (e : Evidence) :
    review check_2a9cad52974b_28 e = .recorded ↔ e.scope check_2a9cad52974b_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2a9cad52974b_28 e = .yes ∧ e.record check_2a9cad52974b_28.action = .yes ∧
      e.follows check_2a9cad52974b_28.basis check_2a9cad52974b_28.action = .yes :=
  recorded_iff check_2a9cad52974b_28 e
example : tests check_2a9cad52974b_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十五条（节选）　县级以上的各级人民代表大会代表根据本级人民代表大会常务委员会主任会议的决定，参加对本级人民政府及其所属部门，人民法院，人民检察院和有关单位工作的专题询问或者工作评议。
明示办理依据和办理记录
-/
def check_7c3410b654ad_25 : Rule :=
  ⟨"县级以上的各级人民代表大会代表", .standard, "根据本级人民代表大会常务委员会主任会议的决定", "参加对本级人民政府及其所属部门，人民法院，人民检察院和有关单位工作的专题询问或者工作评议"⟩
theorem rule_7c3410b654ad_25 (e : Evidence) :
    review check_7c3410b654ad_25 e = .recorded ↔ e.scope check_7c3410b654ad_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7c3410b654ad_25 e = .yes ∧ e.record check_7c3410b654ad_25.action = .yes ∧
      e.follows check_7c3410b654ad_25.basis check_7c3410b654ad_25.action = .yes :=
  recorded_iff check_7c3410b654ad_25 e
example : tests check_7c3410b654ad_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第三十一条（节选）　街道办事处履行农村土地承包经营以及承包经营合同管理职责的，按照本办法执行。
明示办理依据和办理记录
-/
def check_75338733373c_31 : Rule :=
  ⟨"街道办事处履行农村土地承包经营以及承包经营合同管理职责的，", .standard, "按照本办法", "执行"⟩
theorem rule_75338733373c_31 (e : Evidence) :
    review check_75338733373c_31 e = .recorded ↔ e.scope check_75338733373c_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75338733373c_31 e = .yes ∧ e.record check_75338733373c_31.action = .yes ∧
      e.follows check_75338733373c_31.basis check_75338733373c_31.action = .yes :=
  recorded_iff check_75338733373c_31 e
example : tests check_75338733373c_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第二十六条（节选）　县级以上人民政府根据对民用资源的征用需求，发布征用公告，及时向有关组织和个人下达征用通知，对被征用的民用资源进行登记，并向被征用人出具凭证。
所据情况和办理记录
-/
def check_c3ed34ecc74f_26 : Rule :=
  ⟨"县级以上人民政府", .circumstance, "根据对民用资源的征用需求", "发布征用公告，及时向有关组织和个人下达征用通知，对被征用的民用资源进行登记，并向被征用人出具凭证"⟩
theorem rule_c3ed34ecc74f_26 (e : Evidence) :
    review check_c3ed34ecc74f_26 e = .recorded ↔ e.scope check_c3ed34ecc74f_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c3ed34ecc74f_26 e = .yes ∧ e.record check_c3ed34ecc74f_26.action = .yes ∧
      e.follows check_c3ed34ecc74f_26.basis check_c3ed34ecc74f_26.action = .yes :=
  recorded_iff check_c3ed34ecc74f_26 e
example : tests check_c3ed34ecc74f_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第十条（节选）　机关运行经费按照事权财权相统一的原则进行管理。
明示办理依据和办理记录
-/
def check_4f43aa8b1966_10 : Rule :=
  ⟨"机关运行经费", .standard, "按照事权财权相统一的原则", "进行管理"⟩
theorem rule_4f43aa8b1966_10 (e : Evidence) :
    review check_4f43aa8b1966_10 e = .recorded ↔ e.scope check_4f43aa8b1966_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4f43aa8b1966_10 e = .yes ∧ e.record check_4f43aa8b1966_10.action = .yes ∧
      e.follows check_4f43aa8b1966_10.basis check_4f43aa8b1966_10.action = .yes :=
  recorded_iff check_4f43aa8b1966_10 e
example : tests check_4f43aa8b1966_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第九条（节选）　设立国家级森林公园，按照国务院林业主管部门规定的条件和程序办理。
明示办理依据和办理记录
-/
def check_11f5a6be7026_9 : Rule :=
  ⟨"设立国家级森林公园，", .standard, "按照国务院林业主管部门规定的条件和程序", "办理"⟩
theorem rule_11f5a6be7026_9 (e : Evidence) :
    review check_11f5a6be7026_9 e = .recorded ↔ e.scope check_11f5a6be7026_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_11f5a6be7026_9 e = .yes ∧ e.record check_11f5a6be7026_9.action = .yes ∧
      e.follows check_11f5a6be7026_9.basis check_11f5a6be7026_9.action = .yes :=
  recorded_iff check_11f5a6be7026_9 e
example : tests check_11f5a6be7026_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第二十二条（节选）　省人民政府及其有关部门根据湿地保护规划和湿地保护需要，依法将湿地纳入国家公园、自然保护区或者自然公园。
所据情况和办理记录
-/
def check_fc7b5e9e58a3_22 : Rule :=
  ⟨"省人民政府及其有关部门", .circumstance, "根据湿地保护规划和湿地保护需要", "依法将湿地纳入国家公园、自然保护区或者自然公园"⟩
theorem rule_fc7b5e9e58a3_22 (e : Evidence) :
    review check_fc7b5e9e58a3_22 e = .recorded ↔ e.scope check_fc7b5e9e58a3_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fc7b5e9e58a3_22 e = .yes ∧ e.record check_fc7b5e9e58a3_22.action = .yes ∧
      e.follows check_fc7b5e9e58a3_22.basis check_fc7b5e9e58a3_22.action = .yes :=
  recorded_iff check_fc7b5e9e58a3_22 e
example : tests check_fc7b5e9e58a3_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
