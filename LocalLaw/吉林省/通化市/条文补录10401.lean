import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第十五条（节选）　支持高等院校、科研院所、企事业单位在本市设立院士工作站、博士后科研流动站和博士后创新实践基地等人才培养平台，符合条件的给予资助。
工作措施与目标分列核对
-/
def check_34d62b761880_15 : Rule :=
  ⟨"", ["支持"], "高等院校、科研院所、企事业单位在本市设立院士工作站、博士后科研流动站和博士后创新实践基地等人才培养平台，符合条件的给予资助"⟩
theorem rule_34d62b761880_15 (e : Evidence) (f : String → Fact) :
    ((review check_34d62b761880_15 e).1 = .recorded ↔
      check_34d62b761880_15.verbs ≠ [] ∧ e.scope check_34d62b761880_15.context = .yes ∧
      e.sameSubject check_34d62b761880_15.subject = .yes ∧
      ∀ v ∈ check_34d62b761880_15.verbs, e.measure v check_34d62b761880_15.subject = .yes) ∧
    review check_34d62b761880_15 {e with outcome := f} = ((review check_34d62b761880_15 e).1, f check_34d62b761880_15.subject) :=
  ⟨recorded_iff check_34d62b761880_15 e, outcome_independent check_34d62b761880_15 e f⟩
example : tests check_34d62b761880_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四条（节选）　市人民代表大会实行民主集中制原则，充分发扬民主，集体行使职权。
工作措施与目标分列核对
-/
def check_cad2e06e1f75_4 : Rule :=
  ⟨"市人民代表大会", ["实行"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_cad2e06e1f75_4 (e : Evidence) (f : String → Fact) :
    ((review check_cad2e06e1f75_4 e).1 = .recorded ↔
      check_cad2e06e1f75_4.verbs ≠ [] ∧ e.scope check_cad2e06e1f75_4.context = .yes ∧
      e.sameSubject check_cad2e06e1f75_4.subject = .yes ∧
      ∀ v ∈ check_cad2e06e1f75_4.verbs, e.measure v check_cad2e06e1f75_4.subject = .yes) ∧
    review check_cad2e06e1f75_4 {e with outcome := f} = ((review check_cad2e06e1f75_4 e).1, f check_cad2e06e1f75_4.subject) :=
  ⟨recorded_iff check_cad2e06e1f75_4 e, outcome_independent check_cad2e06e1f75_4 e f⟩
example : tests check_cad2e06e1f75_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第六条（节选）　市人民政府建立由有关部门和县、区人民政府以及水源周边乡（镇）人民政府组成的水源保护协调机制，协调处理水源保护工作中的重大问题。
工作措施与目标分列核对
-/
def check_b376b9c9558a_6 : Rule :=
  ⟨"市人民政府", ["建立"], "由有关部门和县、区人民政府以及水源周边乡（镇）人民政府组成的水源保护协调机制，协调处理水源保护工作中的重大问题"⟩
theorem rule_b376b9c9558a_6 (e : Evidence) (f : String → Fact) :
    ((review check_b376b9c9558a_6 e).1 = .recorded ↔
      check_b376b9c9558a_6.verbs ≠ [] ∧ e.scope check_b376b9c9558a_6.context = .yes ∧
      e.sameSubject check_b376b9c9558a_6.subject = .yes ∧
      ∀ v ∈ check_b376b9c9558a_6.verbs, e.measure v check_b376b9c9558a_6.subject = .yes) ∧
    review check_b376b9c9558a_6 {e with outcome := f} = ((review check_b376b9c9558a_6 e).1, f check_b376b9c9558a_6.subject) :=
  ⟨recorded_iff check_b376b9c9558a_6 e, outcome_independent check_b376b9c9558a_6 e f⟩
example : tests check_b376b9c9558a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十七条（节选）　市网信部门建立由政府、企业、社会、网民等共同参与的监督评价机制，定期对本市网络虚假信息治理情况进行评估。
工作措施与目标分列核对
-/
def check_c0d975ff62b2_17 : Rule :=
  ⟨"市网信部门", ["建立"], "由政府、企业、社会、网民等共同参与的监督评价机制，定期对本市网络虚假信息治理情况进行评估"⟩
theorem rule_c0d975ff62b2_17 (e : Evidence) (f : String → Fact) :
    ((review check_c0d975ff62b2_17 e).1 = .recorded ↔
      check_c0d975ff62b2_17.verbs ≠ [] ∧ e.scope check_c0d975ff62b2_17.context = .yes ∧
      e.sameSubject check_c0d975ff62b2_17.subject = .yes ∧
      ∀ v ∈ check_c0d975ff62b2_17.verbs, e.measure v check_c0d975ff62b2_17.subject = .yes) ∧
    review check_c0d975ff62b2_17 {e with outcome := f} = ((review check_c0d975ff62b2_17 e).1, f check_c0d975ff62b2_17.subject) :=
  ⟨recorded_iff check_c0d975ff62b2_17 e, outcome_independent check_c0d975ff62b2_17 e f⟩
example : tests check_c0d975ff62b2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
