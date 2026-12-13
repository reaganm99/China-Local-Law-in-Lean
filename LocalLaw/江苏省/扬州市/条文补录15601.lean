import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第十二条（节选）　支持职业学校与企业联合建设“双元制”专业，开设“订单班”、中国特色学徒制班、现场工程师班（学院）等，共建开放型区域产教融合“双元”实践中心和虚拟仿真实训基地等平台，引导企业深度参与专业规划、课程设置、教材开发、教学实施、实训组织和质量评价。
地方行动与政策成效分开记录
-/
def check_ff80da77009e_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "职业学校与企业联合建设“双元制”专业，开设“订单班”、中国特色学徒制班、现场工程师班（学院）等，共建开放型区域产教融合“双元”实践中心和虚拟仿真实训基地等平台，引导企业深度参与专业规划、课程设置、教材开发、教学实施、实训组织和质量评价"⟩
theorem rule_ff80da77009e_12 (e : Evidence) (f : String → Fact) :
    ((review check_ff80da77009e_12 e).1 = .recorded ↔
      check_ff80da77009e_12.verbs ≠ [] ∧ e.scope check_ff80da77009e_12.context = .yes ∧
      e.sameSubject check_ff80da77009e_12.subject = .yes ∧
      ∀ v ∈ check_ff80da77009e_12.verbs, e.measure v check_ff80da77009e_12.subject = .yes) ∧
    review check_ff80da77009e_12 {e with outcome := f} = ((review check_ff80da77009e_12 e).1, f check_ff80da77009e_12.subject) :=
  ⟨recorded_iff check_ff80da77009e_12 e, outcome_independent check_ff80da77009e_12 e f⟩
example : tests check_ff80da77009e_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第十三条（节选）　推行学校教学、企业实训“双方案”培养制度，制定职业教育人才培养指南，推广项目教学、案例教学等方式。
地方行动与政策成效分开记录
-/
def check_ff80da77009e_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "学校教学、企业实训“双方案”培养制度，制定职业教育人才培养指南，推广项目教学、案例教学等方式"⟩
theorem rule_ff80da77009e_13 (e : Evidence) (f : String → Fact) :
    ((review check_ff80da77009e_13 e).1 = .recorded ↔
      check_ff80da77009e_13.verbs ≠ [] ∧ e.scope check_ff80da77009e_13.context = .yes ∧
      e.sameSubject check_ff80da77009e_13.subject = .yes ∧
      ∀ v ∈ check_ff80da77009e_13.verbs, e.measure v check_ff80da77009e_13.subject = .yes) ∧
    review check_ff80da77009e_13 {e with outcome := f} = ((review check_ff80da77009e_13 e).1, f check_ff80da77009e_13.subject) :=
  ⟨recorded_iff check_ff80da77009e_13 e, outcome_independent check_ff80da77009e_13 e f⟩
example : tests check_ff80da77009e_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第四十九条（节选）　完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、协调联动、高效便捷的多元化纠纷解决机制，建设非诉讼纠纷解决综合平台和诉调对接、访调对接、诉裁衔接平台，畅通纠纷解决渠道。
地方行动与政策成效分开记录
-/
def check_e58a39aaac9d_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、协调联动、高效便捷的多元化纠纷解决机制，建设非诉讼纠纷解决综合平台和诉调对接、访调对接、诉裁衔接平台，畅通纠纷解决渠道"⟩
theorem rule_e58a39aaac9d_49 (e : Evidence) (f : String → Fact) :
    ((review check_e58a39aaac9d_49 e).1 = .recorded ↔
      check_e58a39aaac9d_49.verbs ≠ [] ∧ e.scope check_e58a39aaac9d_49.context = .yes ∧
      e.sameSubject check_e58a39aaac9d_49.subject = .yes ∧
      ∀ v ∈ check_e58a39aaac9d_49.verbs, e.measure v check_e58a39aaac9d_49.subject = .yes) ∧
    review check_e58a39aaac9d_49 {e with outcome := f} = ((review check_e58a39aaac9d_49 e).1, f check_e58a39aaac9d_49.subject) :=
  ⟨recorded_iff check_e58a39aaac9d_49 e, outcome_independent check_e58a39aaac9d_49 e f⟩
