import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十四条（节选）　市人民政府有关部门、自贸试验区管委会会同国家有关驻津机构，根据自贸试验区的实际需要，研究提出推进投资开放、口岸通关、贸易便利和金融创新等方面的改革创新措施，争取国家支持在自贸试验区先行先试。
所据情况和办理记录
-/
def check_fa197034e485_54 : Rule :=
  ⟨"市人民政府有关部门、自贸试验区管委会会同国家有关驻津机构，", .circumstance, "根据自贸试验区的实际需要", "研究提出推进投资开放、口岸通关、贸易便利和金融创新等方面的改革创新措施，争取国家支持在自贸试验区先行先试"⟩
theorem rule_fa197034e485_54 (e : Evidence) :
    review check_fa197034e485_54 e = .recorded ↔ e.scope check_fa197034e485_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fa197034e485_54 e = .yes ∧ e.record check_fa197034e485_54.action = .yes ∧
      e.follows check_fa197034e485_54.basis check_fa197034e485_54.action = .yes :=
  recorded_iff check_fa197034e485_54 e
example : tests check_fa197034e485_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十七条（节选）　自贸试验区按照国际通行做法实施更加积极的人才引进和激励政策，对境外人才在入境、出境、签证居留、项目申报、创新创业、子女入学、社会保障等方面提供便利。
明示办理依据和办理记录
-/
def check_fa197034e485_57 : Rule :=
  ⟨"自贸试验区", .standard, "按照国际通行做法实施更加积极的人才引进和激励政策", "对境外人才在入境、出境、签证居留、项目申报、创新创业、子女入学、社会保障等方面提供便利"⟩
theorem rule_fa197034e485_57 (e : Evidence) :
    review check_fa197034e485_57 e = .recorded ↔ e.scope check_fa197034e485_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fa197034e485_57 e = .yes ∧ e.record check_fa197034e485_57.action = .yes ∧
      e.follows check_fa197034e485_57.basis check_fa197034e485_57.action = .yes :=
  recorded_iff check_fa197034e485_57 e
example : tests check_fa197034e485_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第十一条（节选）　经营困难的单位，根据本单位的实际情况确定相应的继续教育办法，要利用停产、半停产或者转产的空余时间，组织专业技术人员和管理人员开展继续教育。
所据情况和办理记录
-/
def check_3045d1dfb912_11 : Rule :=
  ⟨"经营困难的单位，", .circumstance, "根据本单位的实际情况", "确定相应的继续教育办法，要利用停产、半停产或者转产的空余时间，组织专业技术人员和管理人员开展继续教育"⟩
theorem rule_3045d1dfb912_11 (e : Evidence) :
    review check_3045d1dfb912_11 e = .recorded ↔ e.scope check_3045d1dfb912_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3045d1dfb912_11 e = .yes ∧ e.record check_3045d1dfb912_11.action = .yes ∧
      e.follows check_3045d1dfb912_11.basis check_3045d1dfb912_11.action = .yes :=
  recorded_iff check_3045d1dfb912_11 e
example : tests check_3045d1dfb912_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十条（节选）　天津经济技术开发区、天津港保税区和天津新技术产业园区的华苑产业区的义务植树工作，分别由本区管理委员会按照本条例组织实施。
明示办理依据和办理记录
-/
def check_89eb8488d368_10 : Rule :=
  ⟨"天津经济技术开发区、天津港保税区和天津新技术产业园区的华苑产业区的义务植树工作，分别由本区管理委员会", .standard, "按照本条例", "组织实施"⟩
theorem rule_89eb8488d368_10 (e : Evidence) :
    review check_89eb8488d368_10 e = .recorded ↔ e.scope check_89eb8488d368_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_89eb8488d368_10 e = .yes ∧ e.record check_89eb8488d368_10.action = .yes ∧
      e.follows check_89eb8488d368_10.basis check_89eb8488d368_10.action = .yes :=
  recorded_iff check_89eb8488d368_10 e
example : tests check_89eb8488d368_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二十一条（节选）　双方协商代表就工资集体协议草案协商一致后，根据授权签订工资集体协议。
授权范围和办理记录
-/
def check_47fa301e08d2_21 : Rule :=
  ⟨"双方协商代表就工资集体协议草案协商一致后，", .authorization, "根据授权", "签订工资集体协议"⟩
