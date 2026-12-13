import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_e40e3e9871ba_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_e40e3e9871ba_5 (e : Evidence) (f : String → Fact) :
    ((review check_e40e3e9871ba_5 e).1 = .recorded ↔
      check_e40e3e9871ba_5.verbs ≠ [] ∧ e.scope check_e40e3e9871ba_5.context = .yes ∧
      e.sameSubject check_e40e3e9871ba_5.subject = .yes ∧
      ∀ v ∈ check_e40e3e9871ba_5.verbs, e.measure v check_e40e3e9871ba_5.subject = .yes) ∧
    review check_e40e3e9871ba_5 {e with outcome := f} = ((review check_e40e3e9871ba_5 e).1, f check_e40e3e9871ba_5.subject) :=
  ⟨recorded_iff check_e40e3e9871ba_5 e, outcome_independent check_e40e3e9871ba_5 e f⟩
example : tests check_e40e3e9871ba_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三十二条（节选）　本市提倡环保驾驶，鼓励机动车驾驶人在不影响道路通行且需停车三分钟以上的情况下熄灭发动机，减少大气污染物的排放。
工作措施与目标分列核对
-/
def check_50618bb65177_32 : Rule :=
  ⟨"本市", ["提倡"], "环保驾驶，鼓励机动车驾驶人在不影响道路通行且需停车三分钟以上的情况下熄灭发动机，减少大气污染物的排放"⟩
theorem rule_50618bb65177_32 (e : Evidence) (f : String → Fact) :
    ((review check_50618bb65177_32 e).1 = .recorded ↔
      check_50618bb65177_32.verbs ≠ [] ∧ e.scope check_50618bb65177_32.context = .yes ∧
      e.sameSubject check_50618bb65177_32.subject = .yes ∧
      ∀ v ∈ check_50618bb65177_32.verbs, e.measure v check_50618bb65177_32.subject = .yes) ∧
    review check_50618bb65177_32 {e with outcome := f} = ((review check_50618bb65177_32 e).1, f check_50618bb65177_32.subject) :=
  ⟨recorded_iff check_50618bb65177_32 e, outcome_independent check_50618bb65177_32 e f⟩
example : tests check_50618bb65177_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第二十条（节选）　社区居民委员会（村民委员会）的党组织鼓励和支持党员业主通过法定程序成为业主代表、物业管理委员会成员、业主委员会成员，充分发挥模范带头作用，依法履行职责。
两项措施逐项核对
-/
def check_1688784fbd3c_20 : Rule :=
  ⟨"社区居民委员会（村民委员会）的党组织", ["鼓励", "支持"], "党员业主通过法定程序成为业主代表、物业管理委员会成员、业主委员会成员，充分发挥模范带头作用，依法履行职责"⟩
theorem rule_1688784fbd3c_20 (e : Evidence) (f : String → Fact) :
    ((review check_1688784fbd3c_20 e).1 = .recorded ↔
      check_1688784fbd3c_20.verbs ≠ [] ∧ e.scope check_1688784fbd3c_20.context = .yes ∧
      e.sameSubject check_1688784fbd3c_20.subject = .yes ∧
      ∀ v ∈ check_1688784fbd3c_20.verbs, e.measure v check_1688784fbd3c_20.subject = .yes) ∧
    review check_1688784fbd3c_20 {e with outcome := f} = ((review check_1688784fbd3c_20 e).1, f check_1688784fbd3c_20.subject) :=
  ⟨recorded_iff check_1688784fbd3c_20 e, outcome_independent check_1688784fbd3c_20 e f⟩
example : tests check_1688784fbd3c_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第八条（节选）　鼓励广播、电视、报刊、互联网等媒体开设栏目，宣传田字型基层治理创新做法，营造全社会关心、支持、参与基层治理的良好氛围。
工作措施与目标分列核对
-/
def check_a6cc13ee45bf_8 : Rule :=
  ⟨"", ["鼓励"], "广播、电视、报刊、互联网等媒体开设栏目，宣传田字型基层治理创新做法，营造全社会关心、支持、参与基层治理的良好氛围"⟩
theorem rule_a6cc13ee45bf_8 (e : Evidence) (f : String → Fact) :
    ((review check_a6cc13ee45bf_8 e).1 = .recorded ↔
      check_a6cc13ee45bf_8.verbs ≠ [] ∧ e.scope check_a6cc13ee45bf_8.context = .yes ∧
      e.sameSubject check_a6cc13ee45bf_8.subject = .yes ∧
      ∀ v ∈ check_a6cc13ee45bf_8.verbs, e.measure v check_a6cc13ee45bf_8.subject = .yes) ∧
    review check_a6cc13ee45bf_8 {e with outcome := f} = ((review check_a6cc13ee45bf_8 e).1, f check_a6cc13ee45bf_8.subject) :=
  ⟨recorded_iff check_a6cc13ee45bf_8 e, outcome_independent check_a6cc13ee45bf_8 e f⟩
example : tests check_a6cc13ee45bf_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三条（节选）　本市实施创新驱动发展战略，坚持自主创新、支撑发展、重点跨越、引领未来的方针，构建科技创新体系。
工作措施与目标分列核对
-/
def check_7e245bdd920b_3 : Rule :=
  ⟨"本市", ["实施"], "创新驱动发展战略，坚持自主创新、支撑发展、重点跨越、引领未来的方针，构建科技创新体系"⟩
theorem rule_7e245bdd920b_3 (e : Evidence) (f : String → Fact) :
    ((review check_7e245bdd920b_3 e).1 = .recorded ↔
      check_7e245bdd920b_3.verbs ≠ [] ∧ e.scope check_7e245bdd920b_3.context = .yes ∧
      e.sameSubject check_7e245bdd920b_3.subject = .yes ∧
      ∀ v ∈ check_7e245bdd920b_3.verbs, e.measure v check_7e245bdd920b_3.subject = .yes) ∧
    review check_7e245bdd920b_3 {e with outcome := f} = ((review check_7e245bdd920b_3 e).1, f check_7e245bdd920b_3.subject) :=
  ⟨recorded_iff check_7e245bdd920b_3 e, outcome_independent check_7e245bdd920b_3 e f⟩
example : tests check_7e245bdd920b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四十三条（节选）　市、县（区）科学技术、财政等行政主管部门，建立和完善科学技术经费投入绩效评估机制。
两项措施逐项核对
-/
def check_7e245bdd920b_43 : Rule :=
  ⟨"市、县（区）科学技术、财政等行政主管部门，", ["建立", "完善"], "科学技术经费投入绩效评估机制"⟩
theorem rule_7e245bdd920b_43 (e : Evidence) (f : String → Fact) :
    ((review check_7e245bdd920b_43 e).1 = .recorded ↔
      check_7e245bdd920b_43.verbs ≠ [] ∧ e.scope check_7e245bdd920b_43.context = .yes ∧
      e.sameSubject check_7e245bdd920b_43.subject = .yes ∧
      ∀ v ∈ check_7e245bdd920b_43.verbs, e.measure v check_7e245bdd920b_43.subject = .yes) ∧
    review check_7e245bdd920b_43 {e with outcome := f} = ((review check_7e245bdd920b_43 e).1, f check_7e245bdd920b_43.subject) :=
  ⟨recorded_iff check_7e245bdd920b_43 e, outcome_independent check_7e245bdd920b_43 e f⟩
example : tests check_7e245bdd920b_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
