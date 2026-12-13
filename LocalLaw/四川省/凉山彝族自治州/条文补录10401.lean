import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第九条（节选）　自治州和县（市）宣传、网信、文化广电和旅游等部门，组织协调广播、电视、报刊等新闻媒体和网络新媒体，设置专题、专栏，制作有地方特色的艾滋病防治宣传节目和视听宣传材料，定期开展公益宣传。
工作措施与目标分列核对
-/
def check_24060305691a_9 : Rule :=
  ⟨"自治州和县（市）宣传、网信、文化广电和旅游等部门，", ["组织"], "协调广播、电视、报刊等新闻媒体和网络新媒体，设置专题、专栏，制作有地方特色的艾滋病防治宣传节目和视听宣传材料，定期开展公益宣传"⟩
theorem rule_24060305691a_9 (e : Evidence) (f : String → Fact) :
    ((review check_24060305691a_9 e).1 = .recorded ↔
      check_24060305691a_9.verbs ≠ [] ∧ e.scope check_24060305691a_9.context = .yes ∧
      e.sameSubject check_24060305691a_9.subject = .yes ∧
      ∀ v ∈ check_24060305691a_9.verbs, e.measure v check_24060305691a_9.subject = .yes) ∧
    review check_24060305691a_9 {e with outcome := f} = ((review check_24060305691a_9 e).1, f check_24060305691a_9.subject) :=
  ⟨recorded_iff check_24060305691a_9 e, outcome_independent check_24060305691a_9 e f⟩
example : tests check_24060305691a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
