import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十八条（节选）　支持各类养老服务组织为居家老年人提供生活照料、家政服务、餐饮配送、医疗护理、精神慰藉、应急救助等服务。
专门事项的工作原则与地方行动
-/
def check_89febef5e369_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "各类养老服务组织为居家老年人提供生活照料、家政服务、餐饮配送、医疗护理、精神慰藉、应急救助等服务"⟩
theorem rule_89febef5e369_18 (e : Evidence) (f : String → Fact) :
    ((review check_89febef5e369_18 e).1 = .recorded ↔
      check_89febef5e369_18.verbs ≠ [] ∧ e.scope check_89febef5e369_18.context = .yes ∧
      e.sameSubject check_89febef5e369_18.subject = .yes ∧
      ∀ v ∈ check_89febef5e369_18.verbs, e.measure v check_89febef5e369_18.subject = .yes) ∧
    review check_89febef5e369_18 {e with outcome := f} = ((review check_89febef5e369_18 e).1, f check_89febef5e369_18.subject) :=
  ⟨recorded_iff check_89febef5e369_18 e, outcome_independent check_89febef5e369_18 e f⟩
example : tests check_89febef5e369_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第十四条（节选）　居民委员会选举实行无记名投票。
专门事项的工作原则与地方行动
-/
def check_db5c74670888_14 : Rule :=
  ⟨"居民委员会选举", ["实行"], "无记名投票"⟩
theorem rule_db5c74670888_14 (e : Evidence) (f : String → Fact) :
    ((review check_db5c74670888_14 e).1 = .recorded ↔
      check_db5c74670888_14.verbs ≠ [] ∧ e.scope check_db5c74670888_14.context = .yes ∧
      e.sameSubject check_db5c74670888_14.subject = .yes ∧
      ∀ v ∈ check_db5c74670888_14.verbs, e.measure v check_db5c74670888_14.subject = .yes) ∧
    review check_db5c74670888_14 {e with outcome := f} = ((review check_db5c74670888_14 e).1, f check_db5c74670888_14.subject) :=
  ⟨recorded_iff check_db5c74670888_14 e, outcome_independent check_db5c74670888_14 e f⟩
example : tests check_db5c74670888_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第三条（节选）　先行区建设坚持生态优先、绿色发展，量水而行、节水优先，因地制宜、分类施策，统筹谋划、协同推进的原则。
专门事项的工作原则与地方行动
-/
def check_14ccc0c73646_3 : Rule :=
  ⟨"先行区建设", ["坚持"], "生态优先、绿色发展，量水而行、节水优先，因地制宜、分类施策，统筹谋划、协同推进的原则"⟩
theorem rule_14ccc0c73646_3 (e : Evidence) (f : String → Fact) :
    ((review check_14ccc0c73646_3 e).1 = .recorded ↔
      check_14ccc0c73646_3.verbs ≠ [] ∧ e.scope check_14ccc0c73646_3.context = .yes ∧
      e.sameSubject check_14ccc0c73646_3.subject = .yes ∧
      ∀ v ∈ check_14ccc0c73646_3.verbs, e.measure v check_14ccc0c73646_3.subject = .yes) ∧
    review check_14ccc0c73646_3 {e with outcome := f} = ((review check_14ccc0c73646_3 e).1, f check_14ccc0c73646_3.subject) :=
  ⟨recorded_iff check_14ccc0c73646_3 e, outcome_independent check_14ccc0c73646_3 e f⟩
example : tests check_14ccc0c73646_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十三条（节选）　私营企业工会主席参与研究企业长远发展规划和涉及职工切身利益等重大问题，反映职工的意见和要求。
专门事项的工作原则与地方行动
-/
def check_7c3127bc424e_13 : Rule :=
  ⟨"私营企业工会主席", ["参与"], "研究企业长远发展规划和涉及职工切身利益等重大问题，反映职工的意见和要求"⟩
theorem rule_7c3127bc424e_13 (e : Evidence) (f : String → Fact) :
    ((review check_7c3127bc424e_13 e).1 = .recorded ↔
      check_7c3127bc424e_13.verbs ≠ [] ∧ e.scope check_7c3127bc424e_13.context = .yes ∧
      e.sameSubject check_7c3127bc424e_13.subject = .yes ∧
      ∀ v ∈ check_7c3127bc424e_13.verbs, e.measure v check_7c3127bc424e_13.subject = .yes) ∧
    review check_7c3127bc424e_13 {e with outcome := f} = ((review check_7c3127bc424e_13 e).1, f check_7c3127bc424e_13.subject) :=
  ⟨recorded_iff check_7c3127bc424e_13 e, outcome_independent check_7c3127bc424e_13 e f⟩
example : tests check_7c3127bc424e_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十五条（节选）　科协对专业技术人员开展多层次、多学科的培训和继续教育工作。
专门事项的工作原则与地方行动
-/
def check_ae48ca3e0447_15 : Rule :=
  ⟨"科协对专业技术人员", ["开展"], "多层次、多学科的培训和继续教育工作"⟩
theorem rule_ae48ca3e0447_15 (e : Evidence) (f : String → Fact) :
    ((review check_ae48ca3e0447_15 e).1 = .recorded ↔
      check_ae48ca3e0447_15.verbs ≠ [] ∧ e.scope check_ae48ca3e0447_15.context = .yes ∧
      e.sameSubject check_ae48ca3e0447_15.subject = .yes ∧
      ∀ v ∈ check_ae48ca3e0447_15.verbs, e.measure v check_ae48ca3e0447_15.subject = .yes) ∧
    review check_ae48ca3e0447_15 {e with outcome := f} = ((review check_ae48ca3e0447_15 e).1, f check_ae48ca3e0447_15.subject) :=
  ⟨recorded_iff check_ae48ca3e0447_15 e, outcome_independent check_ae48ca3e0447_15 e f⟩
example : tests check_ae48ca3e0447_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十四条（节选）　学校、文化馆（站）、青少年宫、图书馆、书店等场所可安排专业辅导人员建立公益性上网场所，对未成年人免费或优惠开放。
专门事项的工作原则与地方行动
-/
def check_73080d1649fa_24 : Rule :=
  ⟨"学校、文化馆（站）、青少年宫、图书馆、书店等场所可安排专业辅导人员", ["建立"], "公益性上网场所，对未成年人免费或优惠开放"⟩
theorem rule_73080d1649fa_24 (e : Evidence) (f : String → Fact) :
    ((review check_73080d1649fa_24 e).1 = .recorded ↔
      check_73080d1649fa_24.verbs ≠ [] ∧ e.scope check_73080d1649fa_24.context = .yes ∧
      e.sameSubject check_73080d1649fa_24.subject = .yes ∧
      ∀ v ∈ check_73080d1649fa_24.verbs, e.measure v check_73080d1649fa_24.subject = .yes) ∧
    review check_73080d1649fa_24 {e with outcome := f} = ((review check_73080d1649fa_24 e).1, f check_73080d1649fa_24.subject) :=
  ⟨recorded_iff check_73080d1649fa_24 e, outcome_independent check_73080d1649fa_24 e f⟩
example : tests check_73080d1649fa_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
