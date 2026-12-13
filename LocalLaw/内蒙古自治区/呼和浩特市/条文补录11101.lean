import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第四条（节选）　本市养犬管理实行政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。
原则的逐项及关联记录
-/
def check_56534298c201_4 : Rule :=
  ⟨"本市养犬管理实行政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。", ["政府监管", "养犬人自律", "基层组织参与和社会公众监督相结合"], .link⟩
theorem rule_56534298c201_4 (e : Evidence) :
    review check_56534298c201_4 e = .recorded ↔ e.scope check_56534298c201_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_56534298c201_4.items ≠ [] ∧ (∀ x ∈ check_56534298c201_4.items, e.item x = .yes) ∧
      relationFact check_56534298c201_4 e = .yes :=
  recorded_iff check_56534298c201_4 e
example : tests check_56534298c201_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第五条（节选）　城市排水实行统一规划、配套建设和建设、养护、管理并重的原则。
原则的逐项及关联记录
-/
def check_8b736f9ce5ff_5 : Rule :=
  ⟨"城市排水实行统一规划、配套建设和建设、养护、管理并重的原则。", ["统一规划", "配套建设和建设", "养护", "管理并重"], .link⟩
theorem rule_8b736f9ce5ff_5 (e : Evidence) :
    review check_8b736f9ce5ff_5 e = .recorded ↔ e.scope check_8b736f9ce5ff_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_8b736f9ce5ff_5.items ≠ [] ∧ (∀ x ∈ check_8b736f9ce5ff_5.items, e.item x = .yes) ∧
      relationFact check_8b736f9ce5ff_5 e = .yes :=
  recorded_iff check_8b736f9ce5ff_5 e
example : tests check_8b736f9ce5ff_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第四条（节选）　城市道路设施的建设和管理实行统一规划、合理布局、配套建设、分级分部门分单位管理相结合的原则。
原则的逐项及关联记录
-/
def check_096d2dc21377_4 : Rule :=
  ⟨"城市道路设施的建设和管理实行统一规划、合理布局、配套建设、分级分部门分单位管理相结合的原则。", ["统一规划", "合理布局", "配套建设", "分级分部门分单位管理相结合"], .link⟩
theorem rule_096d2dc21377_4 (e : Evidence) :
    review check_096d2dc21377_4 e = .recorded ↔ e.scope check_096d2dc21377_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_096d2dc21377_4.items ≠ [] ∧ (∀ x ∈ check_096d2dc21377_4.items, e.item x = .yes) ∧
      relationFact check_096d2dc21377_4 e = .yes :=
  recorded_iff check_096d2dc21377_4 e
example : tests check_096d2dc21377_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第十条（节选）　村庄、集镇规划区内的住宅建设要实行统一规划、配套建设的方针。
并列工作原则逐项记录
-/
def check_5da3b8f500b4_10 : Rule :=
  ⟨"村庄、集镇规划区内的住宅建设要实行统一规划、配套建设的方针。", ["统一规划", "配套建设"], .plain⟩
theorem rule_5da3b8f500b4_10 (e : Evidence) :
    review check_5da3b8f500b4_10 e = .recorded ↔ e.scope check_5da3b8f500b4_10.passage = .yes ∧ e.sameCase = .yes ∧
      check_5da3b8f500b4_10.items ≠ [] ∧ (∀ x ∈ check_5da3b8f500b4_10.items, e.item x = .yes) ∧
      relationFact check_5da3b8f500b4_10 e = .yes :=
  recorded_iff check_5da3b8f500b4_10 e
example : tests check_5da3b8f500b4_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第十一条（节选）　水土流失的预防坚持保护优先、预防为主的方针。
并列工作原则逐项记录
-/
def check_15edd20c3e19_11 : Rule :=
  ⟨"水土流失的预防坚持保护优先、预防为主的方针。", ["保护优先", "预防为主"], .plain⟩
theorem rule_15edd20c3e19_11 (e : Evidence) :
    review check_15edd20c3e19_11 e = .recorded ↔ e.scope check_15edd20c3e19_11.passage = .yes ∧ e.sameCase = .yes ∧
      check_15edd20c3e19_11.items ≠ [] ∧ (∀ x ∈ check_15edd20c3e19_11.items, e.item x = .yes) ∧
      relationFact check_15edd20c3e19_11 e = .yes :=
  recorded_iff check_15edd20c3e19_11 e
example : tests check_15edd20c3e19_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
