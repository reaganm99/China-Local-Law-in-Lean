import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十二条（节选）　鼓励和支持藏医医疗机构、藏药生产企业开展制药工艺技术改进研究、制药装备研发与产业化转化，提升藏药制药技术水平。
同一事项的两项地方行动记录
-/
def check_1ac4fad5f85f_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "藏医医疗机构、藏药生产企业开展制药工艺技术改进研究、制药装备研发与产业化转化，提升藏药制药技术水平"⟩
theorem rule_1ac4fad5f85f_32 (e : Evidence) (f : String → Fact) :
    ((review check_1ac4fad5f85f_32 e).1 = .recorded ↔
      check_1ac4fad5f85f_32.verbs ≠ [] ∧ e.scope check_1ac4fad5f85f_32.context = .yes ∧
      e.sameSubject check_1ac4fad5f85f_32.subject = .yes ∧
      ∀ v ∈ check_1ac4fad5f85f_32.verbs, e.measure v check_1ac4fad5f85f_32.subject = .yes) ∧
    review check_1ac4fad5f85f_32 {e with outcome := f} = ((review check_1ac4fad5f85f_32 e).1, f check_1ac4fad5f85f_32.subject) :=
  ⟨recorded_iff check_1ac4fad5f85f_32 e, outcome_independent check_1ac4fad5f85f_32 e f⟩
example : tests check_1ac4fad5f85f_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十三条（节选）　鼓励和支持建立与国内外动物保护组织、兽医机构、研究机构和政府部门之间的合作联系机制，分享资源、信息和经验，改进救护策略和预防措施，提高救护能力和水平。
同一事项的两项地方行动记录
-/
def check_c31caf11170d_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "建立与国内外动物保护组织、兽医机构、研究机构和政府部门之间的合作联系机制，分享资源、信息和经验，改进救护策略和预防措施，提高救护能力和水平"⟩
theorem rule_c31caf11170d_13 (e : Evidence) (f : String → Fact) :
    ((review check_c31caf11170d_13 e).1 = .recorded ↔
      check_c31caf11170d_13.verbs ≠ [] ∧ e.scope check_c31caf11170d_13.context = .yes ∧
      e.sameSubject check_c31caf11170d_13.subject = .yes ∧
      ∀ v ∈ check_c31caf11170d_13.verbs, e.measure v check_c31caf11170d_13.subject = .yes) ∧
    review check_c31caf11170d_13 {e with outcome := f} = ((review check_c31caf11170d_13 e).1, f check_c31caf11170d_13.subject) :=
  ⟨recorded_iff check_c31caf11170d_13 e, outcome_independent check_c31caf11170d_13 e f⟩
example : tests check_c31caf11170d_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十八条（节选）　鼓励和支持保险机构开展野生动物致害赔偿保险业务。
同一事项的两项地方行动记录
-/
def check_c31caf11170d_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "保险机构开展野生动物致害赔偿保险业务"⟩
theorem rule_c31caf11170d_18 (e : Evidence) (f : String → Fact) :
    ((review check_c31caf11170d_18 e).1 = .recorded ↔
      check_c31caf11170d_18.verbs ≠ [] ∧ e.scope check_c31caf11170d_18.context = .yes ∧
      e.sameSubject check_c31caf11170d_18.subject = .yes ∧
      ∀ v ∈ check_c31caf11170d_18.verbs, e.measure v check_c31caf11170d_18.subject = .yes) ∧
    review check_c31caf11170d_18 {e with outcome := f} = ((review check_c31caf11170d_18 e).1, f check_c31caf11170d_18.subject) :=
  ⟨recorded_iff check_c31caf11170d_18 e, outcome_independent check_c31caf11170d_18 e f⟩
example : tests check_c31caf11170d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
