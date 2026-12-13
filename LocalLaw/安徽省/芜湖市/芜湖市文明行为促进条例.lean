import Std

/- 《芜湖市文明行为促进条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2020-08-13，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市文明行为促进条例»

/- 原文
第二十四条　鼓励企业事业单位在同等条件下优先录用或者聘用道德模范、“身边好人”、优秀志愿者等先进人物。
-/

/- 同等条件下的录用聘用鼓励。企业事业单位在同等条件下优先录用或聘用先进人物的行为受到鼓励 -/
def encouragedHiringPreference (enterpriseOrInstitution equalConditions advancedPerson : Bool) : Bool :=
  enterpriseOrInstitution && equalConditions && advancedPerson

theorem unequalConditionsDoNotTriggerPreference (enterpriseOrInstitution : Bool) :
    encouragedHiringPreference enterpriseOrInstitution false true = false := by
  simp [encouragedHiringPreference]

example : encouragedHiringPreference true true true = true := by decide
example : encouragedHiringPreference true false true = false := by decide

/- 原文
第二十七条　有关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员依法处理。
-/

/- 主管部门及其工作人员的责任处理。在文明行为促进工作中违反本条例并实施所列失职行为时，由有管理权限的机关依法处理直接责任人员 -/
def civilPromotionHandling (inPromotionWork violatesRegulation abuse neglect favoritism directResponsibility : Bool) : Bool :=
  inPromotionWork && violatesRegulation && (abuse || neglect || favoritism) && directResponsibility

theorem civilPromotionAbuseTriggersHandling (neglect favoritism : Bool) :
    civilPromotionHandling true true true neglect favoritism true = true := by
  rfl

example : civilPromotionHandling true true false true false true = true := by decide
example : civilPromotionHandling true false true false false true = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市文明行为促进条例»
