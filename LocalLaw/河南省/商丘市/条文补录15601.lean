import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第五条（节选）　市、县（市）、区和城乡一体化示范区精神文明建设指导机构统筹推进本行政区域内文明行为促进工作，负责规划、指导、协调和监督检查，组织开展宣传、表彰以及其他文明行为促进工作。
地方行动与政策成效分开记录
-/
def check_441ce5c388cc_5 : Rule :=
  ⟨"市、县（市）、区和城乡一体化示范区精神文明建设指导机构", ["统筹"], "推进本行政区域内文明行为促进工作，负责规划、指导、协调和监督检查，组织开展宣传、表彰以及其他文明行为促进工作"⟩
theorem rule_441ce5c388cc_5 (e : Evidence) (f : String → Fact) :
    ((review check_441ce5c388cc_5 e).1 = .recorded ↔
      check_441ce5c388cc_5.verbs ≠ [] ∧ e.scope check_441ce5c388cc_5.context = .yes ∧
      e.sameSubject check_441ce5c388cc_5.subject = .yes ∧
      ∀ v ∈ check_441ce5c388cc_5.verbs, e.measure v check_441ce5c388cc_5.subject = .yes) ∧
    review check_441ce5c388cc_5 {e with outcome := f} = ((review check_441ce5c388cc_5 e).1, f check_441ce5c388cc_5.subject) :=
  ⟨recorded_iff check_441ce5c388cc_5 e, outcome_independent check_441ce5c388cc_5 e f⟩
example : tests check_441ce5c388cc_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十五条（节选）　推动区域宣传、党史地方志、档案等部门和社科研究、党校（行政学院）、高校等机构以及淮海战役红色资源相关管理单位开展淮海战役红色资源的理论研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升淮海战役红色资源的影响力。
地方行动与政策成效分开记录
-/
def check_797cf8e6ff6f_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域宣传、党史地方志、档案等部门和社科研究、党校（行政学院）、高校等机构以及淮海战役红色资源相关管理单位开展淮海战役红色资源的理论研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升淮海战役红色资源的影响力"⟩
theorem rule_797cf8e6ff6f_35 (e : Evidence) (f : String → Fact) :
    ((review check_797cf8e6ff6f_35 e).1 = .recorded ↔
      check_797cf8e6ff6f_35.verbs ≠ [] ∧ e.scope check_797cf8e6ff6f_35.context = .yes ∧
      e.sameSubject check_797cf8e6ff6f_35.subject = .yes ∧
      ∀ v ∈ check_797cf8e6ff6f_35.verbs, e.measure v check_797cf8e6ff6f_35.subject = .yes) ∧
    review check_797cf8e6ff6f_35 {e with outcome := f} = ((review check_797cf8e6ff6f_35 e).1, f check_797cf8e6ff6f_35.subject) :=
  ⟨recorded_iff check_797cf8e6ff6f_35 e, outcome_independent check_797cf8e6ff6f_35 e f⟩
example : tests check_797cf8e6ff6f_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十六条（节选）　推动区域淮海战役相关纪念馆、档案馆、博物馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位组建合作联盟，开展巡展联展，加强馆际业务交流。
地方行动与政策成效分开记录
-/
def check_797cf8e6ff6f_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域淮海战役相关纪念馆、档案馆、博物馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位组建合作联盟，开展巡展联展，加强馆际业务交流"⟩
theorem rule_797cf8e6ff6f_36 (e : Evidence) (f : String → Fact) :
    ((review check_797cf8e6ff6f_36 e).1 = .recorded ↔
      check_797cf8e6ff6f_36.verbs ≠ [] ∧ e.scope check_797cf8e6ff6f_36.context = .yes ∧
      e.sameSubject check_797cf8e6ff6f_36.subject = .yes ∧
      ∀ v ∈ check_797cf8e6ff6f_36.verbs, e.measure v check_797cf8e6ff6f_36.subject = .yes) ∧
    review check_797cf8e6ff6f_36 {e with outcome := f} = ((review check_797cf8e6ff6f_36 e).1, f check_797cf8e6ff6f_36.subject) :=
  ⟨recorded_iff check_797cf8e6ff6f_36 e, outcome_independent check_797cf8e6ff6f_36 e f⟩
example : tests check_797cf8e6ff6f_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十八条（节选）　推动区域淮海战役红色旅游合作，依托淮海经济区文化旅游协同发展机制，丰富淮海战役红色旅游产品，开发淮海战役红色旅游精品线路，打造淮海战役红色旅游圈。
地方行动与政策成效分开记录
-/
def check_797cf8e6ff6f_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域淮海战役红色旅游合作，依托淮海经济区文化旅游协同发展机制，丰富淮海战役红色旅游产品，开发淮海战役红色旅游精品线路，打造淮海战役红色旅游圈"⟩
theorem rule_797cf8e6ff6f_38 (e : Evidence) (f : String → Fact) :
    ((review check_797cf8e6ff6f_38 e).1 = .recorded ↔
      check_797cf8e6ff6f_38.verbs ≠ [] ∧ e.scope check_797cf8e6ff6f_38.context = .yes ∧
      e.sameSubject check_797cf8e6ff6f_38.subject = .yes ∧
      ∀ v ∈ check_797cf8e6ff6f_38.verbs, e.measure v check_797cf8e6ff6f_38.subject = .yes) ∧
    review check_797cf8e6ff6f_38 {e with outcome := f} = ((review check_797cf8e6ff6f_38 e).1, f check_797cf8e6ff6f_38.subject) :=
  ⟨recorded_iff check_797cf8e6ff6f_38 e, outcome_independent check_797cf8e6ff6f_38 e f⟩
example : tests check_797cf8e6ff6f_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
