import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第十条（节选）　协商代表每方为3—10名，双方人数对等，并各自确定一名首席代表。
协商代表人数与双方席次
-/
def delegations_ba35a0ef2261_10 (left right : Nat) (leftLeads rightLeads : Nat) : Bool :=
  decide (3 ≤ left ∧ left ≤ 10 ∧ left = right ∧ leftLeads = 1 ∧ rightLeads = 1)
theorem rule_ba35a0ef2261_10 (x y : Nat) (unequal : x ≠ y) :
    delegations_ba35a0ef2261_10 x y 1 1 = false := by simp [delegations_ba35a0ef2261_10, unequal]
example : delegations_ba35a0ef2261_10 3 3 1 1 = true := by decide
example : delegations_ba35a0ef2261_10 10 10 1 1 = true := by decide
example : delegations_ba35a0ef2261_10 3 4 1 1 = false := by decide
example : delegations_ba35a0ef2261_10 11 11 1 1 = false := by decide
example : delegations_ba35a0ef2261_10 2 2 1 1 = false := by decide
example : delegations_ba35a0ef2261_10 5 5 1 2 = false := by decide

end LocalLaw.Supplement
