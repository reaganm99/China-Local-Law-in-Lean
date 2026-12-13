import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第六条（节选）　管委会依据授权或者委托负责合作创新区经济和社会事务的管理。
授权范围和办理记录
-/
def check_45c98f39f27d_6 : Rule :=
  ⟨"管委会", .authorization, "依据授权或者委托", "负责合作创新区经济和社会事务的管理"⟩
theorem rule_45c98f39f27d_6 (e : Evidence) :
    review check_45c98f39f27d_6 e = .recorded ↔ e.scope check_45c98f39f27d_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45c98f39f27d_6 e = .yes ∧ e.record check_45c98f39f27d_6.action = .yes ∧
      e.follows check_45c98f39f27d_6.basis check_45c98f39f27d_6.action = .yes :=
  recorded_iff check_45c98f39f27d_6 e
example : tests check_45c98f39f27d_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十一条（节选）　开发企业根据管委会的委托，负责合作创新区的土地开发、投融资、基础设施和配套设施建设、招商引资等工作。
授权范围和办理记录
-/
def check_45c98f39f27d_11 : Rule :=
  ⟨"开发企业", .authorization, "根据管委会的委托", "负责合作创新区的土地开发、投融资、基础设施和配套设施建设、招商引资等工作"⟩
theorem rule_45c98f39f27d_11 (e : Evidence) :
    review check_45c98f39f27d_11 e = .recorded ↔ e.scope check_45c98f39f27d_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_45c98f39f27d_11 e = .yes ∧ e.record check_45c98f39f27d_11.action = .yes ∧
      e.follows check_45c98f39f27d_11.basis check_45c98f39f27d_11.action = .yes :=
  recorded_iff check_45c98f39f27d_11 e
example : tests check_45c98f39f27d_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第二十三条（节选）　具有行政管理职能的市人民政府派出机构根据授权，负责管理区域内的不可移动文物保护工作。
授权范围和办理记录
-/
def check_6d93b3acc809_23 : Rule :=
  ⟨"具有行政管理职能的市人民政府派出机构", .authorization, "根据授权", "负责管理区域内的不可移动文物保护工作"⟩
theorem rule_6d93b3acc809_23 (e : Evidence) :
    review check_6d93b3acc809_23 e = .recorded ↔ e.scope check_6d93b3acc809_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6d93b3acc809_23 e = .yes ∧ e.record check_6d93b3acc809_23.action = .yes ∧
      e.follows check_6d93b3acc809_23.basis check_6d93b3acc809_23.action = .yes :=
  recorded_iff check_6d93b3acc809_23 e
example : tests check_6d93b3acc809_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第七十四条（节选）　常务委员会根据实际需要设立基层立法联系点，加强对基层立法联系点的工作联系与指导，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_36c6976a8d08_74 : Rule :=
  ⟨"常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，加强对基层立法联系点的工作联系与指导，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_36c6976a8d08_74 (e : Evidence) :
    review check_36c6976a8d08_74 e = .recorded ↔ e.scope check_36c6976a8d08_74.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_36c6976a8d08_74 e = .yes ∧ e.record check_36c6976a8d08_74.action = .yes ∧
      e.follows check_36c6976a8d08_74.basis check_36c6976a8d08_74.action = .yes :=
  recorded_iff check_36c6976a8d08_74 e
example : tests check_36c6976a8d08_74 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第四十九条（节选）　具有行政管理职能的市人民政府派出机关根据授权，负责管理区域内的供水用水管理工作。
授权范围和办理记录
-/
def check_eebe28fada6e_49 : Rule :=
  ⟨"具有行政管理职能的市人民政府派出机关", .authorization, "根据授权", "负责管理区域内的供水用水管理工作"⟩
theorem rule_eebe28fada6e_49 (e : Evidence) :
    review check_eebe28fada6e_49 e = .recorded ↔ e.scope check_eebe28fada6e_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eebe28fada6e_49 e = .yes ∧ e.record check_eebe28fada6e_49.action = .yes ∧
      e.follows check_eebe28fada6e_49.basis check_eebe28fada6e_49.action = .yes :=
  recorded_iff check_eebe28fada6e_49 e