example : tests check_e58a39aaac9d_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第五十条（节选）　加强公共法律服务体系建设，优化律师、公证、司法鉴定、法律援助、调解、仲裁等公共法律服务资源配置，加快构建覆盖城乡、便捷高效、均等普惠的现代公共法律服务体系。
地方行动与政策成效分开记录
-/
def check_e58a39aaac9d_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "公共法律服务体系建设，优化律师、公证、司法鉴定、法律援助、调解、仲裁等公共法律服务资源配置，加快构建覆盖城乡、便捷高效、均等普惠的现代公共法律服务体系"⟩
theorem rule_e58a39aaac9d_50 (e : Evidence) (f : String → Fact) :
    ((review check_e58a39aaac9d_50 e).1 = .recorded ↔
      check_e58a39aaac9d_50.verbs ≠ [] ∧ e.scope check_e58a39aaac9d_50.context = .yes ∧
      e.sameSubject check_e58a39aaac9d_50.subject = .yes ∧
      ∀ v ∈ check_e58a39aaac9d_50.verbs, e.measure v check_e58a39aaac9d_50.subject = .yes) ∧
    review check_e58a39aaac9d_50 {e with outcome := f} = ((review check_e58a39aaac9d_50 e).1, f check_e58a39aaac9d_50.subject) :=
  ⟨recorded_iff check_e58a39aaac9d_50 e, outcome_independent check_e58a39aaac9d_50 e f⟩
example : tests check_e58a39aaac9d_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第五十四条（节选）　弘扬新时代企业家精神，营造“尊商、重商、亲商、爱商”浓厚社会氛围，增强企业家在扬州发展的荣誉感、获得感、归属感。
地方行动与政策成效分开记录
-/
def check_e58a39aaac9d_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "新时代企业家精神，营造“尊商、重商、亲商、爱商”浓厚社会氛围，增强企业家在扬州发展的荣誉感、获得感、归属感"⟩
theorem rule_e58a39aaac9d_54 (e : Evidence) (f : String → Fact) :
    ((review check_e58a39aaac9d_54 e).1 = .recorded ↔
      check_e58a39aaac9d_54.verbs ≠ [] ∧ e.scope check_e58a39aaac9d_54.context = .yes ∧
      e.sameSubject check_e58a39aaac9d_54.subject = .yes ∧
      ∀ v ∈ check_e58a39aaac9d_54.verbs, e.measure v check_e58a39aaac9d_54.subject = .yes) ∧
    review check_e58a39aaac9d_54 {e with outcome := f} = ((review check_e58a39aaac9d_54 e).1, f check_e58a39aaac9d_54.subject) :=
  ⟨recorded_iff check_e58a39aaac9d_54 e, outcome_independent check_e58a39aaac9d_54 e f⟩
example : tests check_e58a39aaac9d_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第四条（节选）　建立健全社区党组织、社区居（村）民委员会、业主委员会和物业服务企业议事协调机制，发挥社区党组织在社区治理中的领导作用。
地方行动与政策成效分开记录
-/
def check_e2d6534afc19_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区党组织、社区居（村）民委员会、业主委员会和物业服务企业议事协调机制，发挥社区党组织在社区治理中的领导作用"⟩
theorem rule_e2d6534afc19_4 (e : Evidence) (f : String → Fact) :
    ((review check_e2d6534afc19_4 e).1 = .recorded ↔
      check_e2d6534afc19_4.verbs ≠ [] ∧ e.scope check_e2d6534afc19_4.context = .yes ∧
      e.sameSubject check_e2d6534afc19_4.subject = .yes ∧
      ∀ v ∈ check_e2d6534afc19_4.verbs, e.measure v check_e2d6534afc19_4.subject = .yes) ∧
    review check_e2d6534afc19_4 {e with outcome := f} = ((review check_e2d6534afc19_4 e).1, f check_e2d6534afc19_4.subject) :=
  ⟨recorded_iff check_e2d6534afc19_4 e, outcome_independent check_e2d6534afc19_4 e f⟩
example : tests check_e2d6534afc19_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第十八条（节选）　鼓励有条件的基层医疗卫生机构在基本健康体检项目之外提供可供老年人选择的优惠体检项目，对有需要的老年妇女免费妇检。
地方行动与政策成效分开记录
-/
def check_cf29c02bb1a5_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "有条件的基层医疗卫生机构在基本健康体检项目之外提供可供老年人选择的优惠体检项目，对有需要的老年妇女免费妇检"⟩
theorem rule_cf29c02bb1a5_18 (e : Evidence) (f : String → Fact) :
    ((review check_cf29c02bb1a5_18 e).1 = .recorded ↔
      check_cf29c02bb1a5_18.verbs ≠ [] ∧ e.scope check_cf29c02bb1a5_18.context = .yes ∧
      e.sameSubject check_cf29c02bb1a5_18.subject = .yes ∧
      ∀ v ∈ check_cf29c02bb1a5_18.verbs, e.measure v check_cf29c02bb1a5_18.subject = .yes) ∧
    review check_cf29c02bb1a5_18 {e with outcome := f} = ((review check_cf29c02bb1a5_18 e).1, f check_cf29c02bb1a5_18.subject) :=
  ⟨recorded_iff check_cf29c02bb1a5_18 e, outcome_independent check_cf29c02bb1a5_18 e f⟩
example : tests check_cf29c02bb1a5_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
