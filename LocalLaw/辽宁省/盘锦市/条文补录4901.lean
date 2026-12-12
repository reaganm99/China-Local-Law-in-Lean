import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五十四条（节选）　城乡容貌和环境卫生执法人员应当依法履行职责，公正文明执法，不得损害公民、法人或者其他组织的合法权益；
先义务后禁止分句核对
-/
def check_7431e7d7edf4_54 : Rule :=
  ⟨⟨"城乡容貌和环境卫生执法人员", .must, "依法履行职责，公正文明执法"⟩, ⟨"城乡容貌和环境卫生执法人员", .mustNot, "损害公民、法人或者其他组织的合法权益"⟩⟩
theorem rule_7431e7d7edf4_54 (e : Evidence) :
    review check_7431e7d7edf4_54 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7431e7d7edf4_54.first = .yes ∧ e.happened true check_7431e7d7edf4_54.first = desired .must) ∧
      (e.applies false check_7431e7d7edf4_54.second = .yes ∧ e.happened false check_7431e7d7edf4_54.second = desired .mustNot) :=
  both_iff check_7431e7d7edf4_54 e
example : tests check_7431e7d7edf4_54 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
