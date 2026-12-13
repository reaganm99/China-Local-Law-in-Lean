import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十二条（节选）　本市加强知识产权保护工作，理顺知识产权综合管理和执法体制，加强跨区域、跨部门知识产权执法协作机制。
工作措施与目标分列核对
-/
def check_9f983cac7d49_22 : Rule :=
  ⟨"本市", ["加强"], "知识产权保护工作，理顺知识产权综合管理和执法体制，加强跨区域、跨部门知识产权执法协作机制"⟩
theorem rule_9f983cac7d49_22 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_22 e).1 = .recorded ↔
      check_9f983cac7d49_22.verbs ≠ [] ∧ e.scope check_9f983cac7d49_22.context = .yes ∧
      e.sameSubject check_9f983cac7d49_22.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_22.verbs, e.measure v check_9f983cac7d49_22.subject = .yes) ∧
    review check_9f983cac7d49_22 {e with outcome := f} = ((review check_9f983cac7d49_22 e).1, f check_9f983cac7d49_22.subject) :=
  ⟨recorded_iff check_9f983cac7d49_22 e, outcome_independent check_9f983cac7d49_22 e f⟩
example : tests check_9f983cac7d49_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第十三条（节选）　本市在国家移民管理部门支持下，推动邮轮入境免签等出入境政策优化，加强政策宣传与推广，优化服务保障措施。
工作措施与目标分列核对
-/
def check_233745c2c5d5_13 : Rule :=
  ⟨"本市在国家移民管理部门", ["支持"], "下，推动邮轮入境免签等出入境政策优化，加强政策宣传与推广，优化服务保障措施"⟩
theorem rule_233745c2c5d5_13 (e : Evidence) (f : String → Fact) :
    ((review check_233745c2c5d5_13 e).1 = .recorded ↔
      check_233745c2c5d5_13.verbs ≠ [] ∧ e.scope check_233745c2c5d5_13.context = .yes ∧
      e.sameSubject check_233745c2c5d5_13.subject = .yes ∧
      ∀ v ∈ check_233745c2c5d5_13.verbs, e.measure v check_233745c2c5d5_13.subject = .yes) ∧
    review check_233745c2c5d5_13 {e with outcome := f} = ((review check_233745c2c5d5_13 e).1, f check_233745c2c5d5_13.subject) :=
  ⟨recorded_iff check_233745c2c5d5_13 e, outcome_independent check_233745c2c5d5_13 e f⟩
example : tests check_233745c2c5d5_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十三条（节选）　鼓励有条件的场所和单位配备自动体外除颤仪。
工作措施与目标分列核对
-/
def check_28c4a859cadc_43 : Rule :=
  ⟨"", ["鼓励"], "有条件的场所和单位配备自动体外除颤仪"⟩
theorem rule_28c4a859cadc_43 (e : Evidence) (f : String → Fact) :
    ((review check_28c4a859cadc_43 e).1 = .recorded ↔
      check_28c4a859cadc_43.verbs ≠ [] ∧ e.scope check_28c4a859cadc_43.context = .yes ∧
      e.sameSubject check_28c4a859cadc_43.subject = .yes ∧
      ∀ v ∈ check_28c4a859cadc_43.verbs, e.measure v check_28c4a859cadc_43.subject = .yes) ∧
    review check_28c4a859cadc_43 {e with outcome := f} = ((review check_28c4a859cadc_43 e).1, f check_28c4a859cadc_43.subject) :=
  ⟨recorded_iff check_28c4a859cadc_43 e, outcome_independent check_28c4a859cadc_43 e f⟩
example : tests check_28c4a859cadc_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第三十五条（节选）　本市建立国际仲裁专家库，为推进国际商事仲裁中心建设提供智力支持。
工作措施与目标分列核对
-/
def check_901fbde0c448_35 : Rule :=
  ⟨"本市", ["建立"], "国际仲裁专家库，为推进国际商事仲裁中心建设提供智力支持"⟩
