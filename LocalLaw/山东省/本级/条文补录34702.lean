import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二十三条（节选）　无法行使选举权和被选举权的精神病患者，经选举委员会确认，不列入选民名单。
选民名单调整的依据和确认
-/
def notListed_1e09e07284c3_23 (covered unable confirmed : Bool) : Bool :=
  covered && unable && confirmed
theorem rule_1e09e07284c3_23 (c u : Bool) : notListed_1e09e07284c3_23 c u false = false := by simp [notListed_1e09e07284c3_23]
example : notListed_1e09e07284c3_23 true true true = true := by decide
example : notListed_1e09e07284c3_23 true false true = false := by decide
example : notListed_1e09e07284c3_23 true true false = false := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二十四条（节选）　依照法律被剥夺政治权利的人，不予登记。
选民名单调整的依据和确认
-/
def omitFromRegister_1e09e07284c3_24 (inRegistration : Bool) (lawfullyDeprived : Option Bool) : Bool :=
  decide (inRegistration = true ∧ lawfullyDeprived = some true)
theorem rule_1e09e07284c3_24 (r : Bool) : omitFromRegister_1e09e07284c3_24 r none = false := by simp [omitFromRegister_1e09e07284c3_24]
example : omitFromRegister_1e09e07284c3_24 true (some true) = true := by decide
example : omitFromRegister_1e09e07284c3_24 false (some true) = false := by decide
example : omitFromRegister_1e09e07284c3_24 true none = false := by decide

end LocalLaw.Supplement
