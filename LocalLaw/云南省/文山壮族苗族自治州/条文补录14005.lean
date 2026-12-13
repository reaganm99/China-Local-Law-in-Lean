import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第十条（节选）　村（居）民委员会、村（居）民小组负责辖区范围内的清洁工作，组织本区域村（居）民按照规定实施垃圾源头减量、分类投放，开展村道路、广场、沟渠、河流、公厕等公共区域的环境整治和净化绿化美化亮化工作。
明示办理依据和办理记录
-/
def check_f9aa647760df_10 : Rule :=
  ⟨"村（居）民委员会、村（居）民小组负责辖区范围内的清洁工作，组织本区域村（居）民", .standard, "按照规定", "实施垃圾源头减量、分类投放，开展村道路、广场、沟渠、河流、公厕等公共区域的环境整治和净化绿化美化亮化工作"⟩
theorem rule_f9aa647760df_10 (e : Evidence) :
    review check_f9aa647760df_10 e = .recorded ↔ e.scope check_f9aa647760df_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f9aa647760df_10 e = .yes ∧ e.record check_f9aa647760df_10.action = .yes ∧
      e.follows check_f9aa647760df_10.basis check_f9aa647760df_10.action = .yes :=
  recorded_iff check_f9aa647760df_10 e
example : tests check_f9aa647760df_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第十一条（节选）　村（居）民负责其住宅庭院、房前屋后、承包田地、山林、果园、池塘、沟渠等的清洁工作，按照规定处理垃圾、污水、废弃物等，保持环境卫生清洁。
明示办理依据和办理记录
-/
def check_f9aa647760df_11 : Rule :=
  ⟨"村（居）民负责其住宅庭院、房前屋后、承包田地、山林、果园、池塘、沟渠等的清洁工作，", .standard, "按照规定", "处理垃圾、污水、废弃物等，保持环境卫生清洁"⟩
theorem rule_f9aa647760df_11 (e : Evidence) :
    review check_f9aa647760df_11 e = .recorded ↔ e.scope check_f9aa647760df_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f9aa647760df_11 e = .yes ∧ e.record check_f9aa647760df_11.action = .yes ∧
      e.follows check_f9aa647760df_11.basis check_f9aa647760df_11.action = .yes :=
  recorded_iff check_f9aa647760df_11 e
example : tests check_f9aa647760df_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
