import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第八十一条（节选）　开发区管理委员会和汉长安城国家大遗址保护特区管理委员会依照市人民政府授权，负责职责范围内的西安历史文化名城保护工作。
授权范围和办理记录
-/
def check_d27836e9ba4b_81 : Rule :=
  ⟨"开发区管理委员会和汉长安城国家大遗址保护特区管理委员会", .authorization, "依照市人民政府授权", "负责职责范围内的西安历史文化名城保护工作"⟩
theorem rule_d27836e9ba4b_81 (e : Evidence) :
    review check_d27836e9ba4b_81 e = .recorded ↔ e.scope check_d27836e9ba4b_81.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d27836e9ba4b_81 e = .yes ∧ e.record check_d27836e9ba4b_81.action = .yes ∧
      e.follows check_d27836e9ba4b_81.basis check_d27836e9ba4b_81.action = .yes :=
  recorded_iff check_d27836e9ba4b_81 e
example : tests check_d27836e9ba4b_81 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第四十六条（节选）　开发区管理委员会依照市人民政府授权，负责开发区职责范围内的会展服务及监督管理工作。
授权范围和办理记录
-/
def check_e3e6db7db8c6_46 : Rule :=
  ⟨"开发区管理委员会", .authorization, "依照市人民政府授权", "负责开发区职责范围内的会展服务及监督管理工作"⟩
theorem rule_e3e6db7db8c6_46 (e : Evidence) :
    review check_e3e6db7db8c6_46 e = .recorded ↔ e.scope check_e3e6db7db8c6_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e3e6db7db8c6_46 e = .yes ∧ e.record check_e3e6db7db8c6_46.action = .yes ∧
      e.follows check_e3e6db7db8c6_46.basis check_e3e6db7db8c6_46.action = .yes :=
  recorded_iff check_e3e6db7db8c6_46 e
example : tests check_e3e6db7db8c6_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第十四条（节选）　市、区县水行政主管部门按照分级管理权限，负责取水许可的审批。
授权范围和办理记录
-/
def check_c565a1d273ee_14 : Rule :=
  ⟨"市、区县水行政主管部门", .authorization, "按照分级管理权限", "负责取水许可的审批"⟩
theorem rule_c565a1d273ee_14 (e : Evidence) :
    review check_c565a1d273ee_14 e = .recorded ↔ e.scope check_c565a1d273ee_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c565a1d273ee_14 e = .yes ∧ e.record check_c565a1d273ee_14.action = .yes ∧
      e.follows check_c565a1d273ee_14.basis check_c565a1d273ee_14.action = .yes :=
  recorded_iff check_c565a1d273ee_14 e
example : tests check_c565a1d273ee_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第三十四条（节选）　开发区管理委员会依照市人民政府授权，负责开发区职责范围内的地下水管理工作。
授权范围和办理记录
-/
def check_c565a1d273ee_34 : Rule :=
  ⟨"开发区管理委员会", .authorization, "依照市人民政府授权", "负责开发区职责范围内的地下水管理工作"⟩
theorem rule_c565a1d273ee_34 (e : Evidence) :
    review check_c565a1d273ee_34 e = .recorded ↔ e.scope check_c565a1d273ee_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c565a1d273ee_34 e = .yes ∧ e.record check_c565a1d273ee_34.action = .yes ∧
      e.follows check_c565a1d273ee_34.basis check_c565a1d273ee_34.action = .yes :=
  recorded_iff check_c565a1d273ee_34 e
example : tests check_c565a1d273ee_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第九条（节选）　其他镇人民政府根据镇总体规划的要求，组织编制镇控制性详细规划，报上一级人民政府审批。
明示办理依据和办理记录
-/
def check_c9ea1e6622f2_9 : Rule :=
  ⟨"其他镇人民政府", .standard, "根据镇总体规划的要求", "组织编制镇控制性详细规划，报上一级人民政府审批"⟩
