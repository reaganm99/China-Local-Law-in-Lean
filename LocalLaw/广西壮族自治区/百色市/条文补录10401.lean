import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第二十条（节选）　鼓励专用停车场在满足本单位或者本住宅区停车需要的前提下，向社会开放，实行错时共享停车。
工作措施与目标分列核对
-/
def check_d8bfaac483b1_20 : Rule :=
  ⟨"", ["鼓励"], "专用停车场在满足本单位或者本住宅区停车需要的前提下，向社会开放，实行错时共享停车"⟩
theorem rule_d8bfaac483b1_20 (e : Evidence) (f : String → Fact) :
    ((review check_d8bfaac483b1_20 e).1 = .recorded ↔
      check_d8bfaac483b1_20.verbs ≠ [] ∧ e.scope check_d8bfaac483b1_20.context = .yes ∧
      e.sameSubject check_d8bfaac483b1_20.subject = .yes ∧
      ∀ v ∈ check_d8bfaac483b1_20.verbs, e.measure v check_d8bfaac483b1_20.subject = .yes) ∧
    review check_d8bfaac483b1_20 {e with outcome := f} = ((review check_d8bfaac483b1_20 e).1, f check_d8bfaac483b1_20.subject) :=
  ⟨recorded_iff check_d8bfaac483b1_20 e, outcome_independent check_d8bfaac483b1_20 e f⟩
example : tests check_d8bfaac483b1_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三十三条（节选）　鼓励和支持银行业金融机构提供适合芒果产业发展的金融产品和服务，加强芒果产业信贷支持。
两项措施逐项核对
-/
def check_ce0ed6dd129c_33 : Rule :=
  ⟨"", ["鼓励", "支持"], "银行业金融机构提供适合芒果产业发展的金融产品和服务，加强芒果产业信贷支持"⟩
theorem rule_ce0ed6dd129c_33 (e : Evidence) (f : String → Fact) :
    ((review check_ce0ed6dd129c_33 e).1 = .recorded ↔
      check_ce0ed6dd129c_33.verbs ≠ [] ∧ e.scope check_ce0ed6dd129c_33.context = .yes ∧
      e.sameSubject check_ce0ed6dd129c_33.subject = .yes ∧
      ∀ v ∈ check_ce0ed6dd129c_33.verbs, e.measure v check_ce0ed6dd129c_33.subject = .yes) ∧
    review check_ce0ed6dd129c_33 {e with outcome := f} = ((review check_ce0ed6dd129c_33 e).1, f check_ce0ed6dd129c_33.subject) :=
  ⟨recorded_iff check_ce0ed6dd129c_33 e, outcome_independent check_ce0ed6dd129c_33 e f⟩
example : tests check_ce0ed6dd129c_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