example : tests check_eebe28fada6e_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第四十条（节选）　具有行政管理职能的市人民政府派出机关根据授权，负责管理区域内的供热用热管理工作。
授权范围和办理记录
-/
def check_374104cb7bb5_40 : Rule :=
  ⟨"具有行政管理职能的市人民政府派出机关", .authorization, "根据授权", "负责管理区域内的供热用热管理工作"⟩
theorem rule_374104cb7bb5_40 (e : Evidence) :
    review check_374104cb7bb5_40 e = .recorded ↔ e.scope check_374104cb7bb5_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_374104cb7bb5_40 e = .yes ∧ e.record check_374104cb7bb5_40.action = .yes ∧
      e.follows check_374104cb7bb5_40.basis check_374104cb7bb5_40.action = .yes :=
  recorded_iff check_374104cb7bb5_40 e
example : tests check_374104cb7bb5_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第二十四条（节选）　大连经济技术开发区、大连高新技术产业园区管委会根据市人民政府的授权，实施本条例。
授权范围和办理记录
-/
def check_48f4f5e7cbf3_24 : Rule :=
  ⟨"大连经济技术开发区、大连高新技术产业园区管委会", .authorization, "根据市人民政府的授权", "实施本条例"⟩
theorem rule_48f4f5e7cbf3_24 (e : Evidence) :
    review check_48f4f5e7cbf3_24 e = .recorded ↔ e.scope check_48f4f5e7cbf3_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_48f4f5e7cbf3_24 e = .yes ∧ e.record check_48f4f5e7cbf3_24.action = .yes ∧
      e.follows check_48f4f5e7cbf3_24.basis check_48f4f5e7cbf3_24.action = .yes :=
  recorded_iff check_48f4f5e7cbf3_24 e
example : tests check_48f4f5e7cbf3_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第二十六条（节选）　与劳动者建立劳动合同关系的国家机关、事业组织、社会团体的劳动和社会保险监察，以及对职业介绍、职业培训、职业技能鉴定组织的劳动和社会保险监察，依照本条例执行。
明示办理依据和办理记录
-/
def check_2b221d147d5a_26 : Rule :=
  ⟨"与劳动者建立劳动合同关系的国家机关、事业组织、社会团体的劳动和社会保险监察，以及对职业介绍、职业培训、职业技能鉴定组织的劳动和社会保险监察，", .standard, "依照本条例", "执行"⟩
theorem rule_2b221d147d5a_26 (e : Evidence) :
    review check_2b221d147d5a_26 e = .recorded ↔ e.scope check_2b221d147d5a_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b221d147d5a_26 e = .yes ∧ e.record check_2b221d147d5a_26.action = .yes ∧
      e.follows check_2b221d147d5a_26.basis check_2b221d147d5a_26.action = .yes :=
  recorded_iff check_2b221d147d5a_26 e
example : tests check_2b221d147d5a_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第七条（节选）　区（市）县人民政府按照规定权限负责本行政区域内的国土空间规划工作。
授权范围和办理记录
-/
def check_a10de80f26eb_7 : Rule :=
  ⟨"区（市）县人民政府", .authorization, "按照规定权限", "负责本行政区域内的国土空间规划工作"⟩
theorem rule_a10de80f26eb_7 (e : Evidence) :
    review check_a10de80f26eb_7 e = .recorded ↔ e.scope check_a10de80f26eb_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a10de80f26eb_7 e = .yes ∧ e.record check_a10de80f26eb_7.action = .yes ∧
      e.follows check_a10de80f26eb_7.basis check_a10de80f26eb_7.action = .yes :=
  recorded_iff check_a10de80f26eb_7 e
