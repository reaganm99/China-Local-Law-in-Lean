import Std

/- 《山西省物业管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
-/

namespace LocalLaw.«山西省».«本级».«山西省物业管理条例»

/- 原文
第二十八条　已竣工验收合格但尚未出售或者尚未交付的物业，物业费由建设单位承担。
出售物业交付之日的次月至前期物业服务合同终止之日的当月发生的物业费，由业主承担，商品房买卖合同另有约定的除外。
新建物业自首套物业交付一年内，县级以上人民政府物业管理主管部门应当组织街道办事处或者乡镇人民政府、居（村）民委员会、业主代表对物业服务等级达标情况进行实地核查，根据核查结果重新核定服务等级，并督促物业服务企业执行与服务等级对应的收费标准。
-/

/- 交付后前期物业费的业主承担期间。已出售物业从交付次月至前期服务合同终止当月发生的物业费由业主承担，但买卖合同另有约定的除外 -/
def ownerPaysUnderDefaultRule (sold contrarySaleAgreement : Bool)
    (deliveryMonth endMonth feeMonth : Nat) : Bool :=
  sold && !contrarySaleAgreement &&
    decide (deliveryMonth < feeMonth ∧ feeMonth ≤ endMonth)

theorem deliveryMonthExcludedFromOwnerPeriod
    (sold agreement : Bool) (deliveryMonth endMonth : Nat) :
    ownerPaysUnderDefaultRule sold agreement deliveryMonth endMonth deliveryMonth = false := by
  simp [ownerPaysUnderDefaultRule]

example : ownerPaysUnderDefaultRule true false 2 5 5 = true := by decide
example : ownerPaysUnderDefaultRule true true 2 5 3 = false := by decide
example : ownerPaysUnderDefaultRule true false 2 5 6 = false := by decide

/- 原文
第二十九条　建设单位在销售物业前，应当制定临时管理规约，作为商品房买卖合同的附件，并在销售场所显著位置公示。
临时管理规约违反有关规定或者侵害业主合法权益的，由物业所在地的县级人民政府物业管理主管部门责令建设单位重新制定。
-/

/- 临时管理规约的重新制定。规约违反有关规定或侵害业主合法权益，物业所在地县级物业管理主管部门即应责令建设单位重新制定 -/
def mustOrderRedrafting (violatesApplicableRules infringesOwnersRights : Bool) : Bool :=
  violatesApplicableRules || infringesOwnersRights

theorem infringementIndependentlyRequiresRedrafting (violates : Bool) :
    mustOrderRedrafting violates true = true := by
  cases violates <;> decide

example : mustOrderRedrafting true false = true := by decide
example : mustOrderRedrafting false true = true := by decide
example : mustOrderRedrafting false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省物业管理条例»
