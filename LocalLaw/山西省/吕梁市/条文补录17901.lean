import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第四条（节选）　古树名木保护坚持政府主导、社会参与、属地管理、全面保护、科学管护的原则。
制度和政策行动的记录与成效分核
-/
def check_b1187f136563_4 : Rule :=
  ⟨"古树名木保护", ["坚持"], "政府主导、社会参与、属地管理、全面保护、科学管护的原则"⟩
theorem rule_b1187f136563_4 (e : Evidence) (f : String → Fact) :
    ((review check_b1187f136563_4 e).1 = .recorded ↔
      check_b1187f136563_4.verbs ≠ [] ∧ e.scope check_b1187f136563_4.context = .yes ∧
      e.sameSubject check_b1187f136563_4.subject = .yes ∧
      ∀ v ∈ check_b1187f136563_4.verbs, e.measure v check_b1187f136563_4.subject = .yes) ∧
    review check_b1187f136563_4 {e with outcome := f} = ((review check_b1187f136563_4 e).1, f check_b1187f136563_4.subject) :=
  ⟨recorded_iff check_b1187f136563_4 e, outcome_independent check_b1187f136563_4 e f⟩
example : tests check_b1187f136563_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第三条（节选）　大气污染防治以改善大气环境质量为目标，坚持源头预防、综合治理、防治结合、政府主导、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_b0b99f4349c8_3 : Rule :=
  ⟨"大气污染防治以改善大气环境质量为目标，", ["坚持"], "源头预防、综合治理、防治结合、政府主导、公众参与、损害担责的原则"⟩
theorem rule_b0b99f4349c8_3 (e : Evidence) (f : String → Fact) :
    ((review check_b0b99f4349c8_3 e).1 = .recorded ↔
      check_b0b99f4349c8_3.verbs ≠ [] ∧ e.scope check_b0b99f4349c8_3.context = .yes ∧
      e.sameSubject check_b0b99f4349c8_3.subject = .yes ∧
      ∀ v ∈ check_b0b99f4349c8_3.verbs, e.measure v check_b0b99f4349c8_3.subject = .yes) ∧
    review check_b0b99f4349c8_3 {e with outcome := f} = ((review check_b0b99f4349c8_3 e).1, f check_b0b99f4349c8_3.subject) :=
  ⟨recorded_iff check_b0b99f4349c8_3 e, outcome_independent check_b0b99f4349c8_3 e f⟩
example : tests check_b0b99f4349c8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第二十五条（节选）　8.道路清扫实行低尘作业方式，保持道路清洁；
制度和政策行动的记录与成效分核
-/
def check_c3575f281dbf_25 : Rule :=
  ⟨"8.道路清扫", ["实行"], "低尘作业方式，保持道路清洁"⟩
theorem rule_c3575f281dbf_25 (e : Evidence) (f : String → Fact) :
    ((review check_c3575f281dbf_25 e).1 = .recorded ↔
      check_c3575f281dbf_25.verbs ≠ [] ∧ e.scope check_c3575f281dbf_25.context = .yes ∧
      e.sameSubject check_c3575f281dbf_25.subject = .yes ∧
      ∀ v ∈ check_c3575f281dbf_25.verbs, e.measure v check_c3575f281dbf_25.subject = .yes) ∧
    review check_c3575f281dbf_25 {e with outcome := f} = ((review check_c3575f281dbf_25 e).1, f check_c3575f281dbf_25.subject) :=
  ⟨recorded_iff check_c3575f281dbf_25 e, outcome_independent check_c3575f281dbf_25 e f⟩
example : tests check_c3575f281dbf_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十六条（节选）　崇尚健康饮食，反对餐饮浪费，倡导文明就餐，使用公筷公勺，分餐进食，适量点餐取餐，不浪费食物，不酗酒闹事。
制度和政策行动的记录与成效分核
-/
def check_bc072e6bf9dd_26 : Rule :=
  ⟨"崇尚健康饮食，反对餐饮浪费，", ["倡导"], "文明就餐，使用公筷公勺，分餐进食，适量点餐取餐，不浪费食物，不酗酒闹事"⟩
theorem rule_bc072e6bf9dd_26 (e : Evidence) (f : String → Fact) :
    ((review check_bc072e6bf9dd_26 e).1 = .recorded ↔
      check_bc072e6bf9dd_26.verbs ≠ [] ∧ e.scope check_bc072e6bf9dd_26.context = .yes ∧
      e.sameSubject check_bc072e6bf9dd_26.subject = .yes ∧
      ∀ v ∈ check_bc072e6bf9dd_26.verbs, e.measure v check_bc072e6bf9dd_26.subject = .yes) ∧
    review check_bc072e6bf9dd_26 {e with outcome := f} = ((review check_bc072e6bf9dd_26 e).1, f check_bc072e6bf9dd_26.subject) :=
  ⟨recorded_iff check_bc072e6bf9dd_26 e, outcome_independent check_bc072e6bf9dd_26 e f⟩
example : tests check_bc072e6bf9dd_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第六条（节选）　市、县、乡实行河长制，分级分段组织领导本行政区域内河流、湿地、水库、渠道等水资源保护和水域岸线管理、水污染防治、水环境治理、水生态修复、水风险防控等工作。
制度和政策行动的记录与成效分核
-/
def check_f9920f949fbf_6 : Rule :=
  ⟨"市、县、乡", ["实行"], "河长制，分级分段组织领导本行政区域内河流、湿地、水库、渠道等水资源保护和水域岸线管理、水污染防治、水环境治理、水生态修复、水风险防控等工作"⟩
theorem rule_f9920f949fbf_6 (e : Evidence) (f : String → Fact) :
    ((review check_f9920f949fbf_6 e).1 = .recorded ↔
      check_f9920f949fbf_6.verbs ≠ [] ∧ e.scope check_f9920f949fbf_6.context = .yes ∧
      e.sameSubject check_f9920f949fbf_6.subject = .yes ∧
      ∀ v ∈ check_f9920f949fbf_6.verbs, e.measure v check_f9920f949fbf_6.subject = .yes) ∧
    review check_f9920f949fbf_6 {e with outcome := f} = ((review check_f9920f949fbf_6 e).1, f check_f9920f949fbf_6.subject) :=
  ⟨recorded_iff check_f9920f949fbf_6 e, outcome_independent check_f9920f949fbf_6 e f⟩
example : tests check_f9920f949fbf_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
