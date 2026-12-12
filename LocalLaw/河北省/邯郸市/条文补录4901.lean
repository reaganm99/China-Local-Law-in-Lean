import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第十二条（节选）　市人民代表大会常务委员会法制工作委员会应当在本届常务委员会任期届满的三个月前，启动下一届立法规划草案项目征集工作。市人民代表大会常务委员会法制工作委员会应当在每年第四季度对各方面提出的立法建议项目进行综合研究，启动下一年度立法计划草案拟订工作。
两项义务分句核对
-/
def check_578ea3df8164_12 : Rule :=
  ⟨⟨"市人民代表大会常务委员会法制工作委员会", .must, "在本届常务委员会任期届满的三个月前，启动下一届立法规划草案项目征集工作"⟩, ⟨"市人民代表大会常务委员会法制工作委员会", .must, "在每年第四季度对各方面提出的立法建议项目进行综合研究，启动下一年度立法计划草案拟订工作"⟩⟩
theorem rule_578ea3df8164_12 (e : Evidence) :
    review check_578ea3df8164_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_578ea3df8164_12.first = .yes ∧ e.happened true check_578ea3df8164_12.first = desired .must) ∧
      (e.applies false check_578ea3df8164_12.second = .yes ∧ e.happened false check_578ea3df8164_12.second = desired .must) :=
  both_iff check_578ea3df8164_12 e
example : tests check_578ea3df8164_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
