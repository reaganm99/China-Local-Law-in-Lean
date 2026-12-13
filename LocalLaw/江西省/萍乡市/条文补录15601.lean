import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十条（节选）　支持产业研究院改革创新，开展共性技术研发与应用，强化科技成果转移转化，为科技型企业孵化、培育和发展提供科技创新服务。
地方行动与政策成效分开记录
-/
def check_4d6c492a59f3_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "产业研究院改革创新，开展共性技术研发与应用，强化科技成果转移转化，为科技型企业孵化、培育和发展提供科技创新服务"⟩
theorem rule_4d6c492a59f3_10 (e : Evidence) (f : String → Fact) :
    ((review check_4d6c492a59f3_10 e).1 = .recorded ↔
      check_4d6c492a59f3_10.verbs ≠ [] ∧ e.scope check_4d6c492a59f3_10.context = .yes ∧
      e.sameSubject check_4d6c492a59f3_10.subject = .yes ∧
      ∀ v ∈ check_4d6c492a59f3_10.verbs, e.measure v check_4d6c492a59f3_10.subject = .yes) ∧
    review check_4d6c492a59f3_10 {e with outcome := f} = ((review check_4d6c492a59f3_10 e).1, f check_4d6c492a59f3_10.subject) :=
  ⟨recorded_iff check_4d6c492a59f3_10 e, outcome_independent check_4d6c492a59f3_10 e f⟩
example : tests check_4d6c492a59f3_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第二十一条（节选）　市、县（区）人民政府鼓励创办概念验证、检验检测认证、创业孵化、专利代理、科技咨询等科学技术中介服务机构，加强对科学技术中介服务机构的监督管理，引导科学技术中介服务机构规范化运营，为企业科技创新提供专业化服务。
地方行动与政策成效分开记录
-/
def check_4d6c492a59f3_21 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励"], "创办概念验证、检验检测认证、创业孵化、专利代理、科技咨询等科学技术中介服务机构，加强对科学技术中介服务机构的监督管理，引导科学技术中介服务机构规范化运营，为企业科技创新提供专业化服务"⟩
theorem rule_4d6c492a59f3_21 (e : Evidence) (f : String → Fact) :
    ((review check_4d6c492a59f3_21 e).1 = .recorded ↔
      check_4d6c492a59f3_21.verbs ≠ [] ∧ e.scope check_4d6c492a59f3_21.context = .yes ∧
      e.sameSubject check_4d6c492a59f3_21.subject = .yes ∧
      ∀ v ∈ check_4d6c492a59f3_21.verbs, e.measure v check_4d6c492a59f3_21.subject = .yes) ∧
    review check_4d6c492a59f3_21 {e with outcome := f} = ((review check_4d6c492a59f3_21 e).1, f check_4d6c492a59f3_21.subject) :=
  ⟨recorded_iff check_4d6c492a59f3_21 e, outcome_independent check_4d6c492a59f3_21 e f⟩
example : tests check_4d6c492a59f3_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第十四条（节选）　鼓励使用生物肥料、有机肥料，减少农业面源污染。
地方行动与政策成效分开记录
-/
def check_14375d131758_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "使用生物肥料、有机肥料，减少农业面源污染"⟩
theorem rule_14375d131758_14 (e : Evidence) (f : String → Fact) :
    ((review check_14375d131758_14 e).1 = .recorded ↔
      check_14375d131758_14.verbs ≠ [] ∧ e.scope check_14375d131758_14.context = .yes ∧
      e.sameSubject check_14375d131758_14.subject = .yes ∧
      ∀ v ∈ check_14375d131758_14.verbs, e.measure v check_14375d131758_14.subject = .yes) ∧
    review check_14375d131758_14 {e with outcome := f} = ((review check_14375d131758_14 e).1, f check_14375d131758_14.subject) :=
  ⟨recorded_iff check_14375d131758_14 e, outcome_independent check_14375d131758_14 e f⟩
example : tests check_14375d131758_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第五条（节选）　市、县（区）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作。
地方行动与政策成效分开记录
-/
def check_2555d66fe92e_5 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会", ["统筹"], "推进本行政区域内的文明行为促进工作"⟩
theorem rule_2555d66fe92e_5 (e : Evidence) (f : String → Fact) :
    ((review check_2555d66fe92e_5 e).1 = .recorded ↔
      check_2555d66fe92e_5.verbs ≠ [] ∧ e.scope check_2555d66fe92e_5.context = .yes ∧
      e.sameSubject check_2555d66fe92e_5.subject = .yes ∧
      ∀ v ∈ check_2555d66fe92e_5.verbs, e.measure v check_2555d66fe92e_5.subject = .yes) ∧
    review check_2555d66fe92e_5 {e with outcome := f} = ((review check_2555d66fe92e_5 e).1, f check_2555d66fe92e_5.subject) :=
  ⟨recorded_iff check_2555d66fe92e_5 e, outcome_independent check_2555d66fe92e_5 e f⟩
example : tests check_2555d66fe92e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
