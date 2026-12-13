import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第四条（节选）　鼓励投资者在本市投资创业，对为本市经济发展作出重大贡献的投资者或者企业，予以表彰或者奖励。
工作措施与目标分列核对
-/
def check_ff2f8f34ec24_4 : Rule :=
  ⟨"", ["鼓励"], "投资者在本市投资创业，对为本市经济发展作出重大贡献的投资者或者企业，予以表彰或者奖励"⟩
theorem rule_ff2f8f34ec24_4 (e : Evidence) (f : String → Fact) :
    ((review check_ff2f8f34ec24_4 e).1 = .recorded ↔
      check_ff2f8f34ec24_4.verbs ≠ [] ∧ e.scope check_ff2f8f34ec24_4.context = .yes ∧
      e.sameSubject check_ff2f8f34ec24_4.subject = .yes ∧
      ∀ v ∈ check_ff2f8f34ec24_4.verbs, e.measure v check_ff2f8f34ec24_4.subject = .yes) ∧
    review check_ff2f8f34ec24_4 {e with outcome := f} = ((review check_ff2f8f34ec24_4 e).1, f check_ff2f8f34ec24_4.subject) :=
  ⟨recorded_iff check_ff2f8f34ec24_4 e, outcome_independent check_ff2f8f34ec24_4 e f⟩
example : tests check_ff2f8f34ec24_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十七条（节选）　市、县（市）区人民政府应当加强政务服务场所建设，建立乡镇、街道便民服务中心和村、社区便民服务站，提供满足工作需要的条件。
工作措施与目标分列核对
-/
def check_b99e924cb398_17 : Rule :=
  ⟨"市、县（市）区人民政府应当", ["加强"], "政务服务场所建设，建立乡镇、街道便民服务中心和村、社区便民服务站，提供满足工作需要的条件"⟩
theorem rule_b99e924cb398_17 (e : Evidence) (f : String → Fact) :
    ((review check_b99e924cb398_17 e).1 = .recorded ↔
      check_b99e924cb398_17.verbs ≠ [] ∧ e.scope check_b99e924cb398_17.context = .yes ∧
      e.sameSubject check_b99e924cb398_17.subject = .yes ∧
      ∀ v ∈ check_b99e924cb398_17.verbs, e.measure v check_b99e924cb398_17.subject = .yes) ∧
    review check_b99e924cb398_17 {e with outcome := f} = ((review check_b99e924cb398_17 e).1, f check_b99e924cb398_17.subject) :=
  ⟨recorded_iff check_b99e924cb398_17 e, outcome_independent check_b99e924cb398_17 e f⟩
example : tests check_b99e924cb398_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十七条（节选）　鼓励在法治框架内开展先行先试和探索创新。
工作措施与目标分列核对
-/
def check_b99e924cb398_57 : Rule :=
  ⟨"", ["鼓励"], "在法治框架内开展先行先试和探索创新"⟩
theorem rule_b99e924cb398_57 (e : Evidence) (f : String → Fact) :
    ((review check_b99e924cb398_57 e).1 = .recorded ↔
      check_b99e924cb398_57.verbs ≠ [] ∧ e.scope check_b99e924cb398_57.context = .yes ∧
      e.sameSubject check_b99e924cb398_57.subject = .yes ∧
      ∀ v ∈ check_b99e924cb398_57.verbs, e.measure v check_b99e924cb398_57.subject = .yes) ∧
    review check_b99e924cb398_57 {e with outcome := f} = ((review check_b99e924cb398_57 e).1, f check_b99e924cb398_57.subject) :=
  ⟨recorded_iff check_b99e924cb398_57 e, outcome_independent check_b99e924cb398_57 e f⟩
example : tests check_b99e924cb398_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第二十条（节选）　鼓励建设综合性科技成果转化服务平台，支持其建立应用型科技成果资源库和企业技术需求库，收集汇聚各类创新主体科技成果和技术需求，定期发布成果和需求清单。
工作措施与目标分列核对
-/
def check_9f4cb42d018c_20 : Rule :=
  ⟨"", ["鼓励"], "建设综合性科技成果转化服务平台，支持其建立应用型科技成果资源库和企业技术需求库，收集汇聚各类创新主体科技成果和技术需求，定期发布成果和需求清单"⟩
theorem rule_9f4cb42d018c_20 (e : Evidence) (f : String → Fact) :
    ((review check_9f4cb42d018c_20 e).1 = .recorded ↔
      check_9f4cb42d018c_20.verbs ≠ [] ∧ e.scope check_9f4cb42d018c_20.context = .yes ∧
      e.sameSubject check_9f4cb42d018c_20.subject = .yes ∧
      ∀ v ∈ check_9f4cb42d018c_20.verbs, e.measure v check_9f4cb42d018c_20.subject = .yes) ∧
    review check_9f4cb42d018c_20 {e with outcome := f} = ((review check_9f4cb42d018c_20 e).1, f check_9f4cb42d018c_20.subject) :=
  ⟨recorded_iff check_9f4cb42d018c_20 e, outcome_independent check_9f4cb42d018c_20 e f⟩
example : tests check_9f4cb42d018c_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十四条（节选）　支持发展多层次资本市场和金融要素市场，支持科技创新企业依法开展上市挂牌、发行债券、并购重组、再融资等活动。
工作措施与目标分列核对
-/
def check_9f4cb42d018c_34 : Rule :=
  ⟨"", ["支持"], "发展多层次资本市场和金融要素市场，支持科技创新企业依法开展上市挂牌、发行债券、并购重组、再融资等活动"⟩
theorem rule_9f4cb42d018c_34 (e : Evidence) (f : String → Fact) :
    ((review check_9f4cb42d018c_34 e).1 = .recorded ↔
      check_9f4cb42d018c_34.verbs ≠ [] ∧ e.scope check_9f4cb42d018c_34.context = .yes ∧
      e.sameSubject check_9f4cb42d018c_34.subject = .yes ∧
      ∀ v ∈ check_9f4cb42d018c_34.verbs, e.measure v check_9f4cb42d018c_34.subject = .yes) ∧
    review check_9f4cb42d018c_34 {e with outcome := f} = ((review check_9f4cb42d018c_34 e).1, f check_9f4cb42d018c_34.subject) :=
  ⟨recorded_iff check_9f4cb42d018c_34 e, outcome_independent check_9f4cb42d018c_34 e f⟩
example : tests check_9f4cb42d018c_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