theorem rule_47fa301e08d2_21 (e : Evidence) :
    review check_47fa301e08d2_21 e = .recorded ↔ e.scope check_47fa301e08d2_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_47fa301e08d2_21 e = .yes ∧ e.record check_47fa301e08d2_21.action = .yes ∧
      e.follows check_47fa301e08d2_21.basis check_47fa301e08d2_21.action = .yes :=
  recorded_iff check_47fa301e08d2_21 e
example : tests check_47fa301e08d2_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四条（节选）　市和区人民政府统一领导本行政区域内公共文化服务工作，将公共文化服务纳入本级国民经济和社会发展规划，按照公益性、基本性、均等性和便利性的要求，加强公共文化设施建设，保障人民群众的基本文化需求，提供多样化公共文化服务。
明示办理依据和办理记录
-/
def check_41fc1e2ce7db_4 : Rule :=
  ⟨"市和区人民政府统一领导本行政区域内公共文化服务工作，将公共文化服务纳入本级国民经济和社会发展规划，", .standard, "按照公益性、基本性、均等性和便利性的要求", "加强公共文化设施建设，保障人民群众的基本文化需求，提供多样化公共文化服务"⟩
theorem rule_41fc1e2ce7db_4 (e : Evidence) :
    review check_41fc1e2ce7db_4 e = .recorded ↔ e.scope check_41fc1e2ce7db_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_41fc1e2ce7db_4 e = .yes ∧ e.record check_41fc1e2ce7db_4.action = .yes ∧
      e.follows check_41fc1e2ce7db_4.basis check_41fc1e2ce7db_4.action = .yes :=
  recorded_iff check_41fc1e2ce7db_4 e
example : tests check_41fc1e2ce7db_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第五条（节选）　发展改革、科技、财政、市场和质量监督、税务、商务、工业和信息化、国土房管、人力社保、水务、金融、交通等部门，依据各自职责对农民专业合作社的建设和发展给予指导、扶持和服务。
授权范围和办理记录
-/
def check_d0155772349b_5 : Rule :=
  ⟨"发展改革、科技、财政、市场和质量监督、税务、商务、工业和信息化、国土房管、人力社保、水务、金融、交通等部门，", .authorization, "依据各自职责", "对农民专业合作社的建设和发展给予指导、扶持和服务"⟩
theorem rule_d0155772349b_5 (e : Evidence) :
    review check_d0155772349b_5 e = .recorded ↔ e.scope check_d0155772349b_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d0155772349b_5 e = .yes ∧ e.record check_d0155772349b_5.action = .yes ∧
      e.follows check_d0155772349b_5.basis check_d0155772349b_5.action = .yes :=
  recorded_iff check_d0155772349b_5 e
example : tests check_d0155772349b_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十五条（节选）　人大街道工委根据区人大常委会安排，组织推动人大代表参加街道民心工程的会商工作，在民心工程项目征集、确定、实施情况监督、实施效果评估中发挥代表作用。
明示办理依据和办理记录
-/
def check_ce5d489fbbe3_15 : Rule :=
  ⟨"人大街道工委", .standard, "根据区人大常委会安排", "组织推动人大代表参加街道民心工程的会商工作，在民心工程项目征集、确定、实施情况监督、实施效果评估中发挥代表作用"⟩
theorem rule_ce5d489fbbe3_15 (e : Evidence) :
    review check_ce5d489fbbe3_15 e = .recorded ↔ e.scope check_ce5d489fbbe3_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce5d489fbbe3_15 e = .yes ∧ e.record check_ce5d489fbbe3_15.action = .yes ∧
      e.follows check_ce5d489fbbe3_15.basis check_ce5d489fbbe3_15.action = .yes :=
  recorded_iff check_ce5d489fbbe3_15 e
example : tests check_ce5d489fbbe3_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第十九条（节选）　地名更名程序按照本章规定的地名命名程序办理。
明示办理依据和办理记录
-/
def check_1deeda4d6617_19 : Rule :=
  ⟨"地名更名程序", .standard, "按照本章规定的地名命名程序", "办理"⟩
