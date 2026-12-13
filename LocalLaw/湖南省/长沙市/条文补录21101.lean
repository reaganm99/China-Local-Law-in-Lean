import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第七条（节选）　城市供水工程建设在政府主导的前提下可实行投资主体多元化，鼓励采用多种融资方式发展供水事业。
鼓励和支持措施的记录
-/
def check_d905177eea96_7 : Rule :=
  ⟨"城市供水工程建设在政府主导的前提下可实行投资主体多元化，", ["鼓励"], "采用多种融资方式发展供水事业"⟩
theorem rule_d905177eea96_7 (e : Evidence) (f : String → Fact) :
    ((review check_d905177eea96_7 e).1 = .recorded ↔
      check_d905177eea96_7.verbs ≠ [] ∧ e.scope check_d905177eea96_7.context = .yes ∧
      e.sameSubject check_d905177eea96_7.subject = .yes ∧
      ∀ v ∈ check_d905177eea96_7.verbs, e.measure v check_d905177eea96_7.subject = .yes) ∧
    review check_d905177eea96_7 {e with outcome := f} = ((review check_d905177eea96_7 e).1, f check_d905177eea96_7.subject) :=
  ⟨recorded_iff check_d905177eea96_7 e, outcome_independent check_d905177eea96_7 e f⟩
example : tests check_d905177eea96_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
