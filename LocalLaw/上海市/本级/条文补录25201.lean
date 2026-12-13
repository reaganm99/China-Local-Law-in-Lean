import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十四条（节选）　自贸试验区建立健全试点措施的风险评估预警制度，加大开放型经济风险压力测试力度，设置预警指标，运用人工智能、大数据等技术对试点措施开展隐患识别、动态监测、定期评估，根据风险等级采取优化调整、暂缓实施或者终止退出等处置措施。
制度建立健全的事项与责任范围
-/
def check_61edc11408c6_64 : Rule :=
  ⟨"自贸试验区", ["建立健全"], "试点措施的风险评估预警制度"⟩
theorem rule_61edc11408c6_64 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_64 e).1 = .recorded ↔
      check_61edc11408c6_64.verbs ≠ [] ∧ e.scope check_61edc11408c6_64.context = .yes ∧
      e.sameSubject check_61edc11408c6_64.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_64.verbs, e.measure v check_61edc11408c6_64.subject = .yes) ∧
    review check_61edc11408c6_64 {e with outcome := f} = ((review check_61edc11408c6_64 e).1, f check_61edc11408c6_64.subject) :=
  ⟨recorded_iff check_61edc11408c6_64 e, outcome_independent check_61edc11408c6_64 e f⟩
example : tests check_61edc11408c6_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
