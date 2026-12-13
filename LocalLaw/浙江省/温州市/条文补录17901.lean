import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第二十四条（节选）　在工程建设、政府采购等领域，推广以银行保函、保险机构保证保险保单、融资担保公司保函等方式替代现金缴纳涉企保证金，减轻非公有制经济组织现金流压力。
制度和政策行动的记录与成效分核
-/
def check_9fe79acee7f5_24 : Rule :=
  ⟨"在工程建设、政府采购等领域，", ["推广"], "以银行保函、保险机构保证保险保单、融资担保公司保函等方式替代现金缴纳涉企保证金，减轻非公有制经济组织现金流压力"⟩
theorem rule_9fe79acee7f5_24 (e : Evidence) (f : String → Fact) :
    ((review check_9fe79acee7f5_24 e).1 = .recorded ↔
      check_9fe79acee7f5_24.verbs ≠ [] ∧ e.scope check_9fe79acee7f5_24.context = .yes ∧
      e.sameSubject check_9fe79acee7f5_24.subject = .yes ∧
      ∀ v ∈ check_9fe79acee7f5_24.verbs, e.measure v check_9fe79acee7f5_24.subject = .yes) ∧
    review check_9fe79acee7f5_24 {e with outcome := f} = ((review check_9fe79acee7f5_24 e).1, f check_9fe79acee7f5_24.subject) :=
  ⟨recorded_iff check_9fe79acee7f5_24 e, outcome_independent check_9fe79acee7f5_24 e f⟩
example : tests check_9fe79acee7f5_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第三条（节选）　全民健身促进工作坚持以人民为中心，遵循政府引导、多方参与、因地制宜、普及普惠、绿色便捷的原则。
制度和政策行动的记录与成效分核
-/
def check_3a8e44e9d056_3 : Rule :=
  ⟨"全民健身促进工作", ["坚持"], "以人民为中心，遵循政府引导、多方参与、因地制宜、普及普惠、绿色便捷的原则"⟩
theorem rule_3a8e44e9d056_3 (e : Evidence) (f : String → Fact) :
    ((review check_3a8e44e9d056_3 e).1 = .recorded ↔
      check_3a8e44e9d056_3.verbs ≠ [] ∧ e.scope check_3a8e44e9d056_3.context = .yes ∧
      e.sameSubject check_3a8e44e9d056_3.subject = .yes ∧
      ∀ v ∈ check_3a8e44e9d056_3.verbs, e.measure v check_3a8e44e9d056_3.subject = .yes) ∧
    review check_3a8e44e9d056_3 {e with outcome := f} = ((review check_3a8e44e9d056_3 e).1, f check_3a8e44e9d056_3.subject) :=
  ⟨recorded_iff check_3a8e44e9d056_3 e, outcome_independent check_3a8e44e9d056_3 e f⟩
example : tests check_3a8e44e9d056_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第三条（节选）　养犬管理遵循养犬人自律、政府监管、基层组织参与、社会监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_997e8192ec38_3 : Rule :=
  ⟨"养犬管理", ["遵循"], "养犬人自律、政府监管、基层组织参与、社会监督相结合的原则"⟩
theorem rule_997e8192ec38_3 (e : Evidence) (f : String → Fact) :
    ((review check_997e8192ec38_3 e).1 = .recorded ↔
      check_997e8192ec38_3.verbs ≠ [] ∧ e.scope check_997e8192ec38_3.context = .yes ∧
      e.sameSubject check_997e8192ec38_3.subject = .yes ∧
      ∀ v ∈ check_997e8192ec38_3.verbs, e.measure v check_997e8192ec38_3.subject = .yes) ∧
    review check_997e8192ec38_3 {e with outcome := f} = ((review check_997e8192ec38_3 e).1, f check_997e8192ec38_3.subject) :=
  ⟨recorded_iff check_997e8192ec38_3 e, outcome_independent check_997e8192ec38_3 e f⟩
example : tests check_997e8192ec38_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第三条（节选）　市容环境卫生工作坚持统一领导、分级管理、公众参与、社会监督相结合的原则，实行科学化、规范化、便民化管理。
制度和政策行动的记录与成效分核
-/
def check_82ed56df4de1_3 : Rule :=
  ⟨"市容环境卫生工作", ["坚持"], "统一领导、分级管理、公众参与、社会监督相结合的原则，实行科学化、规范化、便民化管理"⟩
theorem rule_82ed56df4de1_3 (e : Evidence) (f : String → Fact) :
    ((review check_82ed56df4de1_3 e).1 = .recorded ↔
      check_82ed56df4de1_3.verbs ≠ [] ∧ e.scope check_82ed56df4de1_3.context = .yes ∧
      e.sameSubject check_82ed56df4de1_3.subject = .yes ∧
      ∀ v ∈ check_82ed56df4de1_3.verbs, e.measure v check_82ed56df4de1_3.subject = .yes) ∧
    review check_82ed56df4de1_3 {e with outcome := f} = ((review check_82ed56df4de1_3 e).1, f check_82ed56df4de1_3.subject) :=
  ⟨recorded_iff check_82ed56df4de1_3 e, outcome_independent check_82ed56df4de1_3 e f⟩
example : tests check_82ed56df4de1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第三条（节选）　民营企业科技创新促进工作坚持中国共产党的领导，坚持科技创新在现代化建设全局中的核心地位，更好发挥政府作用，强化企业科技创新主体地位，建立健全以企业为主体、市场为导向、产学研用深度融合的创新体系，依法保护民营企业平等获取科技创新资源、公平参与市场竞争，推动民营企业将科技创新作为核心竞争力，成为创新决策、研发投入、科研组织、成果转化的主体。
制度和政策行动的记录与成效分核
-/
def check_d245458ab8c0_3 : Rule :=
  ⟨"民营企业科技创新促进工作", ["坚持"], "中国共产党的领导，坚持科技创新在现代化建设全局中的核心地位，更好发挥政府作用，强化企业科技创新主体地位，建立健全以企业为主体、市场为导向、产学研用深度融合的创新体系，依法保护民营企业平等获取科技创新资源、公平参与市场竞争，推动民营企业将科技创新作为核心竞争力，成为创新决策、研发投入、科研组织、成果转化的主体"⟩
theorem rule_d245458ab8c0_3 (e : Evidence) (f : String → Fact) :
    ((review check_d245458ab8c0_3 e).1 = .recorded ↔
      check_d245458ab8c0_3.verbs ≠ [] ∧ e.scope check_d245458ab8c0_3.context = .yes ∧
      e.sameSubject check_d245458ab8c0_3.subject = .yes ∧
      ∀ v ∈ check_d245458ab8c0_3.verbs, e.measure v check_d245458ab8c0_3.subject = .yes) ∧
    review check_d245458ab8c0_3 {e with outcome := f} = ((review check_d245458ab8c0_3 e).1, f check_d245458ab8c0_3.subject) :=
  ⟨recorded_iff check_d245458ab8c0_3 e, outcome_independent check_d245458ab8c0_3 e f⟩
example : tests check_d245458ab8c0_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
