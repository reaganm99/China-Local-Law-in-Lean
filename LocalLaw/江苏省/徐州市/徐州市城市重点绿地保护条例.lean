import Std

/- 《徐州市城市重点绿地保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-10-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城市重点绿地保护条例»

/- 原文
第六条　主城区主干道上的行道树不得擅自更换。确需更换的，应当由绿地主管部门会同管理养护部门组织听证会，征求专家、群众代表和有关方面的意见后，提出更换方案，经市人民政府批准后方可实施。
-/

/- 主城区主干道行道树确需更换。由绿地主管部门会同管理养护部门组织听证并征求意见，再提出方案，经市政府批准后实施。 -/
def treeReplacementAllowed
    (necessary jointHearing opinionsSought planProposed cityApproved : Bool) : Bool :=
  necessary && jointHearing && opinionsSought && planProposed && cityApproved

theorem replacement_requires_municipal_approval (cityApproved : Bool) :
    treeReplacementAllowed true true true true cityApproved = cityApproved := rfl

example : treeReplacementAllowed true true true true true = true := rfl
example : treeReplacementAllowed true false true true true = false := rfl

/- 原文
第十条　重点绿地内配套建设的公共建筑及其他设施不得擅自扩建，其性质和用途不得擅自改变。确需扩建或者改变其性质和用途的，由绿地主管部门会同规划管理部门组织论证，征求群众代表、利害关系人和有关方面的意见后，经本级人民政府同意，报同级人大常委会备案。
-/

/- 重点绿地配套公共建筑及其他设施确需扩建或改变性质、用途。由绿地主管部门会同规划管理部门组织论证并征求意见，取得本级政府同意后报同级人大常委会备案。 -/
def facilityChangeProcedureComplete
    (necessary jointReview opinionsSought governmentAgreed filedAfterConsent : Bool) : Bool :=
  necessary && jointReview && opinionsSought && governmentAgreed && filedAfterConsent

theorem green_space_change_requires_consultation
    (necessary jointReview filedAfterConsent : Bool) :
    facilityChangeProcedureComplete necessary jointReview false true filedAfterConsent = false := by
  cases necessary <;> cases jointReview <;> rfl

example : facilityChangeProcedureComplete true true true true true = true := rfl
example : facilityChangeProcedureComplete true true true true false = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市城市重点绿地保护条例»
