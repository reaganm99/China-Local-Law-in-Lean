import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第三十一条（节选）　鼓励和支持县（市）、乡（镇）、村（社区）建立文明行为及志愿服务激励回馈制度，对文明行为和志愿服务情况进行记录，实行积分制管理。
两项措施逐项核对
-/
def check_14bbec03dc81_31 : Rule :=
  ⟨"", ["鼓励", "支持"], "县（市）、乡（镇）、村（社区）建立文明行为及志愿服务激励回馈制度，对文明行为和志愿服务情况进行记录，实行积分制管理"⟩
theorem rule_14bbec03dc81_31 (e : Evidence) (f : String → Fact) :
    ((review check_14bbec03dc81_31 e).1 = .recorded ↔
      check_14bbec03dc81_31.verbs ≠ [] ∧ e.scope check_14bbec03dc81_31.context = .yes ∧
      e.sameSubject check_14bbec03dc81_31.subject = .yes ∧
      ∀ v ∈ check_14bbec03dc81_31.verbs, e.measure v check_14bbec03dc81_31.subject = .yes) ∧
    review check_14bbec03dc81_31 {e with outcome := f} = ((review check_14bbec03dc81_31 e).1, f check_14bbec03dc81_31.subject) :=
  ⟨recorded_iff check_14bbec03dc81_31 e, outcome_independent check_14bbec03dc81_31 e f⟩
example : tests check_14bbec03dc81_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第二十六条（节选）　鼓励村（居）民在确保安全的前提下，依法利用传统建（构）筑物开设博物馆、纪念馆、传统作坊、传统商铺、民宿等，对传统村寨民俗文化遗产进行展示宣传。
工作措施与目标分列核对
-/
def check_af0ef165764b_26 : Rule :=
  ⟨"", ["鼓励"], "村（居）民在确保安全的前提下，依法利用传统建（构）筑物开设博物馆、纪念馆、传统作坊、传统商铺、民宿等，对传统村寨民俗文化遗产进行展示宣传"⟩
theorem rule_af0ef165764b_26 (e : Evidence) (f : String → Fact) :
    ((review check_af0ef165764b_26 e).1 = .recorded ↔
      check_af0ef165764b_26.verbs ≠ [] ∧ e.scope check_af0ef165764b_26.context = .yes ∧
      e.sameSubject check_af0ef165764b_26.subject = .yes ∧
      ∀ v ∈ check_af0ef165764b_26.verbs, e.measure v check_af0ef165764b_26.subject = .yes) ∧
    review check_af0ef165764b_26 {e with outcome := f} = ((review check_af0ef165764b_26 e).1, f check_af0ef165764b_26.subject) :=
  ⟨recorded_iff check_af0ef165764b_26 e, outcome_independent check_af0ef165764b_26 e f⟩
example : tests check_af0ef165764b_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第七条（节选）　鼓励和支持社会力量以多种形式参与红色资源保护修缮、历史风貌维护、红色文化产品开发、文化传承发展等工作。
两项措施逐项核对
-/
def check_2f393b72f51d_7 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量以多种形式参与红色资源保护修缮、历史风貌维护、红色文化产品开发、文化传承发展等工作"⟩
theorem rule_2f393b72f51d_7 (e : Evidence) (f : String → Fact) :
    ((review check_2f393b72f51d_7 e).1 = .recorded ↔
      check_2f393b72f51d_7.verbs ≠ [] ∧ e.scope check_2f393b72f51d_7.context = .yes ∧
      e.sameSubject check_2f393b72f51d_7.subject = .yes ∧
      ∀ v ∈ check_2f393b72f51d_7.verbs, e.measure v check_2f393b72f51d_7.subject = .yes) ∧
    review check_2f393b72f51d_7 {e with outcome := f} = ((review check_2f393b72f51d_7 e).1, f check_2f393b72f51d_7.subject) :=
  ⟨recorded_iff check_2f393b72f51d_7 e, outcome_independent check_2f393b72f51d_7 e f⟩
example : tests check_2f393b72f51d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十四条（节选）　鼓励和支持开展红色资源理论、应用研究及宣传交流，挖掘阐释红色资源的精神内涵和时代价值，为传承弘扬红色文化提供理论支撑。
两项措施逐项核对
-/
def check_2f393b72f51d_34 : Rule :=
  ⟨"", ["鼓励", "支持"], "开展红色资源理论、应用研究及宣传交流，挖掘阐释红色资源的精神内涵和时代价值，为传承弘扬红色文化提供理论支撑"⟩
theorem rule_2f393b72f51d_34 (e : Evidence) (f : String → Fact) :
    ((review check_2f393b72f51d_34 e).1 = .recorded ↔
      check_2f393b72f51d_34.verbs ≠ [] ∧ e.scope check_2f393b72f51d_34.context = .yes ∧
      e.sameSubject check_2f393b72f51d_34.subject = .yes ∧
      ∀ v ∈ check_2f393b72f51d_34.verbs, e.measure v check_2f393b72f51d_34.subject = .yes) ∧
    review check_2f393b72f51d_34 {e with outcome := f} = ((review check_2f393b72f51d_34 e).1, f check_2f393b72f51d_34.subject) :=
  ⟨recorded_iff check_2f393b72f51d_34 e, outcome_independent check_2f393b72f51d_34 e f⟩