theorem rule_1deeda4d6617_19 (e : Evidence) :
    review check_1deeda4d6617_19 e = .recorded ↔ e.scope check_1deeda4d6617_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1deeda4d6617_19 e = .yes ∧ e.record check_1deeda4d6617_19.action = .yes ∧
      e.follows check_1deeda4d6617_19.basis check_1deeda4d6617_19.action = .yes :=
  recorded_iff check_1deeda4d6617_19 e
example : tests check_1deeda4d6617_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十七条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_2f5eb3d9452c_67 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_2f5eb3d9452c_67 (e : Evidence) :
    review check_2f5eb3d9452c_67 e = .recorded ↔ e.scope check_2f5eb3d9452c_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2f5eb3d9452c_67 e = .yes ∧ e.record check_2f5eb3d9452c_67.action = .yes ∧
      e.follows check_2f5eb3d9452c_67.basis check_2f5eb3d9452c_67.action = .yes :=
  recorded_iff check_2f5eb3d9452c_67 e
example : tests check_2f5eb3d9452c_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十六条（节选）　城乡规划主管部门依据控制性详细规划编制细分导则。
明示办理依据和办理记录
-/
def check_c2f1437f4504_36 : Rule :=
  ⟨"城乡规划主管部门", .standard, "依据控制性详细规划", "编制细分导则"⟩
theorem rule_c2f1437f4504_36 (e : Evidence) :
    review check_c2f1437f4504_36 e = .recorded ↔ e.scope check_c2f1437f4504_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c2f1437f4504_36 e = .yes ∧ e.record check_c2f1437f4504_36.action = .yes ∧
      e.follows check_c2f1437f4504_36.basis check_c2f1437f4504_36.action = .yes :=
  recorded_iff check_c2f1437f4504_36 e
example : tests check_c2f1437f4504_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第十一条（节选）　基本养老保险基金不敷使用时，由市财政根据情况予以支持。
所据情况和办理记录
-/
def check_8f06f2d45a09_11 : Rule :=
  ⟨"基本养老保险基金不敷使用时，由市财政", .circumstance, "根据情况", "予以支持"⟩
theorem rule_8f06f2d45a09_11 (e : Evidence) :
    review check_8f06f2d45a09_11 e = .recorded ↔ e.scope check_8f06f2d45a09_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f06f2d45a09_11 e = .yes ∧ e.record check_8f06f2d45a09_11.action = .yes ∧
      e.follows check_8f06f2d45a09_11.basis check_8f06f2d45a09_11.action = .yes :=
  recorded_iff check_8f06f2d45a09_11 e
example : tests check_8f06f2d45a09_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第十四条（节选）　政府按照规定标准对个人缴费给予补助。
明示办理依据和办理记录
-/
def check_83ad3ddb4c04_14 : Rule :=
  ⟨"政府", .standard, "按照规定标准", "对个人缴费给予补助"⟩
theorem rule_83ad3ddb4c04_14 (e : Evidence) :
    review check_83ad3ddb4c04_14 e = .recorded ↔ e.scope check_83ad3ddb4c04_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_83ad3ddb4c04_14 e = .yes ∧ e.record check_83ad3ddb4c04_14.action = .yes ∧
      e.follows check_83ad3ddb4c04_14.basis check_83ad3ddb4c04_14.action = .yes :=
  recorded_iff check_83ad3ddb4c04_14 e
example : tests check_83ad3ddb4c04_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第二十条（节选）　失业人员在领取失业保险金期间死亡的，按照本市在职职工死亡的丧葬补助金和抚恤金标准，向其遗属发给一次性丧葬补助金和抚恤金。
明示办理依据和办理记录
-/
def check_e62550966361_20 : Rule :=
  ⟨"失业人员在领取失业保险金期间死亡的，", .standard, "按照本市在职职工死亡的丧葬补助金和抚恤金标准", "向其遗属发给一次性丧葬补助金和抚恤金"⟩
