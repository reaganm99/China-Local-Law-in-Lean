import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六条（节选）　本市加强与长江三角洲区域相关城市优化营商环境的交流合作，以融入上海大都市圈，接轨南京都市圈、杭州都市圈为重点，推进政务服务标准统一、资质互认、跨域通办，促进市场要素有序自由流动，加强立法、执法、司法合作协同。
地方治理明确措施的记录
-/
def check_6933ba02e798_6 : Rule :=
  ⟨"本市加强与长江三角洲区域相关城市优化营商环境的交流合作，以融入上海大都市圈，接轨南京都市圈、杭州都市圈为重点，", ["推进"], "政务服务标准统一、资质互认、跨域通办"⟩
theorem rule_6933ba02e798_6 (e : Evidence) (f : String → Fact) :
    ((review check_6933ba02e798_6 e).1 = .recorded ↔
      check_6933ba02e798_6.verbs ≠ [] ∧ e.scope check_6933ba02e798_6.context = .yes ∧
      e.sameSubject check_6933ba02e798_6.subject = .yes ∧
      ∀ v ∈ check_6933ba02e798_6.verbs, e.measure v check_6933ba02e798_6.subject = .yes) ∧
    review check_6933ba02e798_6 {e with outcome := f} = ((review check_6933ba02e798_6 e).1, f check_6933ba02e798_6.subject) :=
  ⟨recorded_iff check_6933ba02e798_6 e, outcome_independent check_6933ba02e798_6 e f⟩
example : tests check_6933ba02e798_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第七条（节选）　全面落实市场准入负面清单制度，国家市场准入负面清单之外的领域，经营主体均可依法平等进入。
地方治理明确措施的记录
-/
def check_6933ba02e798_7 : Rule :=
  ⟨"全面", ["落实"], "市场准入负面清单制度"⟩
theorem rule_6933ba02e798_7 (e : Evidence) (f : String → Fact) :
    ((review check_6933ba02e798_7 e).1 = .recorded ↔
      check_6933ba02e798_7.verbs ≠ [] ∧ e.scope check_6933ba02e798_7.context = .yes ∧
      e.sameSubject check_6933ba02e798_7.subject = .yes ∧
      ∀ v ∈ check_6933ba02e798_7.verbs, e.measure v check_6933ba02e798_7.subject = .yes) ∧
    review check_6933ba02e798_7 {e with outcome := f} = ((review check_6933ba02e798_7 e).1, f check_6933ba02e798_7.subject) :=
  ⟨recorded_iff check_6933ba02e798_7 e, outcome_independent check_6933ba02e798_7 e f⟩
example : tests check_6933ba02e798_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第十九条（节选）　发展耐盐经济作物种植和滩涂养殖，培育滩涂农产品品牌，做强滩涂种植养殖产业。
地方治理明确措施的记录
-/
def check_a50627bafb6b_19 : Rule :=
  ⟨"发展耐盐经济作物种植和滩涂养殖，", ["培育"], "滩涂农产品品牌"⟩
theorem rule_a50627bafb6b_19 (e : Evidence) (f : String → Fact) :
    ((review check_a50627bafb6b_19 e).1 = .recorded ↔
      check_a50627bafb6b_19.verbs ≠ [] ∧ e.scope check_a50627bafb6b_19.context = .yes ∧
      e.sameSubject check_a50627bafb6b_19.subject = .yes ∧
      ∀ v ∈ check_a50627bafb6b_19.verbs, e.measure v check_a50627bafb6b_19.subject = .yes) ∧
    review check_a50627bafb6b_19 {e with outcome := f} = ((review check_a50627bafb6b_19 e).1, f check_a50627bafb6b_19.subject) :=
  ⟨recorded_iff check_a50627bafb6b_19 e, outcome_independent check_a50627bafb6b_19 e f⟩
example : tests check_a50627bafb6b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
