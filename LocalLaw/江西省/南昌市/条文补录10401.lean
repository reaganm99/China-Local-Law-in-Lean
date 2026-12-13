import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文节选
第二条（节选）　市人民代表大会常务委员会开展规范性文件备案审查工作，适用本规定。
工作措施与目标分列核对
-/
def check_9c1d506c6f19_2 : Rule :=
  ⟨"市人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本规定"⟩
theorem rule_9c1d506c6f19_2 (e : Evidence) (f : String → Fact) :
    ((review check_9c1d506c6f19_2 e).1 = .recorded ↔
      check_9c1d506c6f19_2.verbs ≠ [] ∧ e.scope check_9c1d506c6f19_2.context = .yes ∧
      e.sameSubject check_9c1d506c6f19_2.subject = .yes ∧
      ∀ v ∈ check_9c1d506c6f19_2.verbs, e.measure v check_9c1d506c6f19_2.subject = .yes) ∧
    review check_9c1d506c6f19_2 {e with outcome := f} = ((review check_9c1d506c6f19_2 e).1, f check_9c1d506c6f19_2.subject) :=
  ⟨recorded_iff check_9c1d506c6f19_2 e, outcome_independent check_9c1d506c6f19_2 e f⟩
example : tests check_9c1d506c6f19_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第十一条（节选）　本市加强产业结构调整，促进产业转型升级，加快发展先进制造业、现代服务业和现代农业。
工作措施与目标分列核对
-/
def check_ee196aaff2f9_11 : Rule :=
  ⟨"本市", ["加强"], "产业结构调整，促进产业转型升级，加快发展先进制造业、现代服务业和现代农业"⟩
theorem rule_ee196aaff2f9_11 (e : Evidence) (f : String → Fact) :
    ((review check_ee196aaff2f9_11 e).1 = .recorded ↔
      check_ee196aaff2f9_11.verbs ≠ [] ∧ e.scope check_ee196aaff2f9_11.context = .yes ∧
      e.sameSubject check_ee196aaff2f9_11.subject = .yes ∧
      ∀ v ∈ check_ee196aaff2f9_11.verbs, e.measure v check_ee196aaff2f9_11.subject = .yes) ∧
    review check_ee196aaff2f9_11 {e with outcome := f} = ((review check_ee196aaff2f9_11 e).1, f check_ee196aaff2f9_11.subject) :=
  ⟨recorded_iff check_ee196aaff2f9_11 e, outcome_independent check_ee196aaff2f9_11 e f⟩
example : tests check_ee196aaff2f9_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第七条（节选）　鼓励和加强城市绿化的科学研究，推广先进技术，提高城市绿化的科学技术和艺术水平。
两项措施逐项核对
-/
def check_a6ecceefda9d_7 : Rule :=
  ⟨"", ["鼓励", "加强"], "城市绿化的科学研究，推广先进技术，提高城市绿化的科学技术和艺术水平"⟩
theorem rule_a6ecceefda9d_7 (e : Evidence) (f : String → Fact) :
    ((review check_a6ecceefda9d_7 e).1 = .recorded ↔
      check_a6ecceefda9d_7.verbs ≠ [] ∧ e.scope check_a6ecceefda9d_7.context = .yes ∧
      e.sameSubject check_a6ecceefda9d_7.subject = .yes ∧
      ∀ v ∈ check_a6ecceefda9d_7.verbs, e.measure v check_a6ecceefda9d_7.subject = .yes) ∧
    review check_a6ecceefda9d_7 {e with outcome := f} = ((review check_a6ecceefda9d_7 e).1, f check_a6ecceefda9d_7.subject) :=
  ⟨recorded_iff check_a6ecceefda9d_7 e, outcome_independent check_a6ecceefda9d_7 e f⟩
example : tests check_a6ecceefda9d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十六条（节选）　国家保护树木所有者和管理者的合法权益。
工作措施与目标分列核对
-/
def check_a6ecceefda9d_26 : Rule :=
  ⟨"国家", ["保护"], "树木所有者和管理者的合法权益"⟩
theorem rule_a6ecceefda9d_26 (e : Evidence) (f : String → Fact) :
    ((review check_a6ecceefda9d_26 e).1 = .recorded ↔
      check_a6ecceefda9d_26.verbs ≠ [] ∧ e.scope check_a6ecceefda9d_26.context = .yes ∧
      e.sameSubject check_a6ecceefda9d_26.subject = .yes ∧
      ∀ v ∈ check_a6ecceefda9d_26.verbs, e.measure v check_a6ecceefda9d_26.subject = .yes) ∧
    review check_a6ecceefda9d_26 {e with outcome := f} = ((review check_a6ecceefda9d_26 e).1, f check_a6ecceefda9d_26.subject) :=
  ⟨recorded_iff check_a6ecceefda9d_26 e, outcome_independent check_a6ecceefda9d_26 e f⟩
example : tests check_a6ecceefda9d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第二十八条（节选）　市、县（区）人民政府鼓励金融机构拓宽抵押担保范围、创新信贷方式，畅通居家养老服务机构融资贷款渠道。
工作措施与目标分列核对
-/
def check_4883b5fc2504_28 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励"], "金融机构拓宽抵押担保范围、创新信贷方式，畅通居家养老服务机构融资贷款渠道"⟩
theorem rule_4883b5fc2504_28 (e : Evidence) (f : String → Fact) :
    ((review check_4883b5fc2504_28 e).1 = .recorded ↔
      check_4883b5fc2504_28.verbs ≠ [] ∧ e.scope check_4883b5fc2504_28.context = .yes ∧
      e.sameSubject check_4883b5fc2504_28.subject = .yes ∧
      ∀ v ∈ check_4883b5fc2504_28.verbs, e.measure v check_4883b5fc2504_28.subject = .yes) ∧
    review check_4883b5fc2504_28 {e with outcome := f} = ((review check_4883b5fc2504_28 e).1, f check_4883b5fc2504_28.subject) :=
  ⟨recorded_iff check_4883b5fc2504_28 e, outcome_independent check_4883b5fc2504_28 e f⟩
example : tests check_4883b5fc2504_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第二十一条（节选）　市、县（区）人民政府鼓励建设雨水收集和利用装置,提高雨水资源利用效率。
工作措施与目标分列核对
-/
def check_05eb593f5e0d_21 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励"], "建设雨水收集和利用装置,提高雨水资源利用效率"⟩
theorem rule_05eb593f5e0d_21 (e : Evidence) (f : String → Fact) :
    ((review check_05eb593f5e0d_21 e).1 = .recorded ↔
      check_05eb593f5e0d_21.verbs ≠ [] ∧ e.scope check_05eb593f5e0d_21.context = .yes ∧
      e.sameSubject check_05eb593f5e0d_21.subject = .yes ∧
      ∀ v ∈ check_05eb593f5e0d_21.verbs, e.measure v check_05eb593f5e0d_21.subject = .yes) ∧
    review check_05eb593f5e0d_21 {e with outcome := f} = ((review check_05eb593f5e0d_21 e).1, f check_05eb593f5e0d_21.subject) :=
  ⟨recorded_iff check_05eb593f5e0d_21 e, outcome_independent check_05eb593f5e0d_21 e f⟩
example : tests check_05eb593f5e0d_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