theorem rule_c9ea1e6622f2_9 (e : Evidence) :
    review check_c9ea1e6622f2_9 e = .recorded ↔ e.scope check_c9ea1e6622f2_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c9ea1e6622f2_9 e = .yes ∧ e.record check_c9ea1e6622f2_9.action = .yes ∧
      e.follows check_c9ea1e6622f2_9.basis check_c9ea1e6622f2_9.action = .yes :=
  recorded_iff check_c9ea1e6622f2_9 e
example : tests check_c9ea1e6622f2_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第八条（节选）　城市饮用水地下水源保护区分为一级保护区、二级保护区，根据需要划定准保护区。
所据情况和办理记录
-/
def check_db0e6432d667_8 : Rule :=
  ⟨"城市饮用水地下水源保护区分为一级保护区、二级保护区，", .circumstance, "根据需要", "划定准保护区"⟩
theorem rule_db0e6432d667_8 (e : Evidence) :
    review check_db0e6432d667_8 e = .recorded ↔ e.scope check_db0e6432d667_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db0e6432d667_8 e = .yes ∧ e.record check_db0e6432d667_8.action = .yes ∧
      e.follows check_db0e6432d667_8.basis check_db0e6432d667_8.action = .yes :=
  recorded_iff check_db0e6432d667_8 e
example : tests check_db0e6432d667_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第十三条（节选）　本市城市饮用水地表水源保护区，按照省人民政府划定的范围执行。
明示办理依据和办理记录
-/
def check_db0e6432d667_13 : Rule :=
  ⟨"本市城市饮用水地表水源保护区，", .standard, "按照省人民政府划定的范围", "执行"⟩
theorem rule_db0e6432d667_13 (e : Evidence) :
    review check_db0e6432d667_13 e = .recorded ↔ e.scope check_db0e6432d667_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db0e6432d667_13 e = .yes ∧ e.record check_db0e6432d667_13.action = .yes ∧
      e.follows check_db0e6432d667_13.basis check_db0e6432d667_13.action = .yes :=
  recorded_iff check_db0e6432d667_13 e
example : tests check_db0e6432d667_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十一条（节选）　国土资源行政管理部门对地下水的水质情况进行监督和定期预报，对城市饮用水源保护区内及周围开采、加工矿产的单位和个人，依照本条例进行审批管理，防止饮用水源的污染。
明示办理依据和办理记录
-/
def check_db0e6432d667_21 : Rule :=
  ⟨"国土资源行政管理部门对地下水的水质情况进行监督和定期预报，对城市饮用水源保护区内及周围开采、加工矿产的单位和个人，", .standard, "依照本条例", "进行审批管理，防止饮用水源的污染"⟩
theorem rule_db0e6432d667_21 (e : Evidence) :
    review check_db0e6432d667_21 e = .recorded ↔ e.scope check_db0e6432d667_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db0e6432d667_21 e = .yes ∧ e.record check_db0e6432d667_21.action = .yes ∧
      e.follows check_db0e6432d667_21.basis check_db0e6432d667_21.action = .yes :=
  recorded_iff check_db0e6432d667_21 e
example : tests check_db0e6432d667_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第三十一条（节选）　市节能监察机构根据市工业信息行政部门制定的工业节能监察计划，开展节能监察工作。
明示办理依据和办理记录
-/
def check_a705fd01a9b7_31 : Rule :=
  ⟨"市节能监察机构", .standard, "根据市工业信息行政部门制定的工业节能监察计划", "开展节能监察工作"⟩
theorem rule_a705fd01a9b7_31 (e : Evidence) :
    review check_a705fd01a9b7_31 e = .recorded ↔ e.scope check_a705fd01a9b7_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a705fd01a9b7_31 e = .yes ∧ e.record check_a705fd01a9b7_31.action = .yes ∧
      e.follows check_a705fd01a9b7_31.basis check_a705fd01a9b7_31.action = .yes :=
  recorded_iff check_a705fd01a9b7_31 e
example : tests check_a705fd01a9b7_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第三十条（节选）　开发区管理委员会依照市人民政府授权，负责开发区职责范围内的知识产权保护和促进工作。
授权范围和办理记录
-/
def check_37092a90541d_30 : Rule :=
  ⟨"开发区管理委员会", .authorization, "依照市人民政府授权", "负责开发区职责范围内的知识产权保护和促进工作"⟩
