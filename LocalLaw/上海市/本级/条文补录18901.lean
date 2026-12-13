import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二条（节选）　常务委员会行使监督职权的程序，适用监督法和本条例。
专门事项的工作原则与地方行动
-/
def check_c63def2813fc_2 : Rule :=
  ⟨"常务委员会", ["行使"], "监督职权的程序，适用监督法和本条例"⟩
theorem rule_c63def2813fc_2 (e : Evidence) (f : String → Fact) :
    ((review check_c63def2813fc_2 e).1 = .recorded ↔
      check_c63def2813fc_2.verbs ≠ [] ∧ e.scope check_c63def2813fc_2.context = .yes ∧
      e.sameSubject check_c63def2813fc_2.subject = .yes ∧
      ∀ v ∈ check_c63def2813fc_2.verbs, e.measure v check_c63def2813fc_2.subject = .yes) ∧
    review check_c63def2813fc_2 {e with outcome := f} = ((review check_c63def2813fc_2 e).1, f check_c63def2813fc_2.subject) :=
  ⟨recorded_iff check_c63def2813fc_2 e, outcome_independent check_c63def2813fc_2 e f⟩
example : tests check_c63def2813fc_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第二十条（节选）　本市保障妇女享有与男子平等的人身和人格权益。
专门事项的工作原则与地方行动
-/
def check_60170d42a2fb_20 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的人身和人格权益"⟩
theorem rule_60170d42a2fb_20 (e : Evidence) (f : String → Fact) :
    ((review check_60170d42a2fb_20 e).1 = .recorded ↔
      check_60170d42a2fb_20.verbs ≠ [] ∧ e.scope check_60170d42a2fb_20.context = .yes ∧
      e.sameSubject check_60170d42a2fb_20.subject = .yes ∧
      ∀ v ∈ check_60170d42a2fb_20.verbs, e.measure v check_60170d42a2fb_20.subject = .yes) ∧
    review check_60170d42a2fb_20 {e with outcome := f} = ((review check_60170d42a2fb_20 e).1, f check_60170d42a2fb_20.subject) :=
  ⟨recorded_iff check_60170d42a2fb_20 e, outcome_independent check_60170d42a2fb_20 e f⟩
example : tests check_60170d42a2fb_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三十五条（节选）　本市保障妇女享有与男子平等的文化教育权利。
专门事项的工作原则与地方行动
-/
def check_60170d42a2fb_35 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的文化教育权利"⟩
theorem rule_60170d42a2fb_35 (e : Evidence) (f : String → Fact) :
    ((review check_60170d42a2fb_35 e).1 = .recorded ↔
      check_60170d42a2fb_35.verbs ≠ [] ∧ e.scope check_60170d42a2fb_35.context = .yes ∧
      e.sameSubject check_60170d42a2fb_35.subject = .yes ∧
      ∀ v ∈ check_60170d42a2fb_35.verbs, e.measure v check_60170d42a2fb_35.subject = .yes) ∧
    review check_60170d42a2fb_35 {e with outcome := f} = ((review check_60170d42a2fb_35 e).1, f check_60170d42a2fb_35.subject) :=
  ⟨recorded_iff check_60170d42a2fb_35 e, outcome_independent check_60170d42a2fb_35 e f⟩
example : tests check_60170d42a2fb_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第五十三条（节选）　本市保障妇女享有与男子平等的婚姻家庭权利。
专门事项的工作原则与地方行动
-/
def check_60170d42a2fb_53 : Rule :=
  ⟨"本市", ["保障"], "妇女享有与男子平等的婚姻家庭权利"⟩
theorem rule_60170d42a2fb_53 (e : Evidence) (f : String → Fact) :
    ((review check_60170d42a2fb_53 e).1 = .recorded ↔
      check_60170d42a2fb_53.verbs ≠ [] ∧ e.scope check_60170d42a2fb_53.context = .yes ∧
      e.sameSubject check_60170d42a2fb_53.subject = .yes ∧
      ∀ v ∈ check_60170d42a2fb_53.verbs, e.measure v check_60170d42a2fb_53.subject = .yes) ∧
    review check_60170d42a2fb_53 {e with outcome := f} = ((review check_60170d42a2fb_53 e).1, f check_60170d42a2fb_53.subject) :=
  ⟨recorded_iff check_60170d42a2fb_53 e, outcome_independent check_60170d42a2fb_53 e f⟩
example : tests check_60170d42a2fb_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三十七条（节选）　工会协助人民政府和有关单位做好离休、退休人员的工作，关心其生活，维护其合法权益。
专门事项的工作原则与地方行动
-/
def check_104aa92e6ec7_37 : Rule :=
  ⟨"工会", ["协助"], "人民政府和有关单位做好离休、退休人员的工作，关心其生活，维护其合法权益"⟩
theorem rule_104aa92e6ec7_37 (e : Evidence) (f : String → Fact) :
    ((review check_104aa92e6ec7_37 e).1 = .recorded ↔
      check_104aa92e6ec7_37.verbs ≠ [] ∧ e.scope check_104aa92e6ec7_37.context = .yes ∧
      e.sameSubject check_104aa92e6ec7_37.subject = .yes ∧
      ∀ v ∈ check_104aa92e6ec7_37.verbs, e.measure v check_104aa92e6ec7_37.subject = .yes) ∧
    review check_104aa92e6ec7_37 {e with outcome := f} = ((review check_104aa92e6ec7_37 e).1, f check_104aa92e6ec7_37.subject) :=
  ⟨recorded_iff check_104aa92e6ec7_37 e, outcome_independent check_104aa92e6ec7_37 e f⟩
example : tests check_104aa92e6ec7_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第六条（节选）　人民法院履行审判职能，依法审理涉及未成年人的犯罪案件。
专门事项的工作原则与地方行动
-/
def check_861079669184_6 : Rule :=
  ⟨"人民法院", ["履行"], "审判职能，依法审理涉及未成年人的犯罪案件"⟩
theorem rule_861079669184_6 (e : Evidence) (f : String → Fact) :
    ((review check_861079669184_6 e).1 = .recorded ↔
      check_861079669184_6.verbs ≠ [] ∧ e.scope check_861079669184_6.context = .yes ∧
      e.sameSubject check_861079669184_6.subject = .yes ∧
      ∀ v ∈ check_861079669184_6.verbs, e.measure v check_861079669184_6.subject = .yes) ∧
    review check_861079669184_6 {e with outcome := f} = ((review check_861079669184_6 e).1, f check_861079669184_6.subject) :=
  ⟨recorded_iff check_861079669184_6 e, outcome_independent check_861079669184_6 e f⟩
example : tests check_861079669184_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
