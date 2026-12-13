import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十五条（节选）　每一选区选一名至三名代表
选区代表名额的上下限
-/
def districtSeats_c41837ddbaee_25 (seats : Nat) : Bool := decide (1 ≤ seats ∧ seats ≤ 3)
theorem rule_c41837ddbaee_25 (n : Nat) :
    districtSeats_c41837ddbaee_25 n = true ↔ n = 1 ∨ n = 2 ∨ n = 3 := by simp [districtSeats_c41837ddbaee_25] <;> omega
example : districtSeats_c41837ddbaee_25 0 = false := by decide
example : districtSeats_c41837ddbaee_25 1 = true := by decide
example : districtSeats_c41837ddbaee_25 3 = true := by decide
example : districtSeats_c41837ddbaee_25 4 = false := by decide

end LocalLaw.Supplement
