import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第十七条（节选）　每一选区选1至3名代表
选区代表名额的上下限
-/
def districtSeats_e5d95655f0a8_17 (seats : Nat) : Bool := decide (1 ≤ seats ∧ seats ≤ 3)
theorem rule_e5d95655f0a8_17 (n : Nat) :
    districtSeats_e5d95655f0a8_17 n = true ↔ n = 1 ∨ n = 2 ∨ n = 3 := by simp [districtSeats_e5d95655f0a8_17] <;> omega
example : districtSeats_e5d95655f0a8_17 0 = false := by decide
example : districtSeats_e5d95655f0a8_17 1 = true := by decide
example : districtSeats_e5d95655f0a8_17 3 = true := by decide
example : districtSeats_e5d95655f0a8_17 4 = false := by decide

end LocalLaw.Supplement
