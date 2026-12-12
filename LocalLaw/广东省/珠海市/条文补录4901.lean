import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第十五条（节选）　财政部门应当将政府非税收入汇缴结算账户内的资金，按照收入级次和规定的类别定期划解国库或者财政专户，不得拖延、滞压、挪用。
先义务后禁止分句核对
-/
def check_020f70037f84_15 : Rule :=
  ⟨⟨"财政部门", .must, "将政府非税收入汇缴结算账户内的资金，按照收入级次和规定的类别定期划解国库或者财政专户"⟩, ⟨"财政部门", .mustNot, "拖延、滞压、挪用"⟩⟩
theorem rule_020f70037f84_15 (e : Evidence) :
    review check_020f70037f84_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_020f70037f84_15.first = .yes ∧ e.happened true check_020f70037f84_15.first = desired .must) ∧
      (e.applies false check_020f70037f84_15.second = .yes ∧ e.happened false check_020f70037f84_15.second = desired .mustNot) :=
  both_iff check_020f70037f84_15 e
example : tests check_020f70037f84_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第八条（节选）　船舶、设施、码头及港口相关单位应当保持通信畅通，值守规定频道，不得占用遇险呼叫频道进行通话。
先义务后禁止分句核对
-/
def check_3c4dcfe661fa_8 : Rule :=
  ⟨⟨"船舶、设施、码头及港口相关单位", .must, "保持通信畅通，值守规定频道"⟩, ⟨"船舶、设施、码头及港口相关单位", .mustNot, "占用遇险呼叫频道进行通话"⟩⟩
theorem rule_3c4dcfe661fa_8 (e : Evidence) :
    review check_3c4dcfe661fa_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3c4dcfe661fa_8.first = .yes ∧ e.happened true check_3c4dcfe661fa_8.first = desired .must) ∧
      (e.applies false check_3c4dcfe661fa_8.second = .yes ∧ e.happened false check_3c4dcfe661fa_8.second = desired .mustNot) :=
  both_iff check_3c4dcfe661fa_8 e
example : tests check_3c4dcfe661fa_8 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
