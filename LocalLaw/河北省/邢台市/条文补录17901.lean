import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第十六条（节选）　根据传统村落不同地段的保护和利用现状，将传统村落保护范围划分为核心保护区和建设控制区，实行分区保护。
制度和政策行动的记录与成效分核
-/
def check_4c5890a747ac_16 : Rule :=
  ⟨"根据传统村落不同地段的保护和利用现状，将传统村落保护范围划分为核心保护区和建设控制区，", ["实行"], "分区保护"⟩
theorem rule_4c5890a747ac_16 (e : Evidence) (f : String → Fact) :
    ((review check_4c5890a747ac_16 e).1 = .recorded ↔
      check_4c5890a747ac_16.verbs ≠ [] ∧ e.scope check_4c5890a747ac_16.context = .yes ∧
      e.sameSubject check_4c5890a747ac_16.subject = .yes ∧
      ∀ v ∈ check_4c5890a747ac_16.verbs, e.measure v check_4c5890a747ac_16.subject = .yes) ∧
    review check_4c5890a747ac_16 {e with outcome := f} = ((review check_4c5890a747ac_16 e).1, f check_4c5890a747ac_16.subject) :=
  ⟨recorded_iff check_4c5890a747ac_16 e, outcome_independent check_4c5890a747ac_16 e f⟩
example : tests check_4c5890a747ac_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第四条（节选）　本市对养犬实行严格管理、禁限结合。
制度和政策行动的记录与成效分核
-/
def check_b4d157941a6c_4 : Rule :=
  ⟨"本市对养犬", ["实行"], "严格管理、禁限结合"⟩
theorem rule_b4d157941a6c_4 (e : Evidence) (f : String → Fact) :
    ((review check_b4d157941a6c_4 e).1 = .recorded ↔
      check_b4d157941a6c_4.verbs ≠ [] ∧ e.scope check_b4d157941a6c_4.context = .yes ∧
      e.sameSubject check_b4d157941a6c_4.subject = .yes ∧
      ∀ v ∈ check_b4d157941a6c_4.verbs, e.measure v check_b4d157941a6c_4.subject = .yes) ∧
    review check_b4d157941a6c_4 {e with outcome := f} = ((review check_b4d157941a6c_4 e).1, f check_b4d157941a6c_4.subject) :=
  ⟨recorded_iff check_b4d157941a6c_4 e, outcome_independent check_b4d157941a6c_4 e f⟩
example : tests check_b4d157941a6c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第九条（节选）　居（村）民委员会、业主委员会、物业服务企业协助相关部门做好养犬管理工作，开展依法养犬、文明养犬的宣传教育，引导督促养犬人遵守养犬行为规范。
制度和政策行动的记录与成效分核
-/
def check_b4d157941a6c_9 : Rule :=
  ⟨"居（村）民委员会、业主委员会、物业服务企业协助相关部门做好养犬管理工作，", ["开展"], "依法养犬、文明养犬的宣传教育，引导督促养犬人遵守养犬行为规范"⟩
theorem rule_b4d157941a6c_9 (e : Evidence) (f : String → Fact) :
    ((review check_b4d157941a6c_9 e).1 = .recorded ↔
      check_b4d157941a6c_9.verbs ≠ [] ∧ e.scope check_b4d157941a6c_9.context = .yes ∧
      e.sameSubject check_b4d157941a6c_9.subject = .yes ∧
      ∀ v ∈ check_b4d157941a6c_9.verbs, e.measure v check_b4d157941a6c_9.subject = .yes) ∧
    review check_b4d157941a6c_9 {e with outcome := f} = ((review check_b4d157941a6c_9 e).1, f check_b4d157941a6c_9.subject) :=
  ⟨recorded_iff check_b4d157941a6c_9 e, outcome_independent check_b4d157941a6c_9 e f⟩
