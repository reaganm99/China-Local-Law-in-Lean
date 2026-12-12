import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第十二条（节选）　报刊、广播电视、网络等新闻媒体应当开设健康教育专题专栏，开展健康知识公益宣传。车站、商场、广场、公园等公共场所应当开展健康教育和健康促进知识宣传。
两项义务分句核对
-/
def check_4811a425e0f0_12 : Rule :=
  ⟨⟨"报刊、广播电视、网络等新闻媒体", .must, "开设健康教育专题专栏，开展健康知识公益宣传"⟩, ⟨"车站、商场、广场、公园等公共场所", .must, "开展健康教育和健康促进知识宣传"⟩⟩
theorem rule_4811a425e0f0_12 (e : Evidence) :
    review check_4811a425e0f0_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4811a425e0f0_12.first = .yes ∧ e.happened true check_4811a425e0f0_12.first = desired .must) ∧
      (e.applies false check_4811a425e0f0_12.second = .yes ∧ e.happened false check_4811a425e0f0_12.second = desired .must) :=
  both_iff check_4811a425e0f0_12 e
example : tests check_4811a425e0f0_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
