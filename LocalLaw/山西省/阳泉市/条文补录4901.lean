import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第十八条（节选）　热源企业应当与供热企业签订热源供应合同，按照供热需求供应热量，不得以电量指标限制热电联产机组对外供热。
先义务后禁止分句核对
-/
def check_574e8e95fe28_18 : Rule :=
  ⟨⟨"热源企业", .must, "与供热企业签订热源供应合同，按照供热需求供应热量"⟩, ⟨"热源企业", .mustNot, "以电量指标限制热电联产机组对外供热"⟩⟩
theorem rule_574e8e95fe28_18 (e : Evidence) :
    review check_574e8e95fe28_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_574e8e95fe28_18.first = .yes ∧ e.happened true check_574e8e95fe28_18.first = desired .must) ∧
      (e.applies false check_574e8e95fe28_18.second = .yes ∧ e.happened false check_574e8e95fe28_18.second = desired .mustNot) :=
  both_iff check_574e8e95fe28_18 e
example : tests check_574e8e95fe28_18 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
