import Std

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
淮南市人民代表大会常务委员会 · 施行日 2011-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市中小学校学生人身伤害事故预防与处理条例»

/- 原文
第二十三条　学生人身伤害事故经调解达成一致意见的，应当制作调解协议书，由双方当事人及调解人员签字或者盖章。
-/

/- 学生人身伤害事故调解。达成一致意见时制作调解协议书，双方当事人与调解人员各自签字或盖章。 -/
def settlementProcedureMet (agreement written firstSigned firstSealed secondSigned secondSealed
    mediatorSigned mediatorSealed : Bool) : Bool :=
  !agreement || (written && (firstSigned || firstSealed) && (secondSigned || secondSealed) &&
    (mediatorSigned || mediatorSealed))

theorem settlement_requires_mediator_authentication
    (written firstSigned firstSealed secondSigned secondSealed : Bool) :
    settlementProcedureMet true written firstSigned firstSealed secondSigned secondSealed false false =
      false := by
  simp [settlementProcedureMet]

example : settlementProcedureMet true true true false false true true false = true := by decide
example : settlementProcedureMet true true true false false true false false = false := by decide

/- 原文
第二十四条　任何单位和个人不得阻挠、干涉依法进行的学生人身伤害事故调查处理，不得侮辱、殴打、恐吓学校教职员工和学生，不得侵占、损毁学校的校舍、场地、其他教育教学和生活设施设备及财产，不得妨碍学校正常的教育教学秩序。
-/

/- 依法进行的事故调查处理。单位和个人不得阻挠或干涉依法进行的学生人身伤害事故调查处理。 -/
def investigationInterferenceRuleMet (lawful obstructs interferes : Bool) : Bool :=
  !lawful || (!obstructs && !interferes)

theorem interference_bars_compliance (obstructs : Bool) :
    investigationInterferenceRuleMet true obstructs true = false := by
  simp [investigationInterferenceRuleMet]

example : investigationInterferenceRuleMet true false false = true := by decide
example : investigationInterferenceRuleMet true true false = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市中小学校学生人身伤害事故预防与处理条例»
