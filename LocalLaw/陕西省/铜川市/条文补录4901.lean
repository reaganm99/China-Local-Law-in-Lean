import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第十三条（节选）　公民应当文明乘坐公共交通工具，有序等候，先下后上，不携带散发异味、刺激性气味的物品，主动为老、弱、病、残、孕等乘客让座，不得嬉戏打闹。
先义务后禁止分句核对
-/
def check_f20c5e627f87_13 : Rule :=
  ⟨⟨"公民", .must, "文明乘坐公共交通工具，有序等候，先下后上，不携带散发异味、刺激性气味的物品，主动为老、弱、病、残、孕等乘客让座"⟩, ⟨"公民", .mustNot, "嬉戏打闹"⟩⟩
theorem rule_f20c5e627f87_13 (e : Evidence) :
    review check_f20c5e627f87_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f20c5e627f87_13.first = .yes ∧ e.happened true check_f20c5e627f87_13.first = desired .must) ∧
      (e.applies false check_f20c5e627f87_13.second = .yes ∧ e.happened false check_f20c5e627f87_13.second = desired .mustNot) :=
  both_iff check_f20c5e627f87_13 e
example : tests check_f20c5e627f87_13 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第十九条（节选）　公民应当文明乘用电梯，爱护电梯设备以及相关标识物，有序乘用，按需点按电梯按钮，自觉维护电梯厢内的环境卫生，不得在电梯厢内蹦跳、打闹、推挤。
先义务后禁止分句核对
-/
def check_f20c5e627f87_19 : Rule :=
  ⟨⟨"公民", .must, "文明乘用电梯，爱护电梯设备以及相关标识物，有序乘用，按需点按电梯按钮，自觉维护电梯厢内的环境卫生"⟩, ⟨"公民", .mustNot, "在电梯厢内蹦跳、打闹、推挤"⟩⟩
theorem rule_f20c5e627f87_19 (e : Evidence) :
    review check_f20c5e627f87_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f20c5e627f87_19.first = .yes ∧ e.happened true check_f20c5e627f87_19.first = desired .must) ∧
      (e.applies false check_f20c5e627f87_19.second = .yes ∧ e.happened false check_f20c5e627f87_19.second = desired .mustNot) :=
  both_iff check_f20c5e627f87_19 e
example : tests check_f20c5e627f87_19 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
