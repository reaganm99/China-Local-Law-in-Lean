import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第四十八条（节选）　村民委员会、农村集体经济组织等应当在乡镇党委和村党组织的领导下，实行民主选举、民主协商、民主决策、民主管理、民主监督，发展农村集体经济，维护农民合法权益，健全村务、财务公开制度和监督机制，接受村民监督。
并列措施记录核对
-/
def check_5137605e8517_48 : Rule :=
  ⟨"村民委员会、农村集体经济组织等应当在乡镇党委和村党组织的领导下，实行民主选举、民主协商、民主决策、民主管理、民主监督，发展农村集体经济，维护农民合法权益，健全村务、财务公开制度和监督机制，接受村民监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_5137605e8517_48 (e : Evidence) :
    review check_5137605e8517_48 e = .recorded ↔ e.scope check_5137605e8517_48.passage = .yes ∧ e.sameCase = .yes ∧
      check_5137605e8517_48.items ≠ [] ∧ (∀ x ∈ check_5137605e8517_48.items, e.item x = .yes) ∧
      relationFact check_5137605e8517_48 e = .yes :=
  recorded_iff check_5137605e8517_48 e
example : tests check_5137605e8517_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三条（节选）　农村公路发展实行政府主导、社会参与、分级负责、分类管理，遵循统筹规划、因地制宜、合理布局、确保质量、安全适用、绿色发展、建管养运并重的原则。
原则的逐项及关联记录
-/
def check_d1053381eeca_3 : Rule :=
  ⟨"农村公路发展实行政府主导、社会参与、分级负责、分类管理，遵循统筹规划、因地制宜、合理布局、确保质量、安全适用、绿色发展、建管养运并重的原则。", ["统筹规划", "因地制宜", "合理布局", "确保质量", "安全适用", "绿色发展", "建管养运并重"], .link⟩
theorem rule_d1053381eeca_3 (e : Evidence) :
    review check_d1053381eeca_3 e = .recorded ↔ e.scope check_d1053381eeca_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_d1053381eeca_3.items ≠ [] ∧ (∀ x ∈ check_d1053381eeca_3.items, e.item x = .yes) ∧
      relationFact check_d1053381eeca_3 e = .yes :=
  recorded_iff check_d1053381eeca_3 e
example : tests check_d1053381eeca_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第二条（节选）　村民委员会是村民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_390bd60ff713_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_390bd60ff713_2 (e : Evidence) :
    review check_390bd60ff713_2 e = .recorded ↔ e.scope check_390bd60ff713_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_390bd60ff713_2.items ≠ [] ∧ (∀ x ∈ check_390bd60ff713_2.items, e.item x = .yes) ∧
      relationFact check_390bd60ff713_2 e = .yes :=
  recorded_iff check_390bd60ff713_2 e
example : tests check_390bd60ff713_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第三条（节选）　铁路安全管理坚持安全第一、预防为主、综合治理的方针，实行行业监管与属地管理相结合，建立健全政府统筹、路地协作、区域协同、社会共治的工作机制。
并列工作原则逐项记录
-/
def check_3dd2126df802_3 : Rule :=
  ⟨"铁路安全管理坚持安全第一、预防为主、综合治理的方针，实行行业监管与属地管理相结合，建立健全政府统筹、路地协作、区域协同、社会共治的工作机制。", ["安全第一", "预防为主", "综合治理"], .plain⟩
theorem rule_3dd2126df802_3 (e : Evidence) :
    review check_3dd2126df802_3 e = .recorded ↔ e.scope check_3dd2126df802_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_3dd2126df802_3.items ≠ [] ∧ (∀ x ∈ check_3dd2126df802_3.items, e.item x = .yes) ∧
      relationFact check_3dd2126df802_3 e = .yes :=
  recorded_iff check_3dd2126df802_3 e
example : tests check_3dd2126df802_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