theorem rule_e62550966361_20 (e : Evidence) :
    review check_e62550966361_20 e = .recorded ↔ e.scope check_e62550966361_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e62550966361_20 e = .yes ∧ e.record check_e62550966361_20.action = .yes ∧
      e.follows check_e62550966361_20.basis check_e62550966361_20.action = .yes :=
  recorded_iff check_e62550966361_20 e
example : tests check_e62550966361_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第十二条（节选）　区、县教育行政部门按照就近入学的原则统筹安排入学。
明示办理依据和办理记录
-/
def check_a5d0d9d206bc_12 : Rule :=
  ⟨"区、县教育行政部门", .standard, "按照就近入学的原则", "统筹安排入学"⟩
theorem rule_a5d0d9d206bc_12 (e : Evidence) :
    review check_a5d0d9d206bc_12 e = .recorded ↔ e.scope check_a5d0d9d206bc_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a5d0d9d206bc_12 e = .yes ∧ e.record check_a5d0d9d206bc_12.action = .yes ∧
      e.follows check_a5d0d9d206bc_12.basis check_a5d0d9d206bc_12.action = .yes :=
  recorded_iff check_a5d0d9d206bc_12 e
example : tests check_a5d0d9d206bc_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十七条（节选）　市和区、县人民政府根据实际需要，设立专项资金，扶持农村地区实施义务教育。
所据情况和办理记录
-/
def check_a5d0d9d206bc_47 : Rule :=
  ⟨"市和区、县人民政府", .circumstance, "根据实际需要", "设立专项资金，扶持农村地区实施义务教育"⟩
theorem rule_a5d0d9d206bc_47 (e : Evidence) :
    review check_a5d0d9d206bc_47 e = .recorded ↔ e.scope check_a5d0d9d206bc_47.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a5d0d9d206bc_47 e = .yes ∧ e.record check_a5d0d9d206bc_47.action = .yes ∧
      e.follows check_a5d0d9d206bc_47.basis check_a5d0d9d206bc_47.action = .yes :=
  recorded_iff check_a5d0d9d206bc_47 e
example : tests check_a5d0d9d206bc_47 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十三条（节选）　市和区人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_05ecc0f8c64e_33 : Rule :=
  ⟨"市和区人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_05ecc0f8c64e_33 (e : Evidence) :
    review check_05ecc0f8c64e_33 e = .recorded ↔ e.scope check_05ecc0f8c64e_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_05ecc0f8c64e_33 e = .yes ∧ e.record check_05ecc0f8c64e_33.action = .yes ∧
      e.follows check_05ecc0f8c64e_33.basis check_05ecc0f8c64e_33.action = .yes :=
  recorded_iff check_05ecc0f8c64e_33 e
example : tests check_05ecc0f8c64e_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第四条（节选）　市人民政府台湾事务主管部门根据《中华人民共和国台湾同胞投资保护法》和本办法，对台湾同胞投资者及其企业进行认定，接受台湾同胞投资者的投诉，并负责协调有关部门做好台湾同胞投资者合法权益的保障工作。
明示办理依据和办理记录
-/
def check_4b8fd15e81d3_4 : Rule :=
  ⟨"市人民政府台湾事务主管部门", .standard, "根据《中华人民共和国台湾同胞投资保护法》和本办法", "对台湾同胞投资者及其企业进行认定，接受台湾同胞投资者的投诉，并负责协调有关部门做好台湾同胞投资者合法权益的保障工作"⟩
theorem rule_4b8fd15e81d3_4 (e : Evidence) :
    review check_4b8fd15e81d3_4 e = .recorded ↔ e.scope check_4b8fd15e81d3_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4b8fd15e81d3_4 e = .yes ∧ e.record check_4b8fd15e81d3_4.action = .yes ∧
      e.follows check_4b8fd15e81d3_4.basis check_4b8fd15e81d3_4.action = .yes :=
  recorded_iff check_4b8fd15e81d3_4 e
example : tests check_4b8fd15e81d3_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第六条（节选）　对村民委员会成员，根据工作情况，给予适当补贴。
所据情况和办理记录
-/
def check_0cb8576f97a7_6 : Rule :=
  ⟨"对村民委员会成员，", .circumstance, "根据工作情况", "给予适当补贴"⟩
