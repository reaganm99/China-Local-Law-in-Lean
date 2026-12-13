import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第八十六条（节选）　街道办事处履行乡村振兴促进相关职责，适用本条例关于乡镇人民政府的规定。
专门事项的工作原则与地方行动
-/
def check_0abd633ae6c7_86 : Rule :=
  ⟨"街道办事处", ["履行"], "乡村振兴促进相关职责，适用本条例关于乡镇人民政府的规定"⟩
theorem rule_0abd633ae6c7_86 (e : Evidence) (f : String → Fact) :
    ((review check_0abd633ae6c7_86 e).1 = .recorded ↔
      check_0abd633ae6c7_86.verbs ≠ [] ∧ e.scope check_0abd633ae6c7_86.context = .yes ∧
      e.sameSubject check_0abd633ae6c7_86.subject = .yes ∧
      ∀ v ∈ check_0abd633ae6c7_86.verbs, e.measure v check_0abd633ae6c7_86.subject = .yes) ∧
    review check_0abd633ae6c7_86 {e with outcome := f} = ((review check_0abd633ae6c7_86 e).1, f check_0abd633ae6c7_86.subject) :=
  ⟨recorded_iff check_0abd633ae6c7_86 e, outcome_independent check_0abd633ae6c7_86 e f⟩
example : tests check_0abd633ae6c7_86 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二条（节选）　代表建议、批评和意见工作坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题，既重视办理结果也重视办理过程，做到内容高质量、办理高质量。
专门事项的工作原则与地方行动
-/
def check_0dc394c97bb9_2 : Rule :=
  ⟨"代表建议、批评和意见工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，着力推动解决人民最关心最直接最现实的利益问题，既重视办理结果也重视办理过程，做到内容高质量、办理高质量"⟩
theorem rule_0dc394c97bb9_2 (e : Evidence) (f : String → Fact) :
    ((review check_0dc394c97bb9_2 e).1 = .recorded ↔
      check_0dc394c97bb9_2.verbs ≠ [] ∧ e.scope check_0dc394c97bb9_2.context = .yes ∧
      e.sameSubject check_0dc394c97bb9_2.subject = .yes ∧
      ∀ v ∈ check_0dc394c97bb9_2.verbs, e.measure v check_0dc394c97bb9_2.subject = .yes) ∧
    review check_0dc394c97bb9_2 {e with outcome := f} = ((review check_0dc394c97bb9_2 e).1, f check_0dc394c97bb9_2.subject) :=
  ⟨recorded_iff check_0dc394c97bb9_2 e, outcome_independent check_0dc394c97bb9_2 e f⟩
example : tests check_0dc394c97bb9_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第五条（节选）　常委会审议议案和有关报告、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
专门事项的工作原则与地方行动
-/
def check_20a0ab9dc7a3_5 : Rule :=
  ⟨"常委会", ["审议"], "议案和有关报告、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权"⟩
theorem rule_20a0ab9dc7a3_5 (e : Evidence) (f : String → Fact) :
    ((review check_20a0ab9dc7a3_5 e).1 = .recorded ↔
      check_20a0ab9dc7a3_5.verbs ≠ [] ∧ e.scope check_20a0ab9dc7a3_5.context = .yes ∧
      e.sameSubject check_20a0ab9dc7a3_5.subject = .yes ∧
      ∀ v ∈ check_20a0ab9dc7a3_5.verbs, e.measure v check_20a0ab9dc7a3_5.subject = .yes) ∧
    review check_20a0ab9dc7a3_5 {e with outcome := f} = ((review check_20a0ab9dc7a3_5 e).1, f check_20a0ab9dc7a3_5.subject) :=
  ⟨recorded_iff check_20a0ab9dc7a3_5 e, outcome_independent check_20a0ab9dc7a3_5 e f⟩
example : tests check_20a0ab9dc7a3_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十一条（节选）　业主大会自首次业主大会会议审议通过管理规约和业主大会议事规则之日起成立。
专门事项的工作原则与地方行动
-/
def check_d2c63f5fc350_11 : Rule :=
  ⟨"业主大会自首次业主大会会议", ["审议"], "通过管理规约和业主大会议事规则之日起成立"⟩
theorem rule_d2c63f5fc350_11 (e : Evidence) (f : String → Fact) :
    ((review check_d2c63f5fc350_11 e).1 = .recorded ↔
      check_d2c63f5fc350_11.verbs ≠ [] ∧ e.scope check_d2c63f5fc350_11.context = .yes ∧
      e.sameSubject check_d2c63f5fc350_11.subject = .yes ∧
      ∀ v ∈ check_d2c63f5fc350_11.verbs, e.measure v check_d2c63f5fc350_11.subject = .yes) ∧
    review check_d2c63f5fc350_11 {e with outcome := f} = ((review check_d2c63f5fc350_11 e).1, f check_d2c63f5fc350_11.subject) :=
  ⟨recorded_iff check_d2c63f5fc350_11 e, outcome_independent check_d2c63f5fc350_11 e f⟩
example : tests check_d2c63f5fc350_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
