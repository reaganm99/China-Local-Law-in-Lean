import Std

/- 《西安市外商投资企业和私人投资企业工会条例》
西安市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e2ae6e21a1
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
-/

namespace LocalLaw.«陕西省».«西安市».«西安市外商投资企业和私人投资企业工会条例»

/- 原文
第十四条　企业工会代表职工与企业签订集体合同，协助职工与企业签订个人劳动合同，并监督劳动合同的执行。
-/

/- 企业工会签约代表协助及监督。工会代表职工签集体合同，协助签个人合同并监督合同执行 -/
def enterpriseUnionLaborContracts (enterpriseUnion representsEmployeesInCollectiveContract assistsIndividualContract overseesLaborContract : Bool) : Bool :=
  enterpriseUnion && (representsEmployeesInCollectiveContract || assistsIndividualContract || overseesLaborContract)

theorem enterpriseUnionLaborContractsBoundary :
    enterpriseUnionLaborContracts true true true true = true ∧ enterpriseUnionLaborContracts false true true true = false := by decide

example : enterpriseUnionLaborContracts true true true true = true := by decide
example : enterpriseUnionLaborContracts false true true true = false := by decide

/- 原文
第十六条　企业工会参与企业有关职工利益制度的制定和修改。
-/

/- 工会对职工利益制度的参与。企业工会参与与职工利益相关制度制定和修改 -/
def employeeInterestPolicyParticipation (enterpriseUnion affectsEmployeeInterests adoption amendment : Bool) : Bool :=
  enterpriseUnion && affectsEmployeeInterests && (adoption || amendment)

theorem employeeInterestPolicyParticipationBoundary :
    employeeInterestPolicyParticipation true true true true = true ∧ employeeInterestPolicyParticipation true false true true = false := by decide

example : employeeInterestPolicyParticipation true true true true = true := by decide
example : employeeInterestPolicyParticipation true false true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市外商投资企业和私人投资企业工会条例»
