import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十四条（节选）　推动区域宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高校等机构以及淮海战役红色资源相关管理单位开展淮海战役红色资源的理论研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升淮海战役红色资源的影响力。
地方行动与政策成效分开记录
-/
def check_d47625cdd606_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高校等机构以及淮海战役红色资源相关管理单位开展淮海战役红色资源的理论研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升淮海战役红色资源的影响力"⟩
theorem rule_d47625cdd606_34 (e : Evidence) (f : String → Fact) :
    ((review check_d47625cdd606_34 e).1 = .recorded ↔
      check_d47625cdd606_34.verbs ≠ [] ∧ e.scope check_d47625cdd606_34.context = .yes ∧
      e.sameSubject check_d47625cdd606_34.subject = .yes ∧
      ∀ v ∈ check_d47625cdd606_34.verbs, e.measure v check_d47625cdd606_34.subject = .yes) ∧
    review check_d47625cdd606_34 {e with outcome := f} = ((review check_d47625cdd606_34 e).1, f check_d47625cdd606_34.subject) :=
  ⟨recorded_iff check_d47625cdd606_34 e, outcome_independent check_d47625cdd606_34 e f⟩
example : tests check_d47625cdd606_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十五条（节选）　推动区域淮海战役相关纪念馆、档案馆、博物馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位组建合作联盟，开展巡展联展，加强馆际业务交流。
地方行动与政策成效分开记录
-/
def check_d47625cdd606_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域淮海战役相关纪念馆、档案馆、博物馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位组建合作联盟，开展巡展联展，加强馆际业务交流"⟩
theorem rule_d47625cdd606_35 (e : Evidence) (f : String → Fact) :
    ((review check_d47625cdd606_35 e).1 = .recorded ↔
      check_d47625cdd606_35.verbs ≠ [] ∧ e.scope check_d47625cdd606_35.context = .yes ∧
      e.sameSubject check_d47625cdd606_35.subject = .yes ∧
      ∀ v ∈ check_d47625cdd606_35.verbs, e.measure v check_d47625cdd606_35.subject = .yes) ∧
    review check_d47625cdd606_35 {e with outcome := f} = ((review check_d47625cdd606_35 e).1, f check_d47625cdd606_35.subject) :=
  ⟨recorded_iff check_d47625cdd606_35 e, outcome_independent check_d47625cdd606_35 e f⟩
example : tests check_d47625cdd606_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十六条（节选）　推动区域宣传、文化旅游（文物）、教育等部门和文艺表演团体、演出场所经营单位等在淮海战役红色主题文艺作品的选题、培育、创作、传播等领域加强合作，共同打造有影响力的红色文艺精品。
地方行动与政策成效分开记录
-/
def check_d47625cdd606_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域宣传、文化旅游（文物）、教育等部门和文艺表演团体、演出场所经营单位等在淮海战役红色主题文艺作品的选题、培育、创作、传播等领域加强合作，共同打造有影响力的红色文艺精品"⟩
theorem rule_d47625cdd606_36 (e : Evidence) (f : String → Fact) :
    ((review check_d47625cdd606_36 e).1 = .recorded ↔
      check_d47625cdd606_36.verbs ≠ [] ∧ e.scope check_d47625cdd606_36.context = .yes ∧
      e.sameSubject check_d47625cdd606_36.subject = .yes ∧
      ∀ v ∈ check_d47625cdd606_36.verbs, e.measure v check_d47625cdd606_36.subject = .yes) ∧
    review check_d47625cdd606_36 {e with outcome := f} = ((review check_d47625cdd606_36 e).1, f check_d47625cdd606_36.subject) :=
  ⟨recorded_iff check_d47625cdd606_36 e, outcome_independent check_d47625cdd606_36 e f⟩
example : tests check_d47625cdd606_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十七条（节选）　推动区域淮海战役红色旅游合作，丰富红色旅游产品，开发红色旅游精品线路，打造淮海战役红色旅游圈。
地方行动与政策成效分开记录
-/
def check_d47625cdd606_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域淮海战役红色旅游合作，丰富红色旅游产品，开发红色旅游精品线路，打造淮海战役红色旅游圈"⟩
theorem rule_d47625cdd606_37 (e : Evidence) (f : String → Fact) :
    ((review check_d47625cdd606_37 e).1 = .recorded ↔
      check_d47625cdd606_37.verbs ≠ [] ∧ e.scope check_d47625cdd606_37.context = .yes ∧
      e.sameSubject check_d47625cdd606_37.subject = .yes ∧
      ∀ v ∈ check_d47625cdd606_37.verbs, e.measure v check_d47625cdd606_37.subject = .yes) ∧
    review check_d47625cdd606_37 {e with outcome := f} = ((review check_d47625cdd606_37 e).1, f check_d47625cdd606_37.subject) :=
  ⟨recorded_iff check_d47625cdd606_37 e, outcome_independent check_d47625cdd606_37 e f⟩
example : tests check_d47625cdd606_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第二十九条（节选）　弘扬科学家精神、企业家精神和工匠精神，培育热爱科学、崇尚科学的科技创新意识。
地方行动与政策成效分开记录
-/
def check_d14acd4ec34f_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "科学家精神、企业家精神和工匠精神，培育热爱科学、崇尚科学的科技创新意识"⟩
theorem rule_d14acd4ec34f_29 (e : Evidence) (f : String → Fact) :
    ((review check_d14acd4ec34f_29 e).1 = .recorded ↔
      check_d14acd4ec34f_29.verbs ≠ [] ∧ e.scope check_d14acd4ec34f_29.context = .yes ∧
      e.sameSubject check_d14acd4ec34f_29.subject = .yes ∧
      ∀ v ∈ check_d14acd4ec34f_29.verbs, e.measure v check_d14acd4ec34f_29.subject = .yes) ∧
    review check_d14acd4ec34f_29 {e with outcome := f} = ((review check_d14acd4ec34f_29 e).1, f check_d14acd4ec34f_29.subject) :=
  ⟨recorded_iff check_d14acd4ec34f_29 e, outcome_independent check_d14acd4ec34f_29 e f⟩
example : tests check_d14acd4ec34f_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
