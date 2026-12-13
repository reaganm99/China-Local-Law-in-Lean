import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第二十九条（节选）　持续推进串园连山工程，严格保护城市绿心、绿楔等生态本底与自然景观，有序开展山景公园、城市公园、生态绿道建设。
地方行动与政策成效分开记录
-/
def check_6fdaed2cfb66_29 : Rule :=
  ⟨"持续", ["推进"], "串园连山工程，严格保护城市绿心、绿楔等生态本底与自然景观，有序开展山景公园、城市公园、生态绿道建设"⟩
theorem rule_6fdaed2cfb66_29 (e : Evidence) (f : String → Fact) :
    ((review check_6fdaed2cfb66_29 e).1 = .recorded ↔
      check_6fdaed2cfb66_29.verbs ≠ [] ∧ e.scope check_6fdaed2cfb66_29.context = .yes ∧
      e.sameSubject check_6fdaed2cfb66_29.subject = .yes ∧
      ∀ v ∈ check_6fdaed2cfb66_29.verbs, e.measure v check_6fdaed2cfb66_29.subject = .yes) ∧
    review check_6fdaed2cfb66_29 {e with outcome := f} = ((review check_6fdaed2cfb66_29 e).1, f check_6fdaed2cfb66_29.subject) :=
  ⟨recorded_iff check_6fdaed2cfb66_29 e, outcome_independent check_6fdaed2cfb66_29 e f⟩
example : tests check_6fdaed2cfb66_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
