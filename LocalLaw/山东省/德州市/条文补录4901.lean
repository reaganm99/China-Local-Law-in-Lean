import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第二十六条（节选）　供热企业应当按照供用热合同约定，连续、稳定供热，不得擅自中断、停止供热或者降低供热质量。
先义务后禁止分句核对
-/
def check_43aa2e61ea56_26 : Rule :=
  ⟨⟨"供热企业", .must, "按照供用热合同约定，连续、稳定供热"⟩, ⟨"供热企业", .mustNot, "擅自中断、停止供热或者降低供热质量"⟩⟩
theorem rule_43aa2e61ea56_26 (e : Evidence) :
    review check_43aa2e61ea56_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_43aa2e61ea56_26.first = .yes ∧ e.happened true check_43aa2e61ea56_26.first = desired .must) ∧
      (e.applies false check_43aa2e61ea56_26.second = .yes ∧ e.happened false check_43aa2e61ea56_26.second = desired .mustNot) :=
  both_iff check_43aa2e61ea56_26 e
example : tests check_43aa2e61ea56_26 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第九条（节选）　养犬人应当依法养犬、文明养犬，不得损害社会公共利益和他人的合法权益。
先义务后禁止分句核对
-/
def check_8d0b85326c95_9 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬、文明养犬"⟩, ⟨"养犬人", .mustNot, "损害社会公共利益和他人的合法权益"⟩⟩
theorem rule_8d0b85326c95_9 (e : Evidence) :
    review check_8d0b85326c95_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8d0b85326c95_9.first = .yes ∧ e.happened true check_8d0b85326c95_9.first = desired .must) ∧
      (e.applies false check_8d0b85326c95_9.second = .yes ∧ e.happened false check_8d0b85326c95_9.second = desired .mustNot) :=
  both_iff check_8d0b85326c95_9 e
example : tests check_8d0b85326c95_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
