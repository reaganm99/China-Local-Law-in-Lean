import Std

/- 《无锡市蔬菜基地条例》
无锡市人民代表大会常务委员会 · 索引公布日 2011-07-16，施行日 2011-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市蔬菜基地条例»

/- 原文
第二十四条　蔬菜基地土地应当保持稳定。因公共利益确需征收的，按照有关法律、法规的规定，办理用地审批手续。
-/

/- 蔬菜基地土地征收的用地审批。因公共利益确需征收蔬菜基地土地的，应按有关法律、法规办理用地审批手续。 -/
def vegetableBaseApprovalRequired (vegetableBaseLand publicInterest necessaryTaking : Bool) : Bool :=
  vegetableBaseLand && publicInterest && necessaryTaking

theorem vegetableBaseExpropriationRequiresApproval :
    vegetableBaseApprovalRequired true true true = true := by decide

example : vegetableBaseApprovalRequired true true false = false := by decide
example : vegetableBaseApprovalRequired true false true = false := by decide

/- 原文
第二十八条　蔬菜基地的土地被征收后，用地单位自取得土地使用权一年以上不使用的，由市、县级市国土资源部门按照规定收取闲置费。连续二年以上不使用的，除收取闲置费外，按照法定权限和程序无偿收回、注销土地使用证，并将该幅土地交由原农村集体经济组织恢复蔬菜生产；原农村集体经济组织已不存在的，委托该幅土地所属的镇人民政府、街道办事处恢复蔬菜生产。
-/

/- 征收后闲置土地的行政处置。蔬菜基地土地被征收后，取得土地使用权一年以上不使用的，由市、县级市国土资源部门按规定收取闲置费。连续二年以上不使用的另触发无偿收回及注销手续，依法办理后按原农村集体经济组织是否存在确定恢复生产安排。 -/
def vegetableBaseIdleFee (expropriated : Bool) (continuousIdleYearsSinceAcquisition : Nat) : Bool :=
  expropriated && decide (1 ≤ continuousIdleYearsSinceAcquisition)

def vegetableBaseRecoveryRequired (expropriated : Bool) (continuousIdleYearsSinceAcquisition : Nat) : Bool :=
  expropriated && decide (2 ≤ continuousIdleYearsSinceAcquisition)

theorem twoYearsIdleAddsRecovery (years : Nat) (h : 2 ≤ years) :
    vegetableBaseIdleFee true years = true ∧ vegetableBaseRecoveryRequired true years = true := by
  have fee : 1 ≤ years := Nat.le_trans (by decide : 1 ≤ 2) h
  simp [vegetableBaseIdleFee, vegetableBaseRecoveryRequired, fee, h]

example : vegetableBaseIdleFee true 1 = true ∧ vegetableBaseRecoveryRequired true 1 = false := by decide
example : vegetableBaseIdleFee false 3 = false ∧ vegetableBaseRecoveryRequired false 3 = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市蔬菜基地条例»
