import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第十七条（节选）　支持生产经营者构建金华两头乌生鲜冷链物流配送体系，支持依托专业市场、影视文化等资源优势，开设专卖店、展示体验馆，发展直播带货、场景体验等新业态，拓展国内外市场。
工作措施与目标分列核对
-/
def check_97f0a9cbc776_17 : Rule :=
  ⟨"", ["支持"], "生产经营者构建金华两头乌生鲜冷链物流配送体系，支持依托专业市场、影视文化等资源优势，开设专卖店、展示体验馆，发展直播带货、场景体验等新业态，拓展国内外市场"⟩
theorem rule_97f0a9cbc776_17 (e : Evidence) (f : String → Fact) :
    ((review check_97f0a9cbc776_17 e).1 = .recorded ↔
      check_97f0a9cbc776_17.verbs ≠ [] ∧ e.scope check_97f0a9cbc776_17.context = .yes ∧
      e.sameSubject check_97f0a9cbc776_17.subject = .yes ∧
      ∀ v ∈ check_97f0a9cbc776_17.verbs, e.measure v check_97f0a9cbc776_17.subject = .yes) ∧
    review check_97f0a9cbc776_17 {e with outcome := f} = ((review check_97f0a9cbc776_17 e).1, f check_97f0a9cbc776_17.subject) :=
  ⟨recorded_iff check_97f0a9cbc776_17 e, outcome_independent check_97f0a9cbc776_17 e f⟩
example : tests check_97f0a9cbc776_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立科技创新免责机制，科学制定国有资本经营绩效评价制度，不简单以单一项目或者单一年度亏损作为负面评价依据。
工作措施与目标分列核对
-/
def check_c1dca7bc2f89_27 : Rule :=
  ⟨"市、县（市、区）人民政府应当", ["建立"], "科技创新免责机制，科学制定国有资本经营绩效评价制度，不简单以单一项目或者单一年度亏损作为负面评价依据"⟩
theorem rule_c1dca7bc2f89_27 (e : Evidence) (f : String → Fact) :
    ((review check_c1dca7bc2f89_27 e).1 = .recorded ↔
      check_c1dca7bc2f89_27.verbs ≠ [] ∧ e.scope check_c1dca7bc2f89_27.context = .yes ∧
      e.sameSubject check_c1dca7bc2f89_27.subject = .yes ∧
      ∀ v ∈ check_c1dca7bc2f89_27.verbs, e.measure v check_c1dca7bc2f89_27.subject = .yes) ∧
    review check_c1dca7bc2f89_27 {e with outcome := f} = ((review check_c1dca7bc2f89_27 e).1, f check_c1dca7bc2f89_27.subject) :=
  ⟨recorded_iff check_c1dca7bc2f89_27 e, outcome_independent check_c1dca7bc2f89_27 e f⟩
example : tests check_c1dca7bc2f89_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十五条（节选）　县（市、区）传统村落保护主管部门应当及时采取措施进行保护。
工作措施与目标分列核对
-/
def check_caf39de3900f_25 : Rule :=
  ⟨"县（市、区）传统村落保护主管部门应当及时", ["采取"], "措施进行保护"⟩
theorem rule_caf39de3900f_25 (e : Evidence) (f : String → Fact) :
    ((review check_caf39de3900f_25 e).1 = .recorded ↔
      check_caf39de3900f_25.verbs ≠ [] ∧ e.scope check_caf39de3900f_25.context = .yes ∧
      e.sameSubject check_caf39de3900f_25.subject = .yes ∧
      ∀ v ∈ check_caf39de3900f_25.verbs, e.measure v check_caf39de3900f_25.subject = .yes) ∧
    review check_caf39de3900f_25 {e with outcome := f} = ((review check_caf39de3900f_25 e).1, f check_caf39de3900f_25.subject) :=
  ⟨recorded_iff check_caf39de3900f_25 e, outcome_independent check_caf39de3900f_25 e f⟩
example : tests check_caf39de3900f_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，建立养犬管理协调和保障机制，协调解决养犬管理工作中的重大问题，将养犬管理工作所需资金纳入财政预算。
工作措施与目标分列核对
-/
def check_4b009fa80391_4 : Rule :=
  ⟨"市、县（市、区）人民政府应当", ["加强"], "对养犬管理工作的领导，建立养犬管理协调和保障机制，协调解决养犬管理工作中的重大问题，将养犬管理工作所需资金纳入财政预算"⟩
theorem rule_4b009fa80391_4 (e : Evidence) (f : String → Fact) :
    ((review check_4b009fa80391_4 e).1 = .recorded ↔
      check_4b009fa80391_4.verbs ≠ [] ∧ e.scope check_4b009fa80391_4.context = .yes ∧
      e.sameSubject check_4b009fa80391_4.subject = .yes ∧
      ∀ v ∈ check_4b009fa80391_4.verbs, e.measure v check_4b009fa80391_4.subject = .yes) ∧
    review check_4b009fa80391_4 {e with outcome := f} = ((review check_4b009fa80391_4 e).1, f check_4b009fa80391_4.subject) :=
  ⟨recorded_iff check_4b009fa80391_4 e, outcome_independent check_4b009fa80391_4 e f⟩
example : tests check_4b009fa80391_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
