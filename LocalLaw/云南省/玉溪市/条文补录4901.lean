import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三十五条（节选）　国家机关、企事业单位、基层群众性自治组织和社会组织应当利用革命遗址开展爱国主义教育和革命传统教育。各类学校和干部培训机构应当有计划地将革命遗址及其所承载的革命历史、革命精神和爱国主义精神融入教育教学，开展研学教育实践活动。
两项义务分句核对
-/
def check_5db6512e4cd0_35 : Rule :=
  ⟨⟨"国家机关、企事业单位、基层群众性自治组织和社会组织", .must, "利用革命遗址开展爱国主义教育和革命传统教育"⟩, ⟨"各类学校和干部培训机构", .must, "有计划地将革命遗址及其所承载的革命历史、革命精神和爱国主义精神融入教育教学，开展研学教育实践活动"⟩⟩
theorem rule_5db6512e4cd0_35 (e : Evidence) :
    review check_5db6512e4cd0_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5db6512e4cd0_35.first = .yes ∧ e.happened true check_5db6512e4cd0_35.first = desired .must) ∧
      (e.applies false check_5db6512e4cd0_35.second = .yes ∧ e.happened false check_5db6512e4cd0_35.second = desired .must) :=
  both_iff check_5db6512e4cd0_35 e
example : tests check_5db6512e4cd0_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
