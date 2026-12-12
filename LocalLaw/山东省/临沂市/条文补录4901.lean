import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二十七条（节选）　建设单位或者个人应当根据城乡规划主管部门公布的行政许可申请条件和要求提交相关材料，并保证材料的真实性，不得隐瞒真实情况、提供虚假材料或者以其他非法手段申请规划许可。
先义务后禁止分句核对
-/
def check_d85671a16a8c_27 : Rule :=
  ⟨⟨"建设单位或者个人", .must, "根据城乡规划主管部门公布的行政许可申请条件和要求提交相关材料，并保证材料的真实性"⟩, ⟨"建设单位或者个人", .mustNot, "隐瞒真实情况、提供虚假材料或者以其他非法手段申请规划许可"⟩⟩
theorem rule_d85671a16a8c_27 (e : Evidence) :
    review check_d85671a16a8c_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d85671a16a8c_27.first = .yes ∧ e.happened true check_d85671a16a8c_27.first = desired .must) ∧
      (e.applies false check_d85671a16a8c_27.second = .yes ∧ e.happened false check_d85671a16a8c_27.second = desired .mustNot) :=
  both_iff check_d85671a16a8c_27 e
example : tests check_d85671a16a8c_27 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
