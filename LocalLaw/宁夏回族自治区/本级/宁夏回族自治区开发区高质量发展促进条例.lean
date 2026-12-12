import Std

/- 《宁夏回族自治区开发区高质量发展促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-11-21，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区开发区高质量发展促进条例»

/- 原文
第七条　县级以上人民政府应当根据管理权限和开发区承接能力，将符合开发区功能定位、产业发展需要的经济管理权限赋予开发区管理机构，赋权事项实行清单管理、动态调整，并向社会公布。
对不适宜赋予开发区管理机构的经济管理权限，应当通过延伸服务窗口等方式，为开发区企业提供高效便捷的服务。
-/

/- 经济管理权限赋予。以政府管理权限、开发区承接能力、功能定位和产业发展需要判定赋权条件。 -/
def meetsGrantConditions (withinAuthority capacity fitsFunction neededByIndustry : Bool) : Bool :=
  withinAuthority && capacity && fitsFunction && neededByIndustry

theorem grantBlockedOutsideAuthority (capacity fitsFunction neededByIndustry : Bool) :
    meetsGrantConditions false capacity fitsFunction neededByIndustry = false := rfl

example : meetsGrantConditions true true true true = true := by decide
example : meetsGrantConditions true false true true = false := by decide

/- 原文
第三十六条　对因改革创新、先行先试出现失误或者偏差的开发区管理机构工作人员，符合干部干事创业容错纠错机制相关政策规定的，可以依法依规从轻、减轻或者免予处理。
-/

/- 容错纠错处理。开发区管理机构工作人员因改革创新或者先行先试出现失误或者偏差且符合有关容错纠错政策时，可依法依规考虑从轻、减轻或者免予处理。 -/
def meetsToleranceConditions
    (managementStaff reformInnovation pilotAttempt error deviation policySatisfied : Bool) : Bool :=
  managementStaff && (reformInnovation || pilotAttempt) && (error || deviation) && policySatisfied

theorem policyRequiredForTolerance (managementStaff reformInnovation pilotAttempt error deviation : Bool) :
    meetsToleranceConditions managementStaff reformInnovation pilotAttempt error deviation false = false := by
  simp [meetsToleranceConditions]

example : meetsToleranceConditions true false true false true true = true := by decide
example : meetsToleranceConditions true true false true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区开发区高质量发展促进条例»