theorem rule_0cb8576f97a7_6 (e : Evidence) :
    review check_0cb8576f97a7_6 e = .recorded ↔ e.scope check_0cb8576f97a7_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0cb8576f97a7_6 e = .yes ∧ e.record check_0cb8576f97a7_6.action = .yes ∧
      e.follows check_0cb8576f97a7_6.basis check_0cb8576f97a7_6.action = .yes :=
  recorded_iff check_0cb8576f97a7_6 e
example : tests check_0cb8576f97a7_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第九条（节选）　村民委员会的选举，依照《天津市村民委员会选举办法》执行。
明示办理依据和办理记录
-/
def check_0cb8576f97a7_9 : Rule :=
  ⟨"村民委员会的选举，", .standard, "依照《天津市村民委员会选举办法》", "执行"⟩
theorem rule_0cb8576f97a7_9 (e : Evidence) :
    review check_0cb8576f97a7_9 e = .recorded ↔ e.scope check_0cb8576f97a7_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0cb8576f97a7_9 e = .yes ∧ e.record check_0cb8576f97a7_9.action = .yes ∧
      e.follows check_0cb8576f97a7_9.basis check_0cb8576f97a7_9.action = .yes :=
  recorded_iff check_0cb8576f97a7_9 e
example : tests check_0cb8576f97a7_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第三条（节选）　各级人民政府依照《中华人民共和国集会游行示威法》和本办法，保障公民行使集会、游行、示威的权利，维护社会安定和公共秩序。
明示办理依据和办理记录
-/
def check_630fae7820ff_3 : Rule :=
  ⟨"各级人民政府", .standard, "依照《中华人民共和国集会游行示威法》和本办法", "保障公民行使集会、游行、示威的权利，维护社会安定和公共秩序"⟩
theorem rule_630fae7820ff_3 (e : Evidence) :
    review check_630fae7820ff_3 e = .recorded ↔ e.scope check_630fae7820ff_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_630fae7820ff_3 e = .yes ∧ e.record check_630fae7820ff_3.action = .yes ∧
      e.follows check_630fae7820ff_3.basis check_630fae7820ff_3.action = .yes :=
  recorded_iff check_630fae7820ff_3 e
example : tests check_630fae7820ff_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第二十五条（节选）　市人力社保部门根据市人民政府制定的促进就业规划，建立健全覆盖城乡的公共就业服务体系。
明示办理依据和办理记录
-/
def check_afe5a4bb5fd6_25 : Rule :=
  ⟨"市人力社保部门", .standard, "根据市人民政府制定的促进就业规划", "建立健全覆盖城乡的公共就业服务体系"⟩
theorem rule_afe5a4bb5fd6_25 (e : Evidence) :
    review check_afe5a4bb5fd6_25 e = .recorded ↔ e.scope check_afe5a4bb5fd6_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_afe5a4bb5fd6_25 e = .yes ∧ e.record check_afe5a4bb5fd6_25.action = .yes ∧
      e.follows check_afe5a4bb5fd6_25.basis check_afe5a4bb5fd6_25.action = .yes :=
  recorded_iff check_afe5a4bb5fd6_25 e
example : tests check_afe5a4bb5fd6_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十五条（节选）　市和区人民政府根据实际情况安排资金，用于宣传城市旅游形象、建设旅游基础设施、提供旅游公共服务、组织重大旅游促进活动、扶持重大旅游项目等事项。
所据情况和办理记录
-/
def check_5945dc7423fb_25 : Rule :=
  ⟨"市和区人民政府", .circumstance, "根据实际情况", "安排资金，用于宣传城市旅游形象、建设旅游基础设施、提供旅游公共服务、组织重大旅游促进活动、扶持重大旅游项目等事项"⟩
theorem rule_5945dc7423fb_25 (e : Evidence) :
    review check_5945dc7423fb_25 e = .recorded ↔ e.scope check_5945dc7423fb_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5945dc7423fb_25 e = .yes ∧ e.record check_5945dc7423fb_25.action = .yes ∧
      e.follows check_5945dc7423fb_25.basis check_5945dc7423fb_25.action = .yes :=
  recorded_iff check_5945dc7423fb_25 e
