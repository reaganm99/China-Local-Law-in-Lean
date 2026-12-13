import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第二十一条（节选）　市、县（区）、乡（镇）人民政府鼓励支持公民、法人和其他组织以各种形式提供、参与或者支持留守儿童关爱保护工作。
工作措施与目标分列核对
-/
def check_6181c52bb955_21 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府", ["鼓励"], "支持公民、法人和其他组织以各种形式提供、参与或者支持留守儿童关爱保护工作"⟩
theorem rule_6181c52bb955_21 (e : Evidence) (f : String → Fact) :
    ((review check_6181c52bb955_21 e).1 = .recorded ↔
      check_6181c52bb955_21.verbs ≠ [] ∧ e.scope check_6181c52bb955_21.context = .yes ∧
      e.sameSubject check_6181c52bb955_21.subject = .yes ∧
      ∀ v ∈ check_6181c52bb955_21.verbs, e.measure v check_6181c52bb955_21.subject = .yes) ∧
    review check_6181c52bb955_21 {e with outcome := f} = ((review check_6181c52bb955_21 e).1, f check_6181c52bb955_21.subject) :=
  ⟨recorded_iff check_6181c52bb955_21 e, outcome_independent check_6181c52bb955_21 e f⟩
example : tests check_6181c52bb955_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第三十八条（节选）　鼓励村民委员会建立健全道德评议会、红白理事会等组织，推动完善村规民约，引导村民移风易俗，革除高额彩礼、人情攀比、薄养厚葬、铺张浪费等陈规陋习，促进形成文明乡风、良好家风、淳朴民风。
工作措施与目标分列核对
-/
def check_a64400ca802b_38 : Rule :=
  ⟨"", ["鼓励"], "村民委员会建立健全道德评议会、红白理事会等组织，推动完善村规民约，引导村民移风易俗，革除高额彩礼、人情攀比、薄养厚葬、铺张浪费等陈规陋习，促进形成文明乡风、良好家风、淳朴民风"⟩
theorem rule_a64400ca802b_38 (e : Evidence) (f : String → Fact) :
    ((review check_a64400ca802b_38 e).1 = .recorded ↔
      check_a64400ca802b_38.verbs ≠ [] ∧ e.scope check_a64400ca802b_38.context = .yes ∧
      e.sameSubject check_a64400ca802b_38.subject = .yes ∧
      ∀ v ∈ check_a64400ca802b_38.verbs, e.measure v check_a64400ca802b_38.subject = .yes) ∧
    review check_a64400ca802b_38 {e with outcome := f} = ((review check_a64400ca802b_38 e).1, f check_a64400ca802b_38.subject) :=
  ⟨recorded_iff check_a64400ca802b_38 e, outcome_independent check_a64400ca802b_38 e f⟩
example : tests check_a64400ca802b_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
