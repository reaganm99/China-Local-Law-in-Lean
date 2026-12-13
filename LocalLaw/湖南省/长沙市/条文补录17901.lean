import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第六条（节选）　管委会实行任期制，每届任期5年。
制度和政策行动的记录与成效分核
-/
def check_1d3b17c1168b_6 : Rule :=
  ⟨"管委会", ["实行"], "任期制，每届任期5年"⟩
theorem rule_1d3b17c1168b_6 (e : Evidence) (f : String → Fact) :
    ((review check_1d3b17c1168b_6 e).1 = .recorded ↔
      check_1d3b17c1168b_6.verbs ≠ [] ∧ e.scope check_1d3b17c1168b_6.context = .yes ∧
      e.sameSubject check_1d3b17c1168b_6.subject = .yes ∧
      ∀ v ∈ check_1d3b17c1168b_6.verbs, e.measure v check_1d3b17c1168b_6.subject = .yes) ∧
    review check_1d3b17c1168b_6 {e with outcome := f} = ((review check_1d3b17c1168b_6 e).1, f check_1d3b17c1168b_6.subject) :=
  ⟨recorded_iff check_1d3b17c1168b_6 e, outcome_independent check_1d3b17c1168b_6 e f⟩
example : tests check_1d3b17c1168b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第二十二条（节选）　村民建设住宅，鼓励选择建筑技能培训合格的建筑工匠或者有资质的建筑施工企业施工，并签订书面施工合同，明确双方权利和义务。
制度和政策行动的记录与成效分核
-/
def check_3b7e8ad42dc8_22 : Rule :=
  ⟨"村民建设住宅，", ["鼓励"], "选择建筑技能培训合格的建筑工匠或者有资质的建筑施工企业施工，并签订书面施工合同，明确双方权利和义务"⟩
theorem rule_3b7e8ad42dc8_22 (e : Evidence) (f : String → Fact) :
    ((review check_3b7e8ad42dc8_22 e).1 = .recorded ↔
      check_3b7e8ad42dc8_22.verbs ≠ [] ∧ e.scope check_3b7e8ad42dc8_22.context = .yes ∧
      e.sameSubject check_3b7e8ad42dc8_22.subject = .yes ∧
      ∀ v ∈ check_3b7e8ad42dc8_22.verbs, e.measure v check_3b7e8ad42dc8_22.subject = .yes) ∧
    review check_3b7e8ad42dc8_22 {e with outcome := f} = ((review check_3b7e8ad42dc8_22 e).1, f check_3b7e8ad42dc8_22.subject) :=
  ⟨recorded_iff check_3b7e8ad42dc8_22 e, outcome_independent check_3b7e8ad42dc8_22 e f⟩
example : tests check_3b7e8ad42dc8_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第三十五条（节选）　城市用水实行总量控制与定额管理相结合的计划用水管理制度。
制度和政策行动的记录与成效分核
-/
def check_d905177eea96_35 : Rule :=
  ⟨"城市用水", ["实行"], "总量控制与定额管理相结合的计划用水管理制度"⟩
theorem rule_d905177eea96_35 (e : Evidence) (f : String → Fact) :
    ((review check_d905177eea96_35 e).1 = .recorded ↔
      check_d905177eea96_35.verbs ≠ [] ∧ e.scope check_d905177eea96_35.context = .yes ∧
      e.sameSubject check_d905177eea96_35.subject = .yes ∧
      ∀ v ∈ check_d905177eea96_35.verbs, e.measure v check_d905177eea96_35.subject = .yes) ∧
    review check_d905177eea96_35 {e with outcome := f} = ((review check_d905177eea96_35 e).1, f check_d905177eea96_35.subject) :=
  ⟨recorded_iff check_d905177eea96_35 e, outcome_independent check_d905177eea96_35 e f⟩
example : tests check_d905177eea96_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三条（节选）　居家养老服务坚持政府主导、家庭尽责、社会参与、以人为本、就近便利、统筹发展的原则。
制度和政策行动的记录与成效分核
-/
def check_74641ee329ee_3 : Rule :=
  ⟨"居家养老服务", ["坚持"], "政府主导、家庭尽责、社会参与、以人为本、就近便利、统筹发展的原则"⟩
theorem rule_74641ee329ee_3 (e : Evidence) (f : String → Fact) :
    ((review check_74641ee329ee_3 e).1 = .recorded ↔
      check_74641ee329ee_3.verbs ≠ [] ∧ e.scope check_74641ee329ee_3.context = .yes ∧
      e.sameSubject check_74641ee329ee_3.subject = .yes ∧
      ∀ v ∈ check_74641ee329ee_3.verbs, e.measure v check_74641ee329ee_3.subject = .yes) ∧
    review check_74641ee329ee_3 {e with outcome := f} = ((review check_74641ee329ee_3 e).1, f check_74641ee329ee_3.subject) :=
  ⟨recorded_iff check_74641ee329ee_3 e, outcome_independent check_74641ee329ee_3 e f⟩
