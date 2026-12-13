import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第四十一条（节选）　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会根据本条例依法做好本辖区停车管理服务工作。
明示办理依据和办理记录
-/
def check_7ae6a03363fe_41 : Rule :=
  ⟨"濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会", .standard, "根据本条例", "依法做好本辖区停车管理服务工作"⟩
theorem rule_7ae6a03363fe_41 (e : Evidence) :
    review check_7ae6a03363fe_41 e = .recorded ↔ e.scope check_7ae6a03363fe_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7ae6a03363fe_41 e = .yes ∧ e.record check_7ae6a03363fe_41.action = .yes ∧
      e.follows check_7ae6a03363fe_41.basis check_7ae6a03363fe_41.action = .yes :=
  recorded_iff check_7ae6a03363fe_41 e
example : tests check_7ae6a03363fe_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第七十四条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理，并及时予以修改或者废止。
所据情况和办理记录
-/
def check_8197d3d17f94_74 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理，并及时予以修改或者废止"⟩
theorem rule_8197d3d17f94_74 (e : Evidence) :
    review check_8197d3d17f94_74 e = .recorded ↔ e.scope check_8197d3d17f94_74.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8197d3d17f94_74 e = .yes ∧ e.record check_8197d3d17f94_74.action = .yes ∧
      e.follows check_8197d3d17f94_74.basis check_8197d3d17f94_74.action = .yes :=
  recorded_iff check_8197d3d17f94_74 e
example : tests check_8197d3d17f94_74 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第二十八条（节选）　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会以及县级开发区、功能区依照本条例做好本辖区内基层网格化服务管理工作。
明示办理依据和办理记录
-/
def check_049aef27d1f1_28 : Rule :=
  ⟨"濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会以及县级开发区、功能区", .standard, "依照本条例", "做好本辖区内基层网格化服务管理工作"⟩
theorem rule_049aef27d1f1_28 (e : Evidence) :
    review check_049aef27d1f1_28 e = .recorded ↔ e.scope check_049aef27d1f1_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_049aef27d1f1_28 e = .yes ∧ e.record check_049aef27d1f1_28.action = .yes ∧
      e.follows check_049aef27d1f1_28.basis check_049aef27d1f1_28.action = .yes :=
  recorded_iff check_049aef27d1f1_28 e
example : tests check_049aef27d1f1_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文节选
第八条（节选）　戚城遗址的保护范围和建设控制地带，依据河南省人民政府确定的范围执行。
明示办理依据和办理记录
-/
def check_282153c93621_8 : Rule :=
  ⟨"戚城遗址的保护范围和建设控制地带，", .standard, "依据河南省人民政府确定的范围", "执行"⟩
theorem rule_282153c93621_8 (e : Evidence) :
    review check_282153c93621_8 e = .recorded ↔ e.scope check_282153c93621_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_282153c93621_8 e = .yes ∧ e.record check_282153c93621_8.action = .yes ∧
      e.follows check_282153c93621_8.basis check_282153c93621_8.action = .yes :=
  recorded_iff check_282153c93621_8 e
example : tests check_282153c93621_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
