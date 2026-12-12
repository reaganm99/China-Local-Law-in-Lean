import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第十五条（节选）　公民应当自觉抵御网络谣言和不良信息，维护网络秩序和安全，不得在互联网、手机等媒介上编造、发布和传播虚假、低俗淫秽以及损害他人合法权益的信息。
先义务后禁止分句核对
-/
def check_830dcdfbbb1d_15 : Rule :=
  ⟨⟨"公民", .must, "自觉抵御网络谣言和不良信息，维护网络秩序和安全"⟩, ⟨"公民", .mustNot, "在互联网、手机等媒介上编造、发布和传播虚假、低俗淫秽以及损害他人合法权益的信息"⟩⟩
theorem rule_830dcdfbbb1d_15 (e : Evidence) :
    review check_830dcdfbbb1d_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_830dcdfbbb1d_15.first = .yes ∧ e.happened true check_830dcdfbbb1d_15.first = desired .must) ∧
      (e.applies false check_830dcdfbbb1d_15.second = .yes ∧ e.happened false check_830dcdfbbb1d_15.second = desired .mustNot) :=
  both_iff check_830dcdfbbb1d_15 e
example : tests check_830dcdfbbb1d_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第十九条（节选）　公共客运车辆驾驶员应当文明礼貌对待乘客，保证车况良好、整洁卫生,按照规定线路安全行驶。客运出租车驾驶员应当执行服务标准，按照合理路线或者乘客要求的路线行驶，保证乘客安全。
两项义务分句核对
-/
def check_830dcdfbbb1d_19 : Rule :=
  ⟨⟨"公共客运车辆驾驶员", .must, "文明礼貌对待乘客，保证车况良好、整洁卫生,按照规定线路安全行驶"⟩, ⟨"客运出租车驾驶员", .must, "执行服务标准，按照合理路线或者乘客要求的路线行驶，保证乘客安全"⟩⟩
theorem rule_830dcdfbbb1d_19 (e : Evidence) :
    review check_830dcdfbbb1d_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_830dcdfbbb1d_19.first = .yes ∧ e.happened true check_830dcdfbbb1d_19.first = desired .must) ∧
      (e.applies false check_830dcdfbbb1d_19.second = .yes ∧ e.happened false check_830dcdfbbb1d_19.second = desired .must) :=
  both_iff check_830dcdfbbb1d_19 e
example : tests check_830dcdfbbb1d_19 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
