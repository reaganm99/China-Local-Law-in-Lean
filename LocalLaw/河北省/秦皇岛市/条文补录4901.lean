import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第五条（节选）　县、区人民政府海水浴场主管部门应当与经营单位相分离。海水浴场经营单位应当产权明晰、权责明确。
两项义务分句核对
-/
def check_89e5066661fc_5 : Rule :=
  ⟨⟨"县、区人民政府海水浴场主管部门", .must, "与经营单位相分离"⟩, ⟨"海水浴场经营单位", .must, "产权明晰、权责明确"⟩⟩
theorem rule_89e5066661fc_5 (e : Evidence) :
    review check_89e5066661fc_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_89e5066661fc_5.first = .yes ∧ e.happened true check_89e5066661fc_5.first = desired .must) ∧
      (e.applies false check_89e5066661fc_5.second = .yes ∧ e.happened false check_89e5066661fc_5.second = desired .must) :=
  both_iff check_89e5066661fc_5 e
example : tests check_89e5066661fc_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
