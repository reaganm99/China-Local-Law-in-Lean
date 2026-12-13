import Std

/- 《衡水市物业管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市物业管理条例»

/- 原文
第十四条　房屋所有权人为业主。尚未依法办理房屋所有权登记，但基于买卖、赠与、继承或者征收补偿等法律行为已经合法占有该房屋的人，视为物业管理关系中的业主。
业主依法享有业主权利，承担业主义务。业主不得以放弃权利为由拒不履行业主义务。
-/

/- 物业管理关系中的业主认定。房屋所有权人属于业主；未依法登记者须基于法律行为已合法占有房屋，方适用本条的视同业主规则。 -/
def article14IsOwner (hasOwnership registered lawfulAct lawfulPossession : Bool) : Bool :=
  hasOwnership || (!registered && lawfulAct && lawfulPossession)

theorem article14_unregisteredLawfulPossessor :
    article14IsOwner false false true true = true := by decide

example : article14IsOwner true true false false = true := by decide
example : article14IsOwner false false false true = false := by decide
example : article14IsOwner false false true false = false := by decide

/- 原文
第四十一条　物业服务具体收费标准在物业服务合同中约定。业主大会授权的业主委员会可以与物业服务人共同委托物业服务第三方评估机构测算物业服务价格，测算结果作为物业服务费用标准的参考依据。
物业服务人不得违反物业服务合同约定，擅自扩大收费范围、提高收费标准或者重复收费。
-/

/- 物业服务收费测算委托。业主大会授权后，业主委员会可与物业服务人共同委托物业服务第三方评估机构测算价格。 -/
def article41JointCommission (assemblyAuthorization jointlyCommissioned thirdPartyAssessor : Bool) : Bool :=
  assemblyAuthorization && jointlyCommissioned && thirdPartyAssessor

theorem article41_conditionsForJointCommission (authorized joint assessor : Bool)
    (h : article41JointCommission authorized joint assessor = true) :
    authorized = true ∧ joint = true ∧ assessor = true := by
  cases authorized <;> cases joint <;> cases assessor <;> simp_all [article41JointCommission]

example : article41JointCommission true true true = true := by decide
example : article41JointCommission false true true = false := by decide
example : article41JointCommission true false true = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市物业管理条例»
