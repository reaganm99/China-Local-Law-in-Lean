import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第六条（节选）　养犬人应当依法规范养犬、文明科学养犬，不得损害国家利益、社会公共利益或者他人的合法权益。
先义务后禁止分句核对
-/
def check_30107d6f4044_6 : Rule :=
  ⟨⟨"养犬人", .must, "依法规范养犬、文明科学养犬"⟩, ⟨"养犬人", .mustNot, "损害国家利益、社会公共利益或者他人的合法权益"⟩⟩
theorem rule_30107d6f4044_6 (e : Evidence) :
    review check_30107d6f4044_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_30107d6f4044_6.first = .yes ∧ e.happened true check_30107d6f4044_6.first = desired .must) ∧
      (e.applies false check_30107d6f4044_6.second = .yes ∧ e.happened false check_30107d6f4044_6.second = desired .mustNot) :=
  both_iff check_30107d6f4044_6 e
example : tests check_30107d6f4044_6 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十五条（节选）　施工图审查机构应当按照海绵城市建设技术标准和规范对海绵城市设计专篇进行审查，审查不合格的，不得出具施工图审查合格书。
先义务后禁止分句核对
-/
def check_472b7fc01d59_15 : Rule :=
  ⟨⟨"施工图审查机构", .must, "按照海绵城市建设技术标准和规范对海绵城市设计专篇进行审查，审查不合格的"⟩, ⟨"施工图审查机构", .mustNot, "出具施工图审查合格书"⟩⟩
theorem rule_472b7fc01d59_15 (e : Evidence) :
    review check_472b7fc01d59_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_472b7fc01d59_15.first = .yes ∧ e.happened true check_472b7fc01d59_15.first = desired .must) ∧
      (e.applies false check_472b7fc01d59_15.second = .yes ∧ e.happened false check_472b7fc01d59_15.second = desired .mustNot) :=
  both_iff check_472b7fc01d59_15 e
example : tests check_472b7fc01d59_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