example : tests check_5945dc7423fb_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第二条（节选）　本市按照最有利于未成年人的原则，依法保障未成年人的生存权、发展权、受保护权、参与权等权利。
明示办理依据和办理记录
-/
def check_e3984df81cb9_2 : Rule :=
  ⟨"本市", .standard, "按照最有利于未成年人的原则", "依法保障未成年人的生存权、发展权、受保护权、参与权等权利"⟩
theorem rule_e3984df81cb9_2 (e : Evidence) :
    review check_e3984df81cb9_2 e = .recorded ↔ e.scope check_e3984df81cb9_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e3984df81cb9_2 e = .yes ∧ e.record check_e3984df81cb9_2.action = .yes ∧
      e.follows check_e3984df81cb9_2.basis check_e3984df81cb9_2.action = .yes :=
  recorded_iff check_e3984df81cb9_2 e
example : tests check_e3984df81cb9_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第六条（节选）　区标准化行政主管部门依照法定职责统一管理本行政区域内的标准化工作。
授权范围和办理记录
-/
def check_59b6e4cc1dc8_6 : Rule :=
  ⟨"区标准化行政主管部门", .authorization, "依照法定职责", "统一管理本行政区域内的标准化工作"⟩
theorem rule_59b6e4cc1dc8_6 (e : Evidence) :
    review check_59b6e4cc1dc8_6 e = .recorded ↔ e.scope check_59b6e4cc1dc8_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_59b6e4cc1dc8_6 e = .yes ∧ e.record check_59b6e4cc1dc8_6.action = .yes ∧
      e.follows check_59b6e4cc1dc8_6.basis check_59b6e4cc1dc8_6.action = .yes :=
  recorded_iff check_59b6e4cc1dc8_6 e
example : tests check_59b6e4cc1dc8_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第七条（节选）　残疾人联合会依照法律、法规、章程或者接受政府委托，开展残疾人工作，动员社会力量，发展残疾人事业，并承担同级人民政府残疾人工作委员会的日常工作。
授权范围和办理记录
-/
def check_f1feda06fcc4_7 : Rule :=
  ⟨"残疾人联合会", .authorization, "依照法律、法规、章程或者接受政府委托", "开展残疾人工作，动员社会力量，发展残疾人事业，并承担同级人民政府残疾人工作委员会的日常工作"⟩
theorem rule_f1feda06fcc4_7 (e : Evidence) :
    review check_f1feda06fcc4_7 e = .recorded ↔ e.scope check_f1feda06fcc4_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f1feda06fcc4_7 e = .yes ∧ e.record check_f1feda06fcc4_7.action = .yes ∧
      e.follows check_f1feda06fcc4_7.basis check_f1feda06fcc4_7.action = .yes :=
  recorded_iff check_f1feda06fcc4_7 e
example : tests check_f1feda06fcc4_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十八条（节选）　市民政部门根据本市实际需要，对用于安置骨灰的设施进行统一规划，并报市人民政府批准。
所据情况和办理记录
-/
def check_64835e543afa_18 : Rule :=
  ⟨"市民政部门", .circumstance, "根据本市实际需要", "对用于安置骨灰的设施进行统一规划，并报市人民政府批准"⟩
theorem rule_64835e543afa_18 (e : Evidence) :
    review check_64835e543afa_18 e = .recorded ↔ e.scope check_64835e543afa_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_64835e543afa_18 e = .yes ∧ e.record check_64835e543afa_18.action = .yes ∧
      e.follows check_64835e543afa_18.basis check_64835e543afa_18.action = .yes :=
  recorded_iff check_64835e543afa_18 e
example : tests check_64835e543afa_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第二十三条（节选）　市人民政府及其有关部门根据湿地保护规划和湿地保护需要，依法将湿地纳入国家公园、自然保护区或者自然公园。
所据情况和办理记录
-/
def check_39ebd596ca3b_23 : Rule :=
  ⟨"市人民政府及其有关部门", .circumstance, "根据湿地保护规划和湿地保护需要", "依法将湿地纳入国家公园、自然保护区或者自然公园"⟩