example : tests check_a10de80f26eb_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二条（节选）　大连市市辖区、县（市）及建制镇内的城市市政设施，均依照本条例进行管理。
明示办理依据和办理记录
-/
def check_ab2ca66d99b5_2 : Rule :=
  ⟨"大连市市辖区、县（市）及建制镇内的城市市政设施，均", .standard, "依照本条例", "进行管理"⟩
theorem rule_ab2ca66d99b5_2 (e : Evidence) :
    review check_ab2ca66d99b5_2 e = .recorded ↔ e.scope check_ab2ca66d99b5_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ab2ca66d99b5_2 e = .yes ∧ e.record check_ab2ca66d99b5_2.action = .yes ∧
      e.follows check_ab2ca66d99b5_2.basis check_ab2ca66d99b5_2.action = .yes :=
  recorded_iff check_ab2ca66d99b5_2 e
example : tests check_ab2ca66d99b5_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十八条（节选）　大连经济技术开发区、大连高新技术产业园区、大连保税区、大连长兴岛临港工业区、大连花园口经济区管理委员会等市政府派出机构根据授权，负责管理范围内的城市市政设施管理工作。
授权范围和办理记录
-/
def check_ab2ca66d99b5_58 : Rule :=
  ⟨"大连经济技术开发区、大连高新技术产业园区、大连保税区、大连长兴岛临港工业区、大连花园口经济区管理委员会等市政府派出机构", .authorization, "根据授权", "负责管理范围内的城市市政设施管理工作"⟩
theorem rule_ab2ca66d99b5_58 (e : Evidence) :
    review check_ab2ca66d99b5_58 e = .recorded ↔ e.scope check_ab2ca66d99b5_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ab2ca66d99b5_58 e = .yes ∧ e.record check_ab2ca66d99b5_58.action = .yes ∧
      e.follows check_ab2ca66d99b5_58.basis check_ab2ca66d99b5_58.action = .yes :=
  recorded_iff check_ab2ca66d99b5_58 e
example : tests check_ab2ca66d99b5_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第五十四条（节选）　大连经济技术开发区管理委员会等市人民政府派出机构根据授权，负责管理范围内的环境卫生工作。
授权范围和办理记录
-/
def check_48e1b85af5a7_54 : Rule :=
  ⟨"大连经济技术开发区管理委员会等市人民政府派出机构", .authorization, "根据授权", "负责管理范围内的环境卫生工作"⟩
theorem rule_48e1b85af5a7_54 (e : Evidence) :
    review check_48e1b85af5a7_54 e = .recorded ↔ e.scope check_48e1b85af5a7_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_48e1b85af5a7_54 e = .yes ∧ e.record check_48e1b85af5a7_54.action = .yes ∧
      e.follows check_48e1b85af5a7_54.basis check_48e1b85af5a7_54.action = .yes :=
  recorded_iff check_48e1b85af5a7_54 e
example : tests check_48e1b85af5a7_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十八条（节选）　大连经济技术开发区、大连保税区、大连高新技术产业园区管理委员会根据市人民政府的授权，负责本区域内城市绿化的规划、建设和管理工作。
授权范围和办理记录
-/
def check_a3e1d093d421_28 : Rule :=
  ⟨"大连经济技术开发区、大连保税区、大连高新技术产业园区管理委员会", .authorization, "根据市人民政府的授权", "负责本区域内城市绿化的规划、建设和管理工作"⟩
theorem rule_a3e1d093d421_28 (e : Evidence) :
    review check_a3e1d093d421_28 e = .recorded ↔ e.scope check_a3e1d093d421_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a3e1d093d421_28 e = .yes ∧ e.record check_a3e1d093d421_28.action = .yes ∧
      e.follows check_a3e1d093d421_28.basis check_a3e1d093d421_28.action = .yes :=
  recorded_iff check_a3e1d093d421_28 e
