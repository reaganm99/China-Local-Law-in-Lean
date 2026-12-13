import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第十条（节选）　推进公共资源交易平台服务事项“一站式办理”和招标事项“一网通办”，推行金融机构保函保险等方式替代现金缴纳涉企保证金，并在相关规范和办事指南中予以明确。
地方行动与政策成效分开记录
-/
def check_7cdc6358b6c6_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "公共资源交易平台服务事项“一站式办理”和招标事项“一网通办”，推行金融机构保函保险等方式替代现金缴纳涉企保证金，并在相关规范和办事指南中予以明确"⟩
theorem rule_7cdc6358b6c6_10 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_10 e).1 = .recorded ↔
      check_7cdc6358b6c6_10.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_10.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_10.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_10.verbs, e.measure v check_7cdc6358b6c6_10.subject = .yes) ∧
    review check_7cdc6358b6c6_10 {e with outcome := f} = ((review check_7cdc6358b6c6_10 e).1, f check_7cdc6358b6c6_10.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_10 e, outcome_independent check_7cdc6358b6c6_10 e f⟩
example : tests check_7cdc6358b6c6_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第十一条（节选）　完善中小投资者权益保护机制，提升中小投资者维护合法权益的便利度，依法保障中小投资者的知情权、参与权等合法权利。
地方行动与政策成效分开记录
-/
def check_7cdc6358b6c6_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "中小投资者权益保护机制，提升中小投资者维护合法权益的便利度，依法保障中小投资者的知情权、参与权等合法权利"⟩
theorem rule_7cdc6358b6c6_11 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_11 e).1 = .recorded ↔
      check_7cdc6358b6c6_11.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_11.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_11.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_11.verbs, e.measure v check_7cdc6358b6c6_11.subject = .yes) ∧
    review check_7cdc6358b6c6_11 {e with outcome := f} = ((review check_7cdc6358b6c6_11 e).1, f check_7cdc6358b6c6_11.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_11 e, outcome_independent check_7cdc6358b6c6_11 e f⟩
example : tests check_7cdc6358b6c6_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第十九条（节选）　建立健全知识产权公共服务体系，支持知识产权公共服务机构、网点和平台建设。
地方行动与政策成效分开记录
-/
def check_7cdc6358b6c6_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "知识产权公共服务体系，支持知识产权公共服务机构、网点和平台建设"⟩
theorem rule_7cdc6358b6c6_19 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_19 e).1 = .recorded ↔
      check_7cdc6358b6c6_19.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_19.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_19.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_19.verbs, e.measure v check_7cdc6358b6c6_19.subject = .yes) ∧
    review check_7cdc6358b6c6_19 {e with outcome := f} = ((review check_7cdc6358b6c6_19 e).1, f check_7cdc6358b6c6_19.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_19 e, outcome_independent check_7cdc6358b6c6_19 e f⟩
example : tests check_7cdc6358b6c6_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第二十四条（节选）　推进数字政府建设，统筹推进各行业各领域政务应用系统集约建设、互联互通、协同联动，提升政府履职数字化、智能化水平，促进政府决策科学化、社会治理精准化、公共服务高效化。
地方行动与政策成效分开记录
-/
def check_7cdc6358b6c6_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "数字政府建设，统筹推进各行业各领域政务应用系统集约建设、互联互通、协同联动，提升政府履职数字化、智能化水平，促进政府决策科学化、社会治理精准化、公共服务高效化"⟩
theorem rule_7cdc6358b6c6_24 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_24 e).1 = .recorded ↔
      check_7cdc6358b6c6_24.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_24.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_24.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_24.verbs, e.measure v check_7cdc6358b6c6_24.subject = .yes) ∧
    review check_7cdc6358b6c6_24 {e with outcome := f} = ((review check_7cdc6358b6c6_24 e).1, f check_7cdc6358b6c6_24.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_24 e, outcome_independent check_7cdc6358b6c6_24 e f⟩
example : tests check_7cdc6358b6c6_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第三十八条（节选）　加强知识产权保护体系建设，完善知识产权纠纷多元解决机制，建立知识产权行政保护与司法保护衔接机制，充分发挥行业协会和调解、仲裁、知识产权服务等机构在解决知识产权纠纷中的积极作用。
地方行动与政策成效分开记录
-/
def check_7cdc6358b6c6_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "知识产权保护体系建设，完善知识产权纠纷多元解决机制，建立知识产权行政保护与司法保护衔接机制，充分发挥行业协会和调解、仲裁、知识产权服务等机构在解决知识产权纠纷中的积极作用"⟩
theorem rule_7cdc6358b6c6_38 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_38 e).1 = .recorded ↔
      check_7cdc6358b6c6_38.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_38.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_38.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_38.verbs, e.measure v check_7cdc6358b6c6_38.subject = .yes) ∧
    review check_7cdc6358b6c6_38 {e with outcome := f} = ((review check_7cdc6358b6c6_38 e).1, f check_7cdc6358b6c6_38.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_38 e, outcome_independent check_7cdc6358b6c6_38 e f⟩
example : tests check_7cdc6358b6c6_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第三十九条（节选）　推广“六尺巷”非诉调解工作机制，发挥商事调解组织和行业调解的专业作用，在劳动争议、知识产权、生态环境、商事金融等领域提供优质高效法律服务。
地方行动与政策成效分开记录
-/
def check_7cdc6358b6c6_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "“六尺巷”非诉调解工作机制，发挥商事调解组织和行业调解的专业作用，在劳动争议、知识产权、生态环境、商事金融等领域提供优质高效法律服务"⟩
theorem rule_7cdc6358b6c6_39 (e : Evidence) (f : String → Fact) :
    ((review check_7cdc6358b6c6_39 e).1 = .recorded ↔
      check_7cdc6358b6c6_39.verbs ≠ [] ∧ e.scope check_7cdc6358b6c6_39.context = .yes ∧
      e.sameSubject check_7cdc6358b6c6_39.subject = .yes ∧
      ∀ v ∈ check_7cdc6358b6c6_39.verbs, e.measure v check_7cdc6358b6c6_39.subject = .yes) ∧
    review check_7cdc6358b6c6_39 {e with outcome := f} = ((review check_7cdc6358b6c6_39 e).1, f check_7cdc6358b6c6_39.subject) :=
  ⟨recorded_iff check_7cdc6358b6c6_39 e, outcome_independent check_7cdc6358b6c6_39 e f⟩
example : tests check_7cdc6358b6c6_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第十八条（节选）　建立风景名胜区森林资源分级保护机制，科学保护和利用森林资源。
地方行动与政策成效分开记录
-/
def check_1477b432ceba_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "风景名胜区森林资源分级保护机制，科学保护和利用森林资源"⟩
theorem rule_1477b432ceba_18 (e : Evidence) (f : String → Fact) :
    ((review check_1477b432ceba_18 e).1 = .recorded ↔
      check_1477b432ceba_18.verbs ≠ [] ∧ e.scope check_1477b432ceba_18.context = .yes ∧
      e.sameSubject check_1477b432ceba_18.subject = .yes ∧
      ∀ v ∈ check_1477b432ceba_18.verbs, e.measure v check_1477b432ceba_18.subject = .yes) ∧
    review check_1477b432ceba_18 {e with outcome := f} = ((review check_1477b432ceba_18 e).1, f check_1477b432ceba_18.subject) :=
  ⟨recorded_iff check_1477b432ceba_18 e, outcome_independent check_1477b432ceba_18 e f⟩
example : tests check_1477b432ceba_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第二十二条（节选）　开展其他绿色环保的文明生活方式。
地方行动与政策成效分开记录
-/
def check_85609d084b91_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "其他绿色环保的文明生活方式"⟩
theorem rule_85609d084b91_22 (e : Evidence) (f : String → Fact) :
    ((review check_85609d084b91_22 e).1 = .recorded ↔
      check_85609d084b91_22.verbs ≠ [] ∧ e.scope check_85609d084b91_22.context = .yes ∧
      e.sameSubject check_85609d084b91_22.subject = .yes ∧
      ∀ v ∈ check_85609d084b91_22.verbs, e.measure v check_85609d084b91_22.subject = .yes) ∧
    review check_85609d084b91_22 {e with outcome := f} = ((review check_85609d084b91_22 e).1, f check_85609d084b91_22.subject) :=
  ⟨recorded_iff check_85609d084b91_22 e, outcome_independent check_85609d084b91_22 e f⟩
example : tests check_85609d084b91_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第八条（节选）　加快推进石油化工、机械制造、纺织服装等传统产业转型升级，发展循环经济、节能环保产业，构建绿色低碳循环经济体系。
地方行动与政策成效分开记录
-/
def check_2460bbe74fb5_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "推进石油化工、机械制造、纺织服装等传统产业转型升级，发展循环经济、节能环保产业，构建绿色低碳循环经济体系"⟩
theorem rule_2460bbe74fb5_8 (e : Evidence) (f : String → Fact) :
    ((review check_2460bbe74fb5_8 e).1 = .recorded ↔
      check_2460bbe74fb5_8.verbs ≠ [] ∧ e.scope check_2460bbe74fb5_8.context = .yes ∧
      e.sameSubject check_2460bbe74fb5_8.subject = .yes ∧
      ∀ v ∈ check_2460bbe74fb5_8.verbs, e.measure v check_2460bbe74fb5_8.subject = .yes) ∧
    review check_2460bbe74fb5_8 {e with outcome := f} = ((review check_2460bbe74fb5_8 e).1, f check_2460bbe74fb5_8.subject) :=
  ⟨recorded_iff check_2460bbe74fb5_8 e, outcome_independent check_2460bbe74fb5_8 e f⟩
example : tests check_2460bbe74fb5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
