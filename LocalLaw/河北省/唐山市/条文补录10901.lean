import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第七条（节选）　县、乡、村路长按照职责分别对县道、乡道、村道的建设、管理、养护、运营、路域环境综合整治工作负责。
授权范围和办理记录
-/
def check_ac3e881e7463_7 : Rule :=
  ⟨"县、乡、村路长", .authorization, "按照职责", "分别对县道、乡道、村道的建设、管理、养护、运营、路域环境综合整治工作负责"⟩
theorem rule_ac3e881e7463_7 (e : Evidence) :
    review check_ac3e881e7463_7 e = .recorded ↔ e.scope check_ac3e881e7463_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ac3e881e7463_7 e = .yes ∧ e.record check_ac3e881e7463_7.action = .yes ∧
      e.follows check_ac3e881e7463_7.basis check_ac3e881e7463_7.action = .yes :=
  recorded_iff check_ac3e881e7463_7 e
example : tests check_ac3e881e7463_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第八十条（节选）　市中心城区范围依据唐山市总体规划确定。
明示办理依据和办理记录
-/
def check_67ab0d795a1d_80 : Rule :=
  ⟨"市中心城区范围", .standard, "依据唐山市总体规划", "确定"⟩
theorem rule_67ab0d795a1d_80 (e : Evidence) :
    review check_67ab0d795a1d_80 e = .recorded ↔ e.scope check_67ab0d795a1d_80.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_67ab0d795a1d_80 e = .yes ∧ e.record check_67ab0d795a1d_80.action = .yes ∧
      e.follows check_67ab0d795a1d_80.basis check_67ab0d795a1d_80.action = .yes :=
  recorded_iff check_67ab0d795a1d_80 e
example : tests check_67ab0d795a1d_80 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第十六条（节选）　单位或者个人对档案界定及进馆范围有异议的，依照市档案行政管理部门的决定执行。
明示办理依据和办理记录
-/
def check_1ee9238dac74_16 : Rule :=
  ⟨"单位或者个人对档案界定及进馆范围有异议的，", .standard, "依照市档案行政管理部门的决定", "执行"⟩
theorem rule_1ee9238dac74_16 (e : Evidence) :
    review check_1ee9238dac74_16 e = .recorded ↔ e.scope check_1ee9238dac74_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1ee9238dac74_16 e = .yes ∧ e.record check_1ee9238dac74_16.action = .yes ∧
      e.follows check_1ee9238dac74_16.basis check_1ee9238dac74_16.action = .yes :=
  recorded_iff check_1ee9238dac74_16 e
example : tests check_1ee9238dac74_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第四十四条（节选）　本市行政区域内企业化管理的事业单位、民办非企业单位、经企业授权同意的企业分支机构、个体经济组织以及其他社会组织进行工资集体协商，依照本条例执行。
明示办理依据和办理记录
-/
def check_eebbfd0624f9_44 : Rule :=
  ⟨"本市行政区域内企业化管理的事业单位、民办非企业单位、经企业授权同意的企业分支机构、个体经济组织以及其他社会组织进行工资集体协商，", .standard, "依照本条例", "执行"⟩
theorem rule_eebbfd0624f9_44 (e : Evidence) :
    review check_eebbfd0624f9_44 e = .recorded ↔ e.scope check_eebbfd0624f9_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eebbfd0624f9_44 e = .yes ∧ e.record check_eebbfd0624f9_44.action = .yes ∧
      e.follows check_eebbfd0624f9_44.basis check_eebbfd0624f9_44.action = .yes :=
  recorded_iff check_eebbfd0624f9_44 e
example : tests check_eebbfd0624f9_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三条（节选）　发展改革、自然资源和规划、住房城乡建设、民政、教育、科技、卫生等其他有关部门，在本级人民政府的领导下，按照职责分工，共同配合做好本行政区域的防震减灾工作。
授权范围和办理记录
-/
def check_514c960d3cd1_3 : Rule :=
  ⟨"发展改革、自然资源和规划、住房城乡建设、民政、教育、科技、卫生等其他有关部门，在本级人民政府的领导下，", .authorization, "按照职责分工", "共同配合做好本行政区域的防震减灾工作"⟩
theorem rule_514c960d3cd1_3 (e : Evidence) :
    review check_514c960d3cd1_3 e = .recorded ↔ e.scope check_514c960d3cd1_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_514c960d3cd1_3 e = .yes ∧ e.record check_514c960d3cd1_3.action = .yes ∧
      e.follows check_514c960d3cd1_3.basis check_514c960d3cd1_3.action = .yes :=
  recorded_iff check_514c960d3cd1_3 e
example : tests check_514c960d3cd1_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
