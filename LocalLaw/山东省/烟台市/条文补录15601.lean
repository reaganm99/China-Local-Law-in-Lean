import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十八条（节选）　支持建设标准化乡镇（街道）综合养老服务中心，鼓励医养结合的养老机构或者有条件的基层医疗机构，托管乡镇（街道）综合养老服务中心。
地方行动与政策成效分开记录
-/
def check_bd1639866ec0_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "建设标准化乡镇（街道）综合养老服务中心，鼓励医养结合的养老机构或者有条件的基层医疗机构，托管乡镇（街道）综合养老服务中心"⟩
theorem rule_bd1639866ec0_18 (e : Evidence) (f : String → Fact) :
    ((review check_bd1639866ec0_18 e).1 = .recorded ↔
      check_bd1639866ec0_18.verbs ≠ [] ∧ e.scope check_bd1639866ec0_18.context = .yes ∧
      e.sameSubject check_bd1639866ec0_18.subject = .yes ∧
      ∀ v ∈ check_bd1639866ec0_18.verbs, e.measure v check_bd1639866ec0_18.subject = .yes) ∧
    review check_bd1639866ec0_18 {e with outcome := f} = ((review check_bd1639866ec0_18 e).1, f check_bd1639866ec0_18.subject) :=
  ⟨recorded_iff check_bd1639866ec0_18 e, outcome_independent check_bd1639866ec0_18 e f⟩
example : tests check_bd1639866ec0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第二十二条（节选）　加大对自然损坏的生态环境修复治理的投入力度，将修复治理资金纳入年度预算，鼓励通过市场化、多元化方式筹集生态保护资金。
地方行动与政策成效分开记录
-/
def check_9f80de44b6b3_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "对自然损坏的生态环境修复治理的投入力度，将修复治理资金纳入年度预算，鼓励通过市场化、多元化方式筹集生态保护资金"⟩
theorem rule_9f80de44b6b3_22 (e : Evidence) (f : String → Fact) :
    ((review check_9f80de44b6b3_22 e).1 = .recorded ↔
      check_9f80de44b6b3_22.verbs ≠ [] ∧ e.scope check_9f80de44b6b3_22.context = .yes ∧
      e.sameSubject check_9f80de44b6b3_22.subject = .yes ∧
      ∀ v ∈ check_9f80de44b6b3_22.verbs, e.measure v check_9f80de44b6b3_22.subject = .yes) ∧
    review check_9f80de44b6b3_22 {e with outcome := f} = ((review check_9f80de44b6b3_22 e).1, f check_9f80de44b6b3_22.subject) :=
  ⟨recorded_iff check_9f80de44b6b3_22 e, outcome_independent check_9f80de44b6b3_22 e f⟩
example : tests check_9f80de44b6b3_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十一条（节选）　鼓励科学技术研究开发机构、高等学校、企业以及科技人员加强基础研究，提升科学技术的源头供给能力。
地方行动与政策成效分开记录
-/
def check_fe5095ff7cc8_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "科学技术研究开发机构、高等学校、企业以及科技人员加强基础研究，提升科学技术的源头供给能力"⟩
theorem rule_fe5095ff7cc8_11 (e : Evidence) (f : String → Fact) :
    ((review check_fe5095ff7cc8_11 e).1 = .recorded ↔
      check_fe5095ff7cc8_11.verbs ≠ [] ∧ e.scope check_fe5095ff7cc8_11.context = .yes ∧
      e.sameSubject check_fe5095ff7cc8_11.subject = .yes ∧
      ∀ v ∈ check_fe5095ff7cc8_11.verbs, e.measure v check_fe5095ff7cc8_11.subject = .yes) ∧
    review check_fe5095ff7cc8_11 {e with outcome := f} = ((review check_fe5095ff7cc8_11 e).1, f check_fe5095ff7cc8_11.subject) :=
  ⟨recorded_iff check_fe5095ff7cc8_11 e, outcome_independent check_fe5095ff7cc8_11 e f⟩
