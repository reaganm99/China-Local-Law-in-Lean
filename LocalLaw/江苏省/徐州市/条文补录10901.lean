import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第二条（节选）　风景区、风景区核心景区、风景区外围保护地带的范围依据风景区总体规划划定，并设立界标。
明示办理依据和办理记录
-/
def check_1cd05361d3a9_2 : Rule :=
  ⟨"风景区、风景区核心景区、风景区外围保护地带的范围", .standard, "依据风景区总体规划", "划定，并设立界标"⟩
theorem rule_1cd05361d3a9_2 (e : Evidence) :
    review check_1cd05361d3a9_2 e = .recorded ↔ e.scope check_1cd05361d3a9_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1cd05361d3a9_2 e = .yes ∧ e.record check_1cd05361d3a9_2.action = .yes ∧
      e.follows check_1cd05361d3a9_2.basis check_1cd05361d3a9_2.action = .yes :=
  recorded_iff check_1cd05361d3a9_2 e
example : tests check_1cd05361d3a9_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第四条（节选）　市、县（市）、区人民政府水行政主管部门依照规定权限负责本行政区域内堤坝的监督管理工作，堤坝管理机构对堤坝实施日常管理。
授权范围和办理记录
-/
def check_84b1cc281337_4 : Rule :=
  ⟨"市、县（市）、区人民政府水行政主管部门", .authorization, "依照规定权限", "负责本行政区域内堤坝的监督管理工作，堤坝管理机构对堤坝实施日常管理"⟩
theorem rule_84b1cc281337_4 (e : Evidence) :
    review check_84b1cc281337_4 e = .recorded ↔ e.scope check_84b1cc281337_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84b1cc281337_4 e = .yes ∧ e.record check_84b1cc281337_4.action = .yes ∧
      e.follows check_84b1cc281337_4.basis check_84b1cc281337_4.action = .yes :=
  recorded_iff check_84b1cc281337_4 e
example : tests check_84b1cc281337_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第三十七条（节选）　生活垃圾、建筑垃圾等废弃物按照减量化、资源化、无害化的原则处理，采取措施减少废弃物的产生，做到分类收集、运输和综合利用。
明示办理依据和办理记录
-/
def check_8f2932b79cb1_37 : Rule :=
  ⟨"生活垃圾、建筑垃圾等废弃物", .standard, "按照减量化、资源化、无害化的原则", "处理，采取措施减少废弃物的产生，做到分类收集、运输和综合利用"⟩
theorem rule_8f2932b79cb1_37 (e : Evidence) :
    review check_8f2932b79cb1_37 e = .recorded ↔ e.scope check_8f2932b79cb1_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8f2932b79cb1_37 e = .yes ∧ e.record check_8f2932b79cb1_37.action = .yes ∧
      e.follows check_8f2932b79cb1_37.basis check_8f2932b79cb1_37.action = .yes :=
  recorded_iff check_8f2932b79cb1_37 e
example : tests check_8f2932b79cb1_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第二十条（节选）　当事人对行政执法部门行政不作为或者所作出的具体行政行为不服，申请行政复议或者提起行政诉讼已被受理的，按照行政复议或者行政诉讼的程序办理。
明示办理依据和办理记录
-/
def check_e3947e19bafc_20 : Rule :=
  ⟨"当事人对行政执法部门行政不作为或者所作出的具体行政行为不服，申请行政复议或者提起行政诉讼已被受理的，", .standard, "按照行政复议或者行政诉讼的程序", "办理"⟩
theorem rule_e3947e19bafc_20 (e : Evidence) :
    review check_e3947e19bafc_20 e = .recorded ↔ e.scope check_e3947e19bafc_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e3947e19bafc_20 e = .yes ∧ e.record check_e3947e19bafc_20.action = .yes ∧
      e.follows check_e3947e19bafc_20.basis check_e3947e19bafc_20.action = .yes :=
  recorded_iff check_e3947e19bafc_20 e
example : tests check_e3947e19bafc_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
