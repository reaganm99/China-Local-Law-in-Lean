import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第十条（节选）　协商代表每方3至10名，双方人数对等，并各自确定首席代表。
协商代表人数与双方席次
-/
def delegations_6b718a41a3f5_10 (left right : Nat) (leftNamed rightNamed : Bool) : Bool :=
  decide (3 ≤ left ∧ left ≤ 10 ∧ left = right ∧ leftNamed = true ∧ rightNamed = true)
theorem rule_6b718a41a3f5_10 (x y : Nat) (unequal : x ≠ y) :
    delegations_6b718a41a3f5_10 x y true true = false := by simp [delegations_6b718a41a3f5_10, unequal]
example : delegations_6b718a41a3f5_10 3 3 true true = true := by decide
example : delegations_6b718a41a3f5_10 10 10 true true = true := by decide
example : delegations_6b718a41a3f5_10 3 4 true true = false := by decide
example : delegations_6b718a41a3f5_10 11 11 true true = false := by decide
example : delegations_6b718a41a3f5_10 2 2 true true = false := by decide
example : delegations_6b718a41a3f5_10 5 5 true false = false := by decide

end LocalLaw.Supplement
