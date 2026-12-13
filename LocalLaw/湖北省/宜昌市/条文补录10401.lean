import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第二十九条（节选）　本市建立宜昌楷模、宜昌好人、最美人物等先进模范人物的评选发布、表彰奖励、帮扶礼遇等工作机制，宣传好人好事，弘扬社会新风。
工作措施与目标分列核对
-/
def check_ac409b269bea_29 : Rule :=
  ⟨"本市", ["建立"], "宜昌楷模、宜昌好人、最美人物等先进模范人物的评选发布、表彰奖励、帮扶礼遇等工作机制，宣传好人好事，弘扬社会新风"⟩
theorem rule_ac409b269bea_29 (e : Evidence) (f : String → Fact) :
    ((review check_ac409b269bea_29 e).1 = .recorded ↔
      check_ac409b269bea_29.verbs ≠ [] ∧ e.scope check_ac409b269bea_29.context = .yes ∧
      e.sameSubject check_ac409b269bea_29.subject = .yes ∧
      ∀ v ∈ check_ac409b269bea_29.verbs, e.measure v check_ac409b269bea_29.subject = .yes) ∧
    review check_ac409b269bea_29 {e with outcome := f} = ((review check_ac409b269bea_29 e).1, f check_ac409b269bea_29.subject) :=
  ⟨recorded_iff check_ac409b269bea_29 e, outcome_independent check_ac409b269bea_29 e f⟩
example : tests check_ac409b269bea_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
