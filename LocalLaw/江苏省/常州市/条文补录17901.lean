import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第八条（节选）　本市深入实施长江三角洲区域一体化发展国家战略，加强优化营商环境交流与合作，推进重点领域制度规则和重大政策沟通协调，促进资源要素有序自由流动，推动政务服务标准统一、资质互认、区域通办，推动立法、执法、司法协同联动。
制度和政策行动的记录与成效分核
-/
def check_1b1079f1390b_8 : Rule :=
  ⟨"本市深入实施长江三角洲区域一体化发展国家战略，", ["加强"], "优化营商环境交流与合作，推进重点领域制度规则和重大政策沟通协调，促进资源要素有序自由流动，推动政务服务标准统一、资质互认、区域通办，推动立法、执法、司法协同联动"⟩
theorem rule_1b1079f1390b_8 (e : Evidence) (f : String → Fact) :
    ((review check_1b1079f1390b_8 e).1 = .recorded ↔
      check_1b1079f1390b_8.verbs ≠ [] ∧ e.scope check_1b1079f1390b_8.context = .yes ∧
      e.sameSubject check_1b1079f1390b_8.subject = .yes ∧
      ∀ v ∈ check_1b1079f1390b_8.verbs, e.measure v check_1b1079f1390b_8.subject = .yes) ∧
    review check_1b1079f1390b_8 {e with outcome := f} = ((review check_1b1079f1390b_8 e).1, f check_1b1079f1390b_8.subject) :=
  ⟨recorded_iff check_1b1079f1390b_8 e, outcome_independent check_1b1079f1390b_8 e f⟩
example : tests check_1b1079f1390b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三十一条（节选）　实行工程建设领域联合测绘和测绘成果共享使用。
制度和政策行动的记录与成效分核
-/
def check_1b1079f1390b_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "工程建设领域联合测绘和测绘成果共享使用"⟩
theorem rule_1b1079f1390b_31 (e : Evidence) (f : String → Fact) :
    ((review check_1b1079f1390b_31 e).1 = .recorded ↔
      check_1b1079f1390b_31.verbs ≠ [] ∧ e.scope check_1b1079f1390b_31.context = .yes ∧
      e.sameSubject check_1b1079f1390b_31.subject = .yes ∧
      ∀ v ∈ check_1b1079f1390b_31.verbs, e.measure v check_1b1079f1390b_31.subject = .yes) ∧
    review check_1b1079f1390b_31 {e with outcome := f} = ((review check_1b1079f1390b_31 e).1, f check_1b1079f1390b_31.subject) :=
  ⟨recorded_iff check_1b1079f1390b_31 e, outcome_independent check_1b1079f1390b_31 e f⟩
example : tests check_1b1079f1390b_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三条（节选）　发展智能制造是本市经济社会发展的重要战略，坚持推动制造业智能化转型升级，持续打造“常州智造”城市品牌。
制度和政策行动的记录与成效分核
-/
def check_d736eb92c986_3 : Rule :=
  ⟨"发展智能制造是本市经济社会发展的重要战略，", ["坚持"], "推动制造业智能化转型升级，持续打造“常州智造”城市品牌"⟩
theorem rule_d736eb92c986_3 (e : Evidence) (f : String → Fact) :
    ((review check_d736eb92c986_3 e).1 = .recorded ↔
      check_d736eb92c986_3.verbs ≠ [] ∧ e.scope check_d736eb92c986_3.context = .yes ∧
      e.sameSubject check_d736eb92c986_3.subject = .yes ∧
      ∀ v ∈ check_d736eb92c986_3.verbs, e.measure v check_d736eb92c986_3.subject = .yes) ∧
    review check_d736eb92c986_3 {e with outcome := f} = ((review check_d736eb92c986_3 e).1, f check_d736eb92c986_3.subject) :=
  ⟨recorded_iff check_d736eb92c986_3 e, outcome_independent check_d736eb92c986_3 e f⟩
example : tests check_d736eb92c986_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第四条（节选）　生活垃圾分类管理遵循政府推动、全民参与、城乡统筹、系统推进、简便易行的原则，健全生活垃圾全程分类体系，推进生活垃圾源头减量和资源循环利用。
制度和政策行动的记录与成效分核
-/
def check_677d81819e91_4 : Rule :=
  ⟨"生活垃圾分类管理", ["遵循"], "政府推动、全民参与、城乡统筹、系统推进、简便易行的原则，健全生活垃圾全程分类体系，推进生活垃圾源头减量和资源循环利用"⟩
theorem rule_677d81819e91_4 (e : Evidence) (f : String → Fact) :
    ((review check_677d81819e91_4 e).1 = .recorded ↔
      check_677d81819e91_4.verbs ≠ [] ∧ e.scope check_677d81819e91_4.context = .yes ∧
      e.sameSubject check_677d81819e91_4.subject = .yes ∧
      ∀ v ∈ check_677d81819e91_4.verbs, e.measure v check_677d81819e91_4.subject = .yes) ∧
    review check_677d81819e91_4 {e with outcome := f} = ((review check_677d81819e91_4 e).1, f check_677d81819e91_4.subject) :=
  ⟨recorded_iff check_677d81819e91_4 e, outcome_independent check_677d81819e91_4 e f⟩
example : tests check_677d81819e91_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三条（节选）　坚持中国共产党对科技创新工作的全面领导。
制度和政策行动的记录与成效分核
-/
def check_b13862ed2e0b_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "中国共产党对科技创新工作的全面领导"⟩
theorem rule_b13862ed2e0b_3 (e : Evidence) (f : String → Fact) :
    ((review check_b13862ed2e0b_3 e).1 = .recorded ↔
      check_b13862ed2e0b_3.verbs ≠ [] ∧ e.scope check_b13862ed2e0b_3.context = .yes ∧
      e.sameSubject check_b13862ed2e0b_3.subject = .yes ∧
      ∀ v ∈ check_b13862ed2e0b_3.verbs, e.measure v check_b13862ed2e0b_3.subject = .yes) ∧
    review check_b13862ed2e0b_3 {e with outcome := f} = ((review check_b13862ed2e0b_3 e).1, f check_b13862ed2e0b_3.subject) :=
  ⟨recorded_iff check_b13862ed2e0b_3 e, outcome_independent check_b13862ed2e0b_3 e f⟩
example : tests check_b13862ed2e0b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第三条（节选）　锡剧保护传承坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻积极保护、融合创新、传承发展的方针，遵循政府主导、部门协同、社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_ed37d0668b9d_3 : Rule :=
  ⟨"锡剧保护传承", ["坚持"], "中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻积极保护、融合创新、传承发展的方针，遵循政府主导、部门协同、社会参与的原则"⟩
theorem rule_ed37d0668b9d_3 (e : Evidence) (f : String → Fact) :
    ((review check_ed37d0668b9d_3 e).1 = .recorded ↔
      check_ed37d0668b9d_3.verbs ≠ [] ∧ e.scope check_ed37d0668b9d_3.context = .yes ∧
      e.sameSubject check_ed37d0668b9d_3.subject = .yes ∧
      ∀ v ∈ check_ed37d0668b9d_3.verbs, e.measure v check_ed37d0668b9d_3.subject = .yes) ∧
    review check_ed37d0668b9d_3 {e with outcome := f} = ((review check_ed37d0668b9d_3 e).1, f check_ed37d0668b9d_3.subject) :=
  ⟨recorded_iff check_ed37d0668b9d_3 e, outcome_independent check_ed37d0668b9d_3 e f⟩
example : tests check_ed37d0668b9d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
