import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第三十条（节选）　签订集体合同的双方首席代表每年至少向职工代表大会或者职工大会报告一次集体合同的履行情况。
履行情况报告的年度最低次数
-/
def reports_88b13df21348_30 (delegates allWorkers : Nat) : Bool := decide (1 ≤ delegates ∨ 1 ≤ allWorkers)
theorem rule_88b13df21348_30 (x y : Nat) : reports_88b13df21348_30 x y = false ↔ x = 0 ∧ y = 0 := by
  simp [reports_88b13df21348_30]
  <;> omega
example : reports_88b13df21348_30 0 1 = true := by decide
example : reports_88b13df21348_30 1 0 = true := by decide
example : reports_88b13df21348_30 0 0 = false := by decide

end LocalLaw.Supplement