theorem rule_37092a90541d_30 (e : Evidence) :
    review check_37092a90541d_30 e = .recorded ↔ e.scope check_37092a90541d_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_37092a90541d_30 e = .yes ∧ e.record check_37092a90541d_30.action = .yes ∧
      e.follows check_37092a90541d_30.basis check_37092a90541d_30.action = .yes :=
  recorded_iff check_37092a90541d_30 e
example : tests check_37092a90541d_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第六十三条（节选）　开发区管理委员会依照市人民政府授权，负责开发区职责范围内的科技创新工作。
授权范围和办理记录
-/
def check_545fe7bb1520_63 : Rule :=
  ⟨"开发区管理委员会", .authorization, "依照市人民政府授权", "负责开发区职责范围内的科技创新工作"⟩
theorem rule_545fe7bb1520_63 (e : Evidence) :
    review check_545fe7bb1520_63 e = .recorded ↔ e.scope check_545fe7bb1520_63.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_545fe7bb1520_63 e = .yes ∧ e.record check_545fe7bb1520_63.action = .yes ∧
      e.follows check_545fe7bb1520_63.basis check_545fe7bb1520_63.action = .yes :=
  recorded_iff check_545fe7bb1520_63 e
example : tests check_545fe7bb1520_63 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第四十八条（节选）　开发区管理委员会依照市人民政府授权，负责开发区职责范围内的节约用水工作。
授权范围和办理记录
-/
def check_4cd559c5f47e_48 : Rule :=
  ⟨"开发区管理委员会", .authorization, "依照市人民政府授权", "负责开发区职责范围内的节约用水工作"⟩
theorem rule_4cd559c5f47e_48 (e : Evidence) :
    review check_4cd559c5f47e_48 e = .recorded ↔ e.scope check_4cd559c5f47e_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4cd559c5f47e_48 e = .yes ∧ e.record check_4cd559c5f47e_48.action = .yes ∧
      e.follows check_4cd559c5f47e_48.basis check_4cd559c5f47e_48.action = .yes :=
  recorded_iff check_4cd559c5f47e_48 e
example : tests check_4cd559c5f47e_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第十七条（节选）　开发区管理委员会依照市人民政府授权，负责开发区职责范围内的中介服务管理工作。
授权范围和办理记录
-/
def check_9e51e4e5653c_17 : Rule :=
  ⟨"开发区管理委员会", .authorization, "依照市人民政府授权", "负责开发区职责范围内的中介服务管理工作"⟩
theorem rule_9e51e4e5653c_17 (e : Evidence) :
    review check_9e51e4e5653c_17 e = .recorded ↔ e.scope check_9e51e4e5653c_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9e51e4e5653c_17 e = .yes ∧ e.record check_9e51e4e5653c_17.action = .yes ∧
      e.follows check_9e51e4e5653c_17.basis check_9e51e4e5653c_17.action = .yes :=
  recorded_iff check_9e51e4e5653c_17 e
example : tests check_9e51e4e5653c_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第四条（节选）　市人大常委会有关工作机构，依照市人大常委会的决定，协助市人大财经委员会承担审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作。
明示办理依据和办理记录
-/
def check_e4794d8d1fb3_4 : Rule :=
  ⟨"市人大常委会有关工作机构，", .standard, "依照市人大常委会的决定", "协助市人大财经委员会承担审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作"⟩
theorem rule_e4794d8d1fb3_4 (e : Evidence) :
    review check_e4794d8d1fb3_4 e = .recorded ↔ e.scope check_e4794d8d1fb3_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e4794d8d1fb3_4 e = .yes ∧ e.record check_e4794d8d1fb3_4.action = .yes ∧
      e.follows check_e4794d8d1fb3_4.basis check_e4794d8d1fb3_4.action = .yes :=
  recorded_iff check_e4794d8d1fb3_4 e
example : tests check_e4794d8d1fb3_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