example : tests check_b4d157941a6c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第三条（节选）　城乡生活垃圾处理遵循政府主导、市场运作、城乡统筹、属地监管、全民参与、分类处理的原则，推行村（居）收集、乡（企）转运、县（市）处理、市指导的一体化管理模式，实行减量化、资源化、无害化控制和管理。
制度和政策行动的记录与成效分核
-/
def check_46c7c08395e7_3 : Rule :=
  ⟨"城乡生活垃圾处理", ["遵循"], "政府主导、市场运作、城乡统筹、属地监管、全民参与、分类处理的原则，推行村（居）收集、乡（企）转运、县（市）处理、市指导的一体化管理模式，实行减量化、资源化、无害化控制和管理"⟩
theorem rule_46c7c08395e7_3 (e : Evidence) (f : String → Fact) :
    ((review check_46c7c08395e7_3 e).1 = .recorded ↔
      check_46c7c08395e7_3.verbs ≠ [] ∧ e.scope check_46c7c08395e7_3.context = .yes ∧
      e.sameSubject check_46c7c08395e7_3.subject = .yes ∧
      ∀ v ∈ check_46c7c08395e7_3.verbs, e.measure v check_46c7c08395e7_3.subject = .yes) ∧
    review check_46c7c08395e7_3 {e with outcome := f} = ((review check_46c7c08395e7_3 e).1, f check_46c7c08395e7_3.subject) :=
  ⟨recorded_iff check_46c7c08395e7_3 e, outcome_independent check_46c7c08395e7_3 e f⟩
example : tests check_46c7c08395e7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第十五条（节选）　对产能严重过剩行业、大气重污染企业，实行阶梯排污收费、差别信贷、差别水价、惩罚性电价。
制度和政策行动的记录与成效分核
-/
def check_f05aa59b9a07_15 : Rule :=
  ⟨"对产能严重过剩行业、大气重污染企业，", ["实行"], "阶梯排污收费、差别信贷、差别水价、惩罚性电价"⟩
theorem rule_f05aa59b9a07_15 (e : Evidence) (f : String → Fact) :
    ((review check_f05aa59b9a07_15 e).1 = .recorded ↔
      check_f05aa59b9a07_15.verbs ≠ [] ∧ e.scope check_f05aa59b9a07_15.context = .yes ∧
      e.sameSubject check_f05aa59b9a07_15.subject = .yes ∧
      ∀ v ∈ check_f05aa59b9a07_15.verbs, e.measure v check_f05aa59b9a07_15.subject = .yes) ∧
    review check_f05aa59b9a07_15 {e with outcome := f} = ((review check_f05aa59b9a07_15 e).1, f check_f05aa59b9a07_15.subject) :=
  ⟨recorded_iff check_f05aa59b9a07_15 e, outcome_independent check_f05aa59b9a07_15 e f⟩
example : tests check_f05aa59b9a07_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第九条（节选）　倡导绿色低碳出行，非机动车和行人不闯红灯，不逆向行驶，不翻越道路隔离设施；
制度和政策行动的记录与成效分核
-/
def check_21bfd8a7fbb4_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["倡导"], "绿色低碳出行，非机动车和行人不闯红灯，不逆向行驶，不翻越道路隔离设施"⟩
theorem rule_21bfd8a7fbb4_9 (e : Evidence) (f : String → Fact) :
    ((review check_21bfd8a7fbb4_9 e).1 = .recorded ↔
      check_21bfd8a7fbb4_9.verbs ≠ [] ∧ e.scope check_21bfd8a7fbb4_9.context = .yes ∧
      e.sameSubject check_21bfd8a7fbb4_9.subject = .yes ∧
      ∀ v ∈ check_21bfd8a7fbb4_9.verbs, e.measure v check_21bfd8a7fbb4_9.subject = .yes) ∧
    review check_21bfd8a7fbb4_9 {e with outcome := f} = ((review check_21bfd8a7fbb4_9 e).1, f check_21bfd8a7fbb4_9.subject) :=
  ⟨recorded_iff check_21bfd8a7fbb4_9 e, outcome_independent check_21bfd8a7fbb4_9 e f⟩
example : tests check_21bfd8a7fbb4_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
