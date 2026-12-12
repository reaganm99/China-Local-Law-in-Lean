import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第九条（节选）　任何单位和个人应当自觉维护城市市容和环境卫生、爱护环境卫生设施，尊重市容和环境卫生工作人员的劳动，不得妨碍、阻挠市容和环境卫生工作人员履行职责。
先义务后禁止分句核对
-/
def check_70b5883bd33c_9 : Rule :=
  ⟨⟨"任何单位和个人", .must, "自觉维护城市市容和环境卫生、爱护环境卫生设施，尊重市容和环境卫生工作人员的劳动"⟩, ⟨"任何单位和个人", .mustNot, "妨碍、阻挠市容和环境卫生工作人员履行职责"⟩⟩
theorem rule_70b5883bd33c_9 (e : Evidence) :
    review check_70b5883bd33c_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_70b5883bd33c_9.first = .yes ∧ e.happened true check_70b5883bd33c_9.first = desired .must) ∧
      (e.applies false check_70b5883bd33c_9.second = .yes ∧ e.happened false check_70b5883bd33c_9.second = desired .mustNot) :=
  both_iff check_70b5883bd33c_9 e
example : tests check_70b5883bd33c_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
