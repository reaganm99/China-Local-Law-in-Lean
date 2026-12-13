import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十一条（节选）　供热价格实行政府定价，自治州、县（市）人民政府按照价格法进行定价，并向社会公布。
制度和政策行动的记录与成效分核
-/
def check_81004d15fdac_21 : Rule :=
  ⟨"供热价格", ["实行"], "政府定价，自治州、县（市）人民政府按照价格法进行定价，并向社会公布"⟩
theorem rule_81004d15fdac_21 (e : Evidence) (f : String → Fact) :
    ((review check_81004d15fdac_21 e).1 = .recorded ↔
      check_81004d15fdac_21.verbs ≠ [] ∧ e.scope check_81004d15fdac_21.context = .yes ∧
      e.sameSubject check_81004d15fdac_21.subject = .yes ∧
      ∀ v ∈ check_81004d15fdac_21.verbs, e.measure v check_81004d15fdac_21.subject = .yes) ∧
    review check_81004d15fdac_21 {e with outcome := f} = ((review check_81004d15fdac_21 e).1, f check_81004d15fdac_21.subject) :=
  ⟨recorded_iff check_81004d15fdac_21 e, outcome_independent check_81004d15fdac_21 e f⟩
example : tests check_81004d15fdac_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四条（节选）　养犬管理实行政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_3ff74e0b5e16_4 : Rule :=
  ⟨"养犬管理", ["实行"], "政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_3ff74e0b5e16_4 (e : Evidence) (f : String → Fact) :
    ((review check_3ff74e0b5e16_4 e).1 = .recorded ↔
      check_3ff74e0b5e16_4.verbs ≠ [] ∧ e.scope check_3ff74e0b5e16_4.context = .yes ∧
      e.sameSubject check_3ff74e0b5e16_4.subject = .yes ∧
      ∀ v ∈ check_3ff74e0b5e16_4.verbs, e.measure v check_3ff74e0b5e16_4.subject = .yes) ∧
    review check_3ff74e0b5e16_4 {e with outcome := f} = ((review check_3ff74e0b5e16_4 e).1, f check_3ff74e0b5e16_4.subject) :=
  ⟨recorded_iff check_3ff74e0b5e16_4 e, outcome_independent check_3ff74e0b5e16_4 e f⟩
example : tests check_3ff74e0b5e16_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第六条（节选）　古树名木保护管理坚持政府主导、属地管理、依法保护、原地保护、科学管护、社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_c4951651c347_6 : Rule :=
  ⟨"古树名木保护管理", ["坚持"], "政府主导、属地管理、依法保护、原地保护、科学管护、社会参与的原则"⟩
theorem rule_c4951651c347_6 (e : Evidence) (f : String → Fact) :
    ((review check_c4951651c347_6 e).1 = .recorded ↔
      check_c4951651c347_6.verbs ≠ [] ∧ e.scope check_c4951651c347_6.context = .yes ∧
      e.sameSubject check_c4951651c347_6.subject = .yes ∧
      ∀ v ∈ check_c4951651c347_6.verbs, e.measure v check_c4951651c347_6.subject = .yes) ∧
    review check_c4951651c347_6 {e with outcome := f} = ((review check_c4951651c347_6 e).1, f check_c4951651c347_6.subject) :=
  ⟨recorded_iff check_c4951651c347_6 e, outcome_independent check_c4951651c347_6 e f⟩
example : tests check_c4951651c347_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二十五条（节选）　古树名木实行科学养护。
制度和政策行动的记录与成效分核
-/
def check_c4951651c347_25 : Rule :=
  ⟨"古树名木", ["实行"], "科学养护"⟩
theorem rule_c4951651c347_25 (e : Evidence) (f : String → Fact) :
    ((review check_c4951651c347_25 e).1 = .recorded ↔
      check_c4951651c347_25.verbs ≠ [] ∧ e.scope check_c4951651c347_25.context = .yes ∧
      e.sameSubject check_c4951651c347_25.subject = .yes ∧
      ∀ v ∈ check_c4951651c347_25.verbs, e.measure v check_c4951651c347_25.subject = .yes) ∧
    review check_c4951651c347_25 {e with outcome := f} = ((review check_c4951651c347_25 e).1, f check_c4951651c347_25.subject) :=
  ⟨recorded_iff check_c4951651c347_25 e, outcome_independent check_c4951651c347_25 e f⟩
example : tests check_c4951651c347_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第四条（节选）　机动车停车管理遵循政府主导、统筹规划、市场调节、社会参与、共建共享、便民利民、科学管理、协作共治的原则。
制度和政策行动的记录与成效分核
-/
def check_2801b7164ddf_4 : Rule :=
  ⟨"机动车停车管理", ["遵循"], "政府主导、统筹规划、市场调节、社会参与、共建共享、便民利民、科学管理、协作共治的原则"⟩
theorem rule_2801b7164ddf_4 (e : Evidence) (f : String → Fact) :
    ((review check_2801b7164ddf_4 e).1 = .recorded ↔
      check_2801b7164ddf_4.verbs ≠ [] ∧ e.scope check_2801b7164ddf_4.context = .yes ∧
      e.sameSubject check_2801b7164ddf_4.subject = .yes ∧
      ∀ v ∈ check_2801b7164ddf_4.verbs, e.measure v check_2801b7164ddf_4.subject = .yes) ∧
    review check_2801b7164ddf_4 {e with outcome := f} = ((review check_2801b7164ddf_4 e).1, f check_2801b7164ddf_4.subject) :=
  ⟨recorded_iff check_2801b7164ddf_4 e, outcome_independent check_2801b7164ddf_4 e f⟩
example : tests check_2801b7164ddf_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