theorem rule_901fbde0c448_35 (e : Evidence) (f : String → Fact) :
    ((review check_901fbde0c448_35 e).1 = .recorded ↔
      check_901fbde0c448_35.verbs ≠ [] ∧ e.scope check_901fbde0c448_35.context = .yes ∧
      e.sameSubject check_901fbde0c448_35.subject = .yes ∧
      ∀ v ∈ check_901fbde0c448_35.verbs, e.measure v check_901fbde0c448_35.subject = .yes) ∧
    review check_901fbde0c448_35 {e with outcome := f} = ((review check_901fbde0c448_35 e).1, f check_901fbde0c448_35.subject) :=
  ⟨recorded_iff check_901fbde0c448_35 e, outcome_independent check_901fbde0c448_35 e f⟩
example : tests check_901fbde0c448_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第六十条（节选）　本市各级人民检察院推进金融检察机制创新，探索开展金融领域公益诉讼等工作。
工作措施与目标分列核对
-/
def check_7d11432b70f0_60 : Rule :=
  ⟨"本市各级人民检察院", ["推进"], "金融检察机制创新，探索开展金融领域公益诉讼等工作"⟩
theorem rule_7d11432b70f0_60 (e : Evidence) (f : String → Fact) :
    ((review check_7d11432b70f0_60 e).1 = .recorded ↔
      check_7d11432b70f0_60.verbs ≠ [] ∧ e.scope check_7d11432b70f0_60.context = .yes ∧
      e.sameSubject check_7d11432b70f0_60.subject = .yes ∧
      ∀ v ∈ check_7d11432b70f0_60.verbs, e.measure v check_7d11432b70f0_60.subject = .yes) ∧
    review check_7d11432b70f0_60 {e with outcome := f} = ((review check_7d11432b70f0_60 e).1, f check_7d11432b70f0_60.subject) :=
  ⟨recorded_iff check_7d11432b70f0_60 e, outcome_independent check_7d11432b70f0_60 e f⟩
example : tests check_7d11432b70f0_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第四十四条（节选）　本市统筹科技创新和科技安全，建立预防和化解科技安全风险的制度机制，加强科学技术研究、开发与应用活动的安全管理。
工作措施与目标分列核对
-/
def check_c4b09f2502ad_44 : Rule :=
  ⟨"本市", ["统筹"], "科技创新和科技安全，建立预防和化解科技安全风险的制度机制，加强科学技术研究、开发与应用活动的安全管理"⟩
theorem rule_c4b09f2502ad_44 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_44 e).1 = .recorded ↔
      check_c4b09f2502ad_44.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_44.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_44.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_44.verbs, e.measure v check_c4b09f2502ad_44.subject = .yes) ∧
    review check_c4b09f2502ad_44 {e with outcome := f} = ((review check_c4b09f2502ad_44 e).1, f check_c4b09f2502ad_44.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_44 e, outcome_independent check_c4b09f2502ad_44 e f⟩
example : tests check_c4b09f2502ad_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第五十六条（节选）　本市推广运用大数据、物联网等先进科技手段，创新交通管理工作模式，提升交通管理工作水平。
工作措施与目标分列核对
-/
def check_6554fedcb342_56 : Rule :=
  ⟨"本市", ["推广"], "运用大数据、物联网等先进科技手段，创新交通管理工作模式，提升交通管理工作水平"⟩
theorem rule_6554fedcb342_56 (e : Evidence) (f : String → Fact) :
    ((review check_6554fedcb342_56 e).1 = .recorded ↔
      check_6554fedcb342_56.verbs ≠ [] ∧ e.scope check_6554fedcb342_56.context = .yes ∧
      e.sameSubject check_6554fedcb342_56.subject = .yes ∧
      ∀ v ∈ check_6554fedcb342_56.verbs, e.measure v check_6554fedcb342_56.subject = .yes) ∧
    review check_6554fedcb342_56 {e with outcome := f} = ((review check_6554fedcb342_56 e).1, f check_6554fedcb342_56.subject) :=
  ⟨recorded_iff check_6554fedcb342_56 e, outcome_independent check_6554fedcb342_56 e f⟩
example : tests check_6554fedcb342_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