example : tests check_2f393b72f51d_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十七条（节选）　鼓励依法收集利用相关事件亲历者、见证者的口述历史、回忆记录、采访资料等，整理提炼相关的红色故事和红色精神。
工作措施与目标分列核对
-/
def check_2f393b72f51d_37 : Rule :=
  ⟨"", ["鼓励"], "依法收集利用相关事件亲历者、见证者的口述历史、回忆记录、采访资料等，整理提炼相关的红色故事和红色精神"⟩
theorem rule_2f393b72f51d_37 (e : Evidence) (f : String → Fact) :
    ((review check_2f393b72f51d_37 e).1 = .recorded ↔
      check_2f393b72f51d_37.verbs ≠ [] ∧ e.scope check_2f393b72f51d_37.context = .yes ∧
      e.sameSubject check_2f393b72f51d_37.subject = .yes ∧
      ∀ v ∈ check_2f393b72f51d_37.verbs, e.measure v check_2f393b72f51d_37.subject = .yes) ∧
    review check_2f393b72f51d_37 {e with outcome := f} = ((review check_2f393b72f51d_37 e).1, f check_2f393b72f51d_37.subject) :=
  ⟨recorded_iff check_2f393b72f51d_37 e, outcome_independent check_2f393b72f51d_37 e f⟩
example : tests check_2f393b72f51d_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第四十二条（节选）　自治州支持红色主题文艺作品的创作和传播。
工作措施与目标分列核对
-/
def check_2f393b72f51d_42 : Rule :=
  ⟨"自治州", ["支持"], "红色主题文艺作品的创作和传播"⟩
theorem rule_2f393b72f51d_42 (e : Evidence) (f : String → Fact) :
    ((review check_2f393b72f51d_42 e).1 = .recorded ↔
      check_2f393b72f51d_42.verbs ≠ [] ∧ e.scope check_2f393b72f51d_42.context = .yes ∧
      e.sameSubject check_2f393b72f51d_42.subject = .yes ∧
      ∀ v ∈ check_2f393b72f51d_42.verbs, e.measure v check_2f393b72f51d_42.subject = .yes) ∧
    review check_2f393b72f51d_42 {e with outcome := f} = ((review check_2f393b72f51d_42 e).1, f check_2f393b72f51d_42.subject) :=
  ⟨recorded_iff check_2f393b72f51d_42 e, outcome_independent check_2f393b72f51d_42 e f⟩
example : tests check_2f393b72f51d_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第四十四条（节选）　鼓励在红色资源旧址、遗址、纪念设施或者场所开展加入中国共产党、中国共产主义青年团、中国少年先锋队宣誓等活动。
工作措施与目标分列核对
-/
def check_2f393b72f51d_44 : Rule :=
  ⟨"", ["鼓励"], "在红色资源旧址、遗址、纪念设施或者场所开展加入中国共产党、中国共产主义青年团、中国少年先锋队宣誓等活动"⟩
theorem rule_2f393b72f51d_44 (e : Evidence) (f : String → Fact) :
    ((review check_2f393b72f51d_44 e).1 = .recorded ↔
      check_2f393b72f51d_44.verbs ≠ [] ∧ e.scope check_2f393b72f51d_44.context = .yes ∧
      e.sameSubject check_2f393b72f51d_44.subject = .yes ∧
      ∀ v ∈ check_2f393b72f51d_44.verbs, e.measure v check_2f393b72f51d_44.subject = .yes) ∧
    review check_2f393b72f51d_44 {e with outcome := f} = ((review check_2f393b72f51d_44 e).1, f check_2f393b72f51d_44.subject) :=
  ⟨recorded_iff check_2f393b72f51d_44 e, outcome_independent check_2f393b72f51d_44 e f⟩
example : tests check_2f393b72f51d_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第四十五条（节选）　自治州、县（市）人民政府鼓励旅游企业、景点景区依托红色资源发展红色旅游，推出具有红色文化特色的旅游项目。
工作措施与目标分列核对
-/
def check_2f393b72f51d_45 : Rule :=
  ⟨"自治州、县（市）人民政府", ["鼓励"], "旅游企业、景点景区依托红色资源发展红色旅游，推出具有红色文化特色的旅游项目"⟩
theorem rule_2f393b72f51d_45 (e : Evidence) (f : String → Fact) :
    ((review check_2f393b72f51d_45 e).1 = .recorded ↔
      check_2f393b72f51d_45.verbs ≠ [] ∧ e.scope check_2f393b72f51d_45.context = .yes ∧
      e.sameSubject check_2f393b72f51d_45.subject = .yes ∧
      ∀ v ∈ check_2f393b72f51d_45.verbs, e.measure v check_2f393b72f51d_45.subject = .yes) ∧
    review check_2f393b72f51d_45 {e with outcome := f} = ((review check_2f393b72f51d_45 e).1, f check_2f393b72f51d_45.subject) :=
  ⟨recorded_iff check_2f393b72f51d_45 e, outcome_independent check_2f393b72f51d_45 e f⟩
example : tests check_2f393b72f51d_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
