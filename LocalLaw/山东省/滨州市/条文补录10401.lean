import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第十四条（节选）　市、县（市、区）人民政府有关部门应当制定政务服务事项清单及办理指南，明确事项名称、设定依据、申请条件、申请材料、办理机构、投诉渠道等信息，并向社会公布。
工作措施与目标分列核对
-/
def check_fa8180bf238a_14 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门应当", ["制定"], "政务服务事项清单及办理指南，明确事项名称、设定依据、申请条件、申请材料、办理机构、投诉渠道等信息，并向社会公布"⟩
theorem rule_fa8180bf238a_14 (e : Evidence) (f : String → Fact) :
    ((review check_fa8180bf238a_14 e).1 = .recorded ↔
      check_fa8180bf238a_14.verbs ≠ [] ∧ e.scope check_fa8180bf238a_14.context = .yes ∧
      e.sameSubject check_fa8180bf238a_14.subject = .yes ∧
      ∀ v ∈ check_fa8180bf238a_14.verbs, e.measure v check_fa8180bf238a_14.subject = .yes) ∧
    review check_fa8180bf238a_14 {e with outcome := f} = ((review check_fa8180bf238a_14 e).1, f check_fa8180bf238a_14.subject) :=
  ⟨recorded_iff check_fa8180bf238a_14 e, outcome_independent check_fa8180bf238a_14 e f⟩
example : tests check_fa8180bf238a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第八十条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_de3dc0281809_80 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_de3dc0281809_80 (e : Evidence) (f : String → Fact) :
    ((review check_de3dc0281809_80 e).1 = .recorded ↔
      check_de3dc0281809_80.verbs ≠ [] ∧ e.scope check_de3dc0281809_80.context = .yes ∧
      e.sameSubject check_de3dc0281809_80.subject = .yes ∧
      ∀ v ∈ check_de3dc0281809_80.verbs, e.measure v check_de3dc0281809_80.subject = .yes) ∧
    review check_de3dc0281809_80 {e with outcome := f} = ((review check_de3dc0281809_80 e).1, f check_de3dc0281809_80.subject) :=
  ⟨recorded_iff check_de3dc0281809_80 e, outcome_independent check_de3dc0281809_80 e f⟩
example : tests check_de3dc0281809_80 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十七条（节选）　市、县（区）人民政府应当建立健全帮扶制度，对生活有困难的文明行为先进人物给予帮扶。
工作措施与目标分列核对
-/
def check_381d90849260_27 : Rule :=
  ⟨"市、县（区）人民政府应当", ["建立"], "健全帮扶制度，对生活有困难的文明行为先进人物给予帮扶"⟩
theorem rule_381d90849260_27 (e : Evidence) (f : String → Fact) :
    ((review check_381d90849260_27 e).1 = .recorded ↔
      check_381d90849260_27.verbs ≠ [] ∧ e.scope check_381d90849260_27.context = .yes ∧
      e.sameSubject check_381d90849260_27.subject = .yes ∧
      ∀ v ∈ check_381d90849260_27.verbs, e.measure v check_381d90849260_27.subject = .yes) ∧
    review check_381d90849260_27 {e with outcome := f} = ((review check_381d90849260_27 e).1, f check_381d90849260_27.subject) :=
  ⟨recorded_iff check_381d90849260_27 e, outcome_independent check_381d90849260_27 e f⟩
example : tests check_381d90849260_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