theorem rule_39ebd596ca3b_23 (e : Evidence) :
    review check_39ebd596ca3b_23 e = .recorded ↔ e.scope check_39ebd596ca3b_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_39ebd596ca3b_23 e = .yes ∧ e.record check_39ebd596ca3b_23.action = .yes ∧
      e.follows check_39ebd596ca3b_23.basis check_39ebd596ca3b_23.action = .yes :=
  recorded_iff check_39ebd596ca3b_23 e
example : tests check_39ebd596ca3b_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十七条（节选）　市发展改革部门按照国家产业政策，对高耗能、高排放行业依法完善差别价格、阶梯价格政策，引导节约和合理使用水、电、气等资源和能源，减少碳排放。
明示办理依据和办理记录
-/
def check_c4127df071bb_67 : Rule :=
  ⟨"市发展改革部门", .standard, "按照国家产业政策", "对高耗能、高排放行业依法完善差别价格、阶梯价格政策，引导节约和合理使用水、电、气等资源和能源，减少碳排放"⟩
theorem rule_c4127df071bb_67 (e : Evidence) :
    review check_c4127df071bb_67 e = .recorded ↔ e.scope check_c4127df071bb_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c4127df071bb_67 e = .yes ∧ e.record check_c4127df071bb_67.action = .yes ∧
      e.follows check_c4127df071bb_67.basis check_c4127df071bb_67.action = .yes :=
  recorded_iff check_c4127df071bb_67 e
example : tests check_c4127df071bb_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十四条（节选）　市和区、县统计行政管理部门的统计检查机构，依照本条例行使统计检查职权。
明示办理依据和办理记录
-/
def check_4f213ae6c14b_24 : Rule :=
  ⟨"市和区、县统计行政管理部门的统计检查机构，", .standard, "依照本条例", "行使统计检查职权"⟩
theorem rule_4f213ae6c14b_24 (e : Evidence) :
    review check_4f213ae6c14b_24 e = .recorded ↔ e.scope check_4f213ae6c14b_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4f213ae6c14b_24 e = .yes ∧ e.record check_4f213ae6c14b_24.action = .yes ∧
      e.follows check_4f213ae6c14b_24.basis check_4f213ae6c14b_24.action = .yes :=
  recorded_iff check_4f213ae6c14b_24 e
example : tests check_4f213ae6c14b_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四条（节选）　发展改革、教育、工业和信息化、财政、生态环境、住房城乡建设、城市管理、农业农村、市场监督管理等有关部门按照职责分工，做好节约用水工作。
授权范围和办理记录
-/
def check_4d01c3ceb63c_4 : Rule :=
  ⟨"发展改革、教育、工业和信息化、财政、生态环境、住房城乡建设、城市管理、农业农村、市场监督管理等有关部门", .authorization, "按照职责分工", "做好节约用水工作"⟩
theorem rule_4d01c3ceb63c_4 (e : Evidence) :
    review check_4d01c3ceb63c_4 e = .recorded ↔ e.scope check_4d01c3ceb63c_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4d01c3ceb63c_4 e = .yes ∧ e.record check_4d01c3ceb63c_4.action = .yes ∧
      e.follows check_4d01c3ceb63c_4.basis check_4d01c3ceb63c_4.action = .yes :=
  recorded_iff check_4d01c3ceb63c_4 e
example : tests check_4d01c3ceb63c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第十条（节选）　学校分管负责人按照职责做好预防校园欺凌工作。
授权范围和办理记录
-/
def check_7c815777aa26_10 : Rule :=
  ⟨"学校分管负责人", .authorization, "按照职责", "做好预防校园欺凌工作"⟩
theorem rule_7c815777aa26_10 (e : Evidence) :
    review check_7c815777aa26_10 e = .recorded ↔ e.scope check_7c815777aa26_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7c815777aa26_10 e = .yes ∧ e.record check_7c815777aa26_10.action = .yes ∧
      e.follows check_7c815777aa26_10.basis check_7c815777aa26_10.action = .yes :=
  recorded_iff check_7c815777aa26_10 e
example : tests check_7c815777aa26_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
