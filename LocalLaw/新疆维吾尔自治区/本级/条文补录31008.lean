import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第十四条（节选）　防洪工程建设实行项目法人、招标投标、工程监理和合同管理等制度。
制度实行的事项与前提
-/
def check_752bd0e5a611_14 : Rule :=
  ⟨"防洪工程建设", ["实行"], "项目法人、招标投标、工程监理和合同管理等制度"⟩
theorem rule_752bd0e5a611_14 (e : Evidence) (f : String → Fact) :
    ((review check_752bd0e5a611_14 e).1 = .recorded ↔
      check_752bd0e5a611_14.verbs ≠ [] ∧ e.scope check_752bd0e5a611_14.context = .yes ∧
      e.sameSubject check_752bd0e5a611_14.subject = .yes ∧
      ∀ v ∈ check_752bd0e5a611_14.verbs, e.measure v check_752bd0e5a611_14.subject = .yes) ∧
    review check_752bd0e5a611_14 {e with outcome := f} = ((review check_752bd0e5a611_14 e).1, f check_752bd0e5a611_14.subject) :=
  ⟨recorded_iff check_752bd0e5a611_14 e, outcome_independent check_752bd0e5a611_14 e f⟩
example : tests check_752bd0e5a611_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第八条（节选）　鼓励和支持防震减灾科学技术研究，推广应用先进的科学技术成果。
同一对象的两项工作措施分别核实
-/
def check_314815dd714e_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "防震减灾科学技术研究，推广应用先进的科学技术成果"⟩
theorem rule_314815dd714e_8 (e : Evidence) (f : String → Fact) :
    ((review check_314815dd714e_8 e).1 = .recorded ↔
      check_314815dd714e_8.verbs ≠ [] ∧ e.scope check_314815dd714e_8.context = .yes ∧
      e.sameSubject check_314815dd714e_8.subject = .yes ∧
      ∀ v ∈ check_314815dd714e_8.verbs, e.measure v check_314815dd714e_8.subject = .yes) ∧
    review check_314815dd714e_8 {e with outcome := f} = ((review check_314815dd714e_8 e).1, f check_314815dd714e_8.subject) :=
  ⟨recorded_iff check_314815dd714e_8 e, outcome_independent check_314815dd714e_8 e f⟩
example : tests check_314815dd714e_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
