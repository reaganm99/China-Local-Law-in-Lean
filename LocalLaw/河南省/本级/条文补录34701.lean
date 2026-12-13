import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十二条（节选）　集体合同在有效期限内，不因双方首席代表的变动而变更或解除。
首席代表变动与合同稳定性
-/
-- 两项分别为因该项变动而变更、解除。合同在有效期内，且仅审查这一理由。
def leadChange_7badb2e6bccf_22 (changed amendedForChange terminatedForChange : Bool) : Option Bool :=
  if changed then some (!(amendedForChange || terminatedForChange)) else none
theorem rule_7badb2e6bccf_22 (a t : Bool) :
    leadChange_7badb2e6bccf_22 true a t = some true ↔ a = false ∧ t = false := by cases a <;> cases t <;> decide
example : leadChange_7badb2e6bccf_22 true false false = some true := by decide
example : leadChange_7badb2e6bccf_22 true true false = some false := by decide
example : leadChange_7badb2e6bccf_22 true false true = some false := by decide
example : leadChange_7badb2e6bccf_22 false false false = none := by decide

end LocalLaw.Supplement
