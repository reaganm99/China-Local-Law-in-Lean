import Std

/- 《滁州市非物质文化遗产保护条例》
滁州市人民代表大会常务委员会 · 索引公布日 2017-09-29，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市非物质文化遗产保护条例»

/- 原文
第四条　非物质文化遗产保护工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、部门负责、社会参与的原则。
-/

/- 保护工作原则。核对政府主导、部门负责和社会参与。 -/
def socialParticipationRequiredRule (governmentLead departmentResponsibility participation : Bool) : Bool :=
  governmentLead && departmentResponsibility && participation

theorem socialParticipationRequired (a b : Bool) :
    socialParticipationRequiredRule a b false = false := by
  simp [socialParticipationRequiredRule]

example : socialParticipationRequiredRule true true true = true := by decide
example : socialParticipationRequiredRule true false true = false := by decide

/- 原文
第二十五条　在有效保护的基础上，鼓励和支持公民、法人和其他组织合理利用非物质文化遗产资源，开发具有地方特色的传统文化产品、服务和旅游项目。
-/

/- 开发利用支持条件。有效保护基础上的合理利用及地方特色开发属于本条鼓励支持范围。 -/
def effectiveProtectionRequiredRule (underProtection reasonable localCharacter : Bool) : Bool :=
  underProtection && reasonable && localCharacter

theorem effectiveProtectionRequired (a b : Bool) :
    effectiveProtectionRequiredRule false a b = false := by
  simp [effectiveProtectionRequiredRule]

example : effectiveProtectionRequiredRule true true true = true := by decide
example : effectiveProtectionRequiredRule true false true = false := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市非物质文化遗产保护条例»