example : tests check_a3e1d093d421_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第五十条（节选）　大连经济技术开发区管理委员会等市政府派出机构根据授权，负责管理范围内客运出租汽车行业管理工作。
授权范围和办理记录
-/
def check_968474dd1085_50 : Rule :=
  ⟨"大连经济技术开发区管理委员会等市政府派出机构", .authorization, "根据授权", "负责管理范围内客运出租汽车行业管理工作"⟩
theorem rule_968474dd1085_50 (e : Evidence) :
    review check_968474dd1085_50 e = .recorded ↔ e.scope check_968474dd1085_50.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_968474dd1085_50 e = .yes ∧ e.record check_968474dd1085_50.action = .yes ∧
      e.follows check_968474dd1085_50.basis check_968474dd1085_50.action = .yes :=
  recorded_iff check_968474dd1085_50 e
example : tests check_968474dd1085_50 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第三条（节选）　市及区（市）、县引水供水工程设施主管部门，按照市人民政府规定的职责，负责引水供水工程设施的保护工作。
授权范围和办理记录
-/
def check_f432d589e71f_3 : Rule :=
  ⟨"市及区（市）、县引水供水工程设施主管部门，", .authorization, "按照市人民政府规定的职责", "负责引水供水工程设施的保护工作"⟩
theorem rule_f432d589e71f_3 (e : Evidence) :
    review check_f432d589e71f_3 e = .recorded ↔ e.scope check_f432d589e71f_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f432d589e71f_3 e = .yes ∧ e.record check_f432d589e71f_3.action = .yes ∧
      e.follows check_f432d589e71f_3.basis check_f432d589e71f_3.action = .yes :=
  recorded_iff check_f432d589e71f_3 e
example : tests check_f432d589e71f_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第十九条（节选）　大连经济技术开发区管理委员会等市人民政府派出机构根据授权，负责管理范围内引水供水工程设施保护工作。
授权范围和办理记录
-/
def check_f432d589e71f_19 : Rule :=
  ⟨"大连经济技术开发区管理委员会等市人民政府派出机构", .authorization, "根据授权", "负责管理范围内引水供水工程设施保护工作"⟩
theorem rule_f432d589e71f_19 (e : Evidence) :
    review check_f432d589e71f_19 e = .recorded ↔ e.scope check_f432d589e71f_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f432d589e71f_19 e = .yes ∧ e.record check_f432d589e71f_19.action = .yes ∧
      e.follows check_f432d589e71f_19.basis check_f432d589e71f_19.action = .yes :=
  recorded_iff check_f432d589e71f_19 e
example : tests check_f432d589e71f_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第三十六条（节选）　大连经济技术开发区管理委员会等市人民政府派出机构根据授权，负责组织协调、监督管理范围内的循环经济发展工作。
授权范围和办理记录
-/
def check_97356cbeecd9_36 : Rule :=
  ⟨"大连经济技术开发区管理委员会等市人民政府派出机构", .authorization, "根据授权", "负责组织协调、监督管理范围内的循环经济发展工作"⟩
theorem rule_97356cbeecd9_36 (e : Evidence) :
    review check_97356cbeecd9_36 e = .recorded ↔ e.scope check_97356cbeecd9_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_97356cbeecd9_36 e = .yes ∧ e.record check_97356cbeecd9_36.action = .yes ∧
      e.follows check_97356cbeecd9_36.basis check_97356cbeecd9_36.action = .yes :=
  recorded_iff check_97356cbeecd9_36 e
example : tests check_97356cbeecd9_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第四十二条（节选）　大连经济技术开发区管理委员会及市人民政府其他派出机构根据授权，负责管理范围内毗邻海域使用的监督管理。
授权范围和办理记录
-/
def check_b0d9c219fc9c_42 : Rule :=
  ⟨"大连经济技术开发区管理委员会及市人民政府其他派出机构", .authorization, "根据授权", "负责管理范围内毗邻海域使用的监督管理"⟩
