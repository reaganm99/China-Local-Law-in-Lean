import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二十八条（节选）　常务委员会全体会议听取自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院的工作报告；
专门事项的工作原则与地方行动
-/
def check_f9fdba8a2601_28 : Rule :=
  ⟨"常务委员会全体会议", ["听取"], "自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院的工作报告"⟩
theorem rule_f9fdba8a2601_28 (e : Evidence) (f : String → Fact) :
    ((review check_f9fdba8a2601_28 e).1 = .recorded ↔
      check_f9fdba8a2601_28.verbs ≠ [] ∧ e.scope check_f9fdba8a2601_28.context = .yes ∧
      e.sameSubject check_f9fdba8a2601_28.subject = .yes ∧
      ∀ v ∈ check_f9fdba8a2601_28.verbs, e.measure v check_f9fdba8a2601_28.subject = .yes) ∧
    review check_f9fdba8a2601_28 {e with outcome := f} = ((review check_f9fdba8a2601_28 e).1, f check_f9fdba8a2601_28.subject) :=
  ⟨recorded_iff check_f9fdba8a2601_28 e, outcome_independent check_f9fdba8a2601_28 e f⟩
example : tests check_f9fdba8a2601_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二条（节选）　常务委员会行使监督职权的程序，适用监督法和本办法。
专门事项的工作原则与地方行动
-/
def check_6b08f83b555a_2 : Rule :=
  ⟨"常务委员会", ["行使"], "监督职权的程序，适用监督法和本办法"⟩
theorem rule_6b08f83b555a_2 (e : Evidence) (f : String → Fact) :
    ((review check_6b08f83b555a_2 e).1 = .recorded ↔
      check_6b08f83b555a_2.verbs ≠ [] ∧ e.scope check_6b08f83b555a_2.context = .yes ∧
      e.sameSubject check_6b08f83b555a_2.subject = .yes ∧
      ∀ v ∈ check_6b08f83b555a_2.verbs, e.measure v check_6b08f83b555a_2.subject = .yes) ∧
    review check_6b08f83b555a_2 {e with outcome := f} = ((review check_6b08f83b555a_2 e).1, f check_6b08f83b555a_2.subject) :=
  ⟨recorded_iff check_6b08f83b555a_2 e, outcome_independent check_6b08f83b555a_2 e f⟩
example : tests check_6b08f83b555a_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内畜禽屠宰监督管理工作。
专门事项的工作原则与地方行动
-/
def check_fa1568400a61_5 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", ["负责"], "本行政区域内畜禽屠宰监督管理工作"⟩
theorem rule_fa1568400a61_5 (e : Evidence) (f : String → Fact) :
    ((review check_fa1568400a61_5 e).1 = .recorded ↔
      check_fa1568400a61_5.verbs ≠ [] ∧ e.scope check_fa1568400a61_5.context = .yes ∧
      e.sameSubject check_fa1568400a61_5.subject = .yes ∧
      ∀ v ∈ check_fa1568400a61_5.verbs, e.measure v check_fa1568400a61_5.subject = .yes) ∧
    review check_fa1568400a61_5 {e with outcome := f} = ((review check_fa1568400a61_5 e).1, f check_fa1568400a61_5.subject) :=
  ⟨recorded_iff check_fa1568400a61_5 e, outcome_independent check_fa1568400a61_5 e f⟩
example : tests check_fa1568400a61_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第五条（节选）　各级矛盾纠纷多元化解工作领导机构负责统筹谋划、组织协调、推动落实矛盾纠纷多元化解工作，建立健全矛盾纠纷多元化解工作机制和风险防范机制，督促矛盾纠纷调处化解平台规范运行。
专门事项的工作原则与地方行动
-/
def check_ddd6bba47abd_5 : Rule :=
  ⟨"各级矛盾纠纷多元化解工作领导机构", ["负责"], "统筹谋划、组织协调、推动落实矛盾纠纷多元化解工作，建立健全矛盾纠纷多元化解工作机制和风险防范机制，督促矛盾纠纷调处化解平台规范运行"⟩
theorem rule_ddd6bba47abd_5 (e : Evidence) (f : String → Fact) :
    ((review check_ddd6bba47abd_5 e).1 = .recorded ↔
      check_ddd6bba47abd_5.verbs ≠ [] ∧ e.scope check_ddd6bba47abd_5.context = .yes ∧
      e.sameSubject check_ddd6bba47abd_5.subject = .yes ∧
      ∀ v ∈ check_ddd6bba47abd_5.verbs, e.measure v check_ddd6bba47abd_5.subject = .yes) ∧
    review check_ddd6bba47abd_5 {e with outcome := f} = ((review check_ddd6bba47abd_5 e).1, f check_ddd6bba47abd_5.subject) :=
  ⟨recorded_iff check_ddd6bba47abd_5 e, outcome_independent check_ddd6bba47abd_5 e f⟩
example : tests check_ddd6bba47abd_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