example : tests check_fe5095ff7cc8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第三十一条（节选）　鼓励社会力量依法创办各类科学技术研究开发机构。
地方行动与政策成效分开记录
-/
def check_fe5095ff7cc8_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会力量依法创办各类科学技术研究开发机构"⟩
theorem rule_fe5095ff7cc8_31 (e : Evidence) (f : String → Fact) :
    ((review check_fe5095ff7cc8_31 e).1 = .recorded ↔
      check_fe5095ff7cc8_31.verbs ≠ [] ∧ e.scope check_fe5095ff7cc8_31.context = .yes ∧
      e.sameSubject check_fe5095ff7cc8_31.subject = .yes ∧
      ∀ v ∈ check_fe5095ff7cc8_31.verbs, e.measure v check_fe5095ff7cc8_31.subject = .yes) ∧
    review check_fe5095ff7cc8_31 {e with outcome := f} = ((review check_fe5095ff7cc8_31 e).1, f check_fe5095ff7cc8_31.subject) :=
  ⟨recorded_iff check_fe5095ff7cc8_31 e, outcome_independent check_fe5095ff7cc8_31 e f⟩
example : tests check_fe5095ff7cc8_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第三十七条（节选）　鼓励科学技术研究开发机构、高等学校人员以项目合作等方式在新型研发机构兼职开展技术研发和服务，按双方签订的合同约定获得薪酬。
地方行动与政策成效分开记录
-/
def check_fe5095ff7cc8_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "科学技术研究开发机构、高等学校人员以项目合作等方式在新型研发机构兼职开展技术研发和服务，按双方签订的合同约定获得薪酬"⟩
theorem rule_fe5095ff7cc8_37 (e : Evidence) (f : String → Fact) :
    ((review check_fe5095ff7cc8_37 e).1 = .recorded ↔
      check_fe5095ff7cc8_37.verbs ≠ [] ∧ e.scope check_fe5095ff7cc8_37.context = .yes ∧
      e.sameSubject check_fe5095ff7cc8_37.subject = .yes ∧
      ∀ v ∈ check_fe5095ff7cc8_37.verbs, e.measure v check_fe5095ff7cc8_37.subject = .yes) ∧
    review check_fe5095ff7cc8_37 {e with outcome := f} = ((review check_fe5095ff7cc8_37 e).1, f check_fe5095ff7cc8_37.subject) :=
  ⟨recorded_iff check_fe5095ff7cc8_37 e, outcome_independent check_fe5095ff7cc8_37 e f⟩
example : tests check_fe5095ff7cc8_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第二十一条（节选）　加大对芝罘岛自然损坏的生态环境修复治理的投入力度，将修复治理资金纳入年度预算，鼓励通过多种方式筹集生态保护资金。
地方行动与政策成效分开记录
-/
def check_80597f13aeed_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "对芝罘岛自然损坏的生态环境修复治理的投入力度，将修复治理资金纳入年度预算，鼓励通过多种方式筹集生态保护资金"⟩
theorem rule_80597f13aeed_21 (e : Evidence) (f : String → Fact) :
    ((review check_80597f13aeed_21 e).1 = .recorded ↔
      check_80597f13aeed_21.verbs ≠ [] ∧ e.scope check_80597f13aeed_21.context = .yes ∧
      e.sameSubject check_80597f13aeed_21.subject = .yes ∧
      ∀ v ∈ check_80597f13aeed_21.verbs, e.measure v check_80597f13aeed_21.subject = .yes) ∧
    review check_80597f13aeed_21 {e with outcome := f} = ((review check_80597f13aeed_21 e).1, f check_80597f13aeed_21.subject) :=
  ⟨recorded_iff check_80597f13aeed_21 e, outcome_independent check_80597f13aeed_21 e f⟩
example : tests check_80597f13aeed_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