theorem rule_b0d9c219fc9c_42 (e : Evidence) :
    review check_b0d9c219fc9c_42 e = .recorded ↔ e.scope check_b0d9c219fc9c_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b0d9c219fc9c_42 e = .yes ∧ e.record check_b0d9c219fc9c_42.action = .yes ∧
      e.follows check_b0d9c219fc9c_42.basis check_b0d9c219fc9c_42.action = .yes :=
  recorded_iff check_b0d9c219fc9c_42 e
example : tests check_b0d9c219fc9c_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第二十六条（节选）　具有行政管理职能的市人民政府派出机构根据授权，负责辖区内特种海产品资源保护管理工作。
授权范围和办理记录
-/
def check_dd30426d3c99_26 : Rule :=
  ⟨"具有行政管理职能的市人民政府派出机构", .authorization, "根据授权", "负责辖区内特种海产品资源保护管理工作"⟩
theorem rule_dd30426d3c99_26 (e : Evidence) :
    review check_dd30426d3c99_26 e = .recorded ↔ e.scope check_dd30426d3c99_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dd30426d3c99_26 e = .yes ∧ e.record check_dd30426d3c99_26.action = .yes ∧
      e.follows check_dd30426d3c99_26.basis check_dd30426d3c99_26.action = .yes :=
  recorded_iff check_dd30426d3c99_26 e
example : tests check_dd30426d3c99_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第二十九条（节选）　大连经济技术开发区管理委员会等市政府派出机构根据授权，负责管理范围内的风景名胜区管理工作。
授权范围和办理记录
-/
def check_5dda7c4c56ac_29 : Rule :=
  ⟨"大连经济技术开发区管理委员会等市政府派出机构", .authorization, "根据授权", "负责管理范围内的风景名胜区管理工作"⟩
theorem rule_5dda7c4c56ac_29 (e : Evidence) :
    review check_5dda7c4c56ac_29 e = .recorded ↔ e.scope check_5dda7c4c56ac_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5dda7c4c56ac_29 e = .yes ∧ e.record check_5dda7c4c56ac_29.action = .yes ∧
      e.follows check_5dda7c4c56ac_29.basis check_5dda7c4c56ac_29.action = .yes :=
  recorded_iff check_5dda7c4c56ac_29 e
example : tests check_5dda7c4c56ac_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第三十九条（节选）　具有行政管理职能的市人民政府派出机构根据授权，负责管理区域内的港口管理工作。
授权范围和办理记录
-/
def check_073d63c669fb_39 : Rule :=
  ⟨"具有行政管理职能的市人民政府派出机构", .authorization, "根据授权", "负责管理区域内的港口管理工作"⟩
theorem rule_073d63c669fb_39 (e : Evidence) :
    review check_073d63c669fb_39 e = .recorded ↔ e.scope check_073d63c669fb_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_073d63c669fb_39 e = .yes ∧ e.record check_073d63c669fb_39.action = .yes ∧
      e.follows check_073d63c669fb_39.basis check_073d63c669fb_39.action = .yes :=
  recorded_iff check_073d63c669fb_39 e
example : tests check_073d63c669fb_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《大连金石滩国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133
原文节选
第四条（节选）　大连金石滩国家旅游度假区管理委员会（以下简称管委会）依据授权或者委托履行度假区开发建设、产业发展、投资促进等相关经济管理和服务职责。
授权范围和办理记录
-/
def check_457948a6f076_4 : Rule :=
  ⟨"大连金石滩国家旅游度假区管理委员会（以下简称管委会）", .authorization, "依据授权或者委托", "履行度假区开发建设、产业发展、投资促进等相关经济管理和服务职责"⟩
theorem rule_457948a6f076_4 (e : Evidence) :
    review check_457948a6f076_4 e = .recorded ↔ e.scope check_457948a6f076_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_457948a6f076_4 e = .yes ∧ e.record check_457948a6f076_4.action = .yes ∧
      e.follows check_457948a6f076_4.basis check_457948a6f076_4.action = .yes :=
  recorded_iff check_457948a6f076_4 e
example : tests check_457948a6f076_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
