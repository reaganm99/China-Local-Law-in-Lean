import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十八条（节选）　扬州经济技术开发区管理委员会依据本条例负责本区域的扬州古城保护工作。
明示办理依据和办理记录
-/
def check_234192e19514_48 : Rule :=
  ⟨"扬州经济技术开发区管理委员会", .standard, "依据本条例", "负责本区域的扬州古城保护工作"⟩
theorem rule_234192e19514_48 (e : Evidence) :
    review check_234192e19514_48 e = .recorded ↔ e.scope check_234192e19514_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_234192e19514_48 e = .yes ∧ e.record check_234192e19514_48.action = .yes ∧
      e.follows check_234192e19514_48.basis check_234192e19514_48.action = .yes :=
  recorded_iff check_234192e19514_48 e
example : tests check_234192e19514_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第四十六条（节选）　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会按照市人民政府的要求，做好本区域居家养老服务工作。
明示办理依据和办理记录
-/
def check_4c8ef561e37f_46 : Rule :=
  ⟨"扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会", .standard, "按照市人民政府的要求", "做好本区域居家养老服务工作"⟩
theorem rule_4c8ef561e37f_46 (e : Evidence) :
    review check_4c8ef561e37f_46 e = .recorded ↔ e.scope check_4c8ef561e37f_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c8ef561e37f_46 e = .yes ∧ e.record check_4c8ef561e37f_46.action = .yes ∧
      e.follows check_4c8ef561e37f_46.basis check_4c8ef561e37f_46.action = .yes :=
  recorded_iff check_4c8ef561e37f_46 e
example : tests check_4c8ef561e37f_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