example : tests check_74641ee329ee_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三十四条（节选）　探索建立养老护理人员岗位补贴制度，提高养老服务从业人员薪酬待遇。
制度和政策行动的记录与成效分核
-/
def check_74641ee329ee_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "建立养老护理人员岗位补贴制度，提高养老服务从业人员薪酬待遇"⟩
theorem rule_74641ee329ee_34 (e : Evidence) (f : String → Fact) :
    ((review check_74641ee329ee_34 e).1 = .recorded ↔
      check_74641ee329ee_34.verbs ≠ [] ∧ e.scope check_74641ee329ee_34.context = .yes ∧
      e.sameSubject check_74641ee329ee_34.subject = .yes ∧
      ∀ v ∈ check_74641ee329ee_34.verbs, e.measure v check_74641ee329ee_34.subject = .yes) ∧
    review check_74641ee329ee_34 {e with outcome := f} = ((review check_74641ee329ee_34 e).1, f check_74641ee329ee_34.subject) :=
  ⟨recorded_iff check_74641ee329ee_34 e, outcome_independent check_74641ee329ee_34 e f⟩
example : tests check_74641ee329ee_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三条（节选）　长沙市湘江流域水污染防治坚持预防为主、防治结合、综合治理、损害担责、公众参与的原则，对饮用水水源实行重点保护。
制度和政策行动的记录与成效分核
-/
def check_4f541893adba_3 : Rule :=
  ⟨"长沙市湘江流域水污染防治", ["坚持"], "预防为主、防治结合、综合治理、损害担责、公众参与的原则，对饮用水水源实行重点保护"⟩
theorem rule_4f541893adba_3 (e : Evidence) (f : String → Fact) :
    ((review check_4f541893adba_3 e).1 = .recorded ↔
      check_4f541893adba_3.verbs ≠ [] ∧ e.scope check_4f541893adba_3.context = .yes ∧
      e.sameSubject check_4f541893adba_3.subject = .yes ∧
      ∀ v ∈ check_4f541893adba_3.verbs, e.measure v check_4f541893adba_3.subject = .yes) ∧
    review check_4f541893adba_3 {e with outcome := f} = ((review check_4f541893adba_3 e).1, f check_4f541893adba_3.subject) :=
  ⟨recorded_iff check_4f541893adba_3 e, outcome_independent check_4f541893adba_3 e f⟩
example : tests check_4f541893adba_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第二十五条（节选）　灰汤地热资源实行有偿使用。
制度和政策行动的记录与成效分核
-/
def check_6e79316bbad8_25 : Rule :=
  ⟨"灰汤地热资源", ["实行"], "有偿使用"⟩
theorem rule_6e79316bbad8_25 (e : Evidence) (f : String → Fact) :
    ((review check_6e79316bbad8_25 e).1 = .recorded ↔
      check_6e79316bbad8_25.verbs ≠ [] ∧ e.scope check_6e79316bbad8_25.context = .yes ∧
      e.sameSubject check_6e79316bbad8_25.subject = .yes ∧
      ∀ v ∈ check_6e79316bbad8_25.verbs, e.measure v check_6e79316bbad8_25.subject = .yes) ∧
    review check_6e79316bbad8_25 {e with outcome := f} = ((review check_6e79316bbad8_25 e).1, f check_6e79316bbad8_25.subject) :=
  ⟨recorded_iff check_6e79316bbad8_25 e, outcome_independent check_6e79316bbad8_25 e f⟩
example : tests check_6e79316bbad8_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第三条（节选）　本市燃气管理遵循统筹规划、科学发展，安全第一、规范服务，保障供应、节能高效的原则。
制度和政策行动的记录与成效分核
-/
def check_a17f0c8551a5_3 : Rule :=
  ⟨"本市燃气管理", ["遵循"], "统筹规划、科学发展，安全第一、规范服务，保障供应、节能高效的原则"⟩
theorem rule_a17f0c8551a5_3 (e : Evidence) (f : String → Fact) :
    ((review check_a17f0c8551a5_3 e).1 = .recorded ↔
      check_a17f0c8551a5_3.verbs ≠ [] ∧ e.scope check_a17f0c8551a5_3.context = .yes ∧
      e.sameSubject check_a17f0c8551a5_3.subject = .yes ∧
      ∀ v ∈ check_a17f0c8551a5_3.verbs, e.measure v check_a17f0c8551a5_3.subject = .yes) ∧
    review check_a17f0c8551a5_3 {e with outcome := f} = ((review check_a17f0c8551a5_3 e).1, f check_a17f0c8551a5_3.subject) :=
  ⟨recorded_iff check_a17f0c8551a5_3 e, outcome_independent check_a17f0c8551a5_3 e f⟩
example : tests check_a17f0c8551a5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第三条（节选）　生活垃圾管理工作，遵循政府推动、全民参与、分类管理、城乡统筹、因地制宜、循序渐进的原则。
制度和政策行动的记录与成效分核
-/
def check_9a13eacbc090_3 : Rule :=
  ⟨"生活垃圾管理工作，", ["遵循"], "政府推动、全民参与、分类管理、城乡统筹、因地制宜、循序渐进的原则"⟩
theorem rule_9a13eacbc090_3 (e : Evidence) (f : String → Fact) :
    ((review check_9a13eacbc090_3 e).1 = .recorded ↔
      check_9a13eacbc090_3.verbs ≠ [] ∧ e.scope check_9a13eacbc090_3.context = .yes ∧
      e.sameSubject check_9a13eacbc090_3.subject = .yes ∧
      ∀ v ∈ check_9a13eacbc090_3.verbs, e.measure v check_9a13eacbc090_3.subject = .yes) ∧
    review check_9a13eacbc090_3 {e with outcome := f} = ((review check_9a13eacbc090_3 e).1, f check_9a13eacbc090_3.subject) :=
  ⟨recorded_iff check_9a13eacbc090_3 e, outcome_independent check_9a13eacbc090_3 e f⟩
example : tests check_9a13eacbc090_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
