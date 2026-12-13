import Std

/- 《开封市文明行为促进条例》
开封市人民代表大会常务委员会 · 索引公布日 2025-08-19，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
-/

namespace LocalLaw.«河南省».«开封市».«开封市文明行为促进条例»

/- 原文
第二十六条　市、县、区精神文明建设主管部门应当组织开展学雷锋志愿服务和“汴地有爱”系列文明实践活动，利用传统节日、重大纪念日和开封菊花文化节、开封清明文化节等，组织开展特色文艺文化活动，丰富文明行为促进的内涵。
-/

/- 市县区精神文明建设主管部门的活动组织。应组织学雷锋志愿服务及汴地有爱系列文明实践活动 -/
def civicProgramsOrganized (leiFengVolunteering localPracticeSeries : Bool) : Bool :=
  leiFengVolunteering && localPracticeSeries

theorem civic_program_needs_practice_activities (volunteering : Bool) :
    civicProgramsOrganized volunteering false = false := by
  cases volunteering <;> decide

example : civicProgramsOrganized true true = true := by decide
example : civicProgramsOrganized true false = false := by decide

/- 原文
第二十七条　公安、交通运输、城市管理、生态环境、市场监管、卫生健康、民政、文化广电和旅游、住房城乡建设等部门，应当依据各自职责建立健全日常检查制度，及时发现、制止、查处相关领域的不文明行为。
行政执法部门应当健全文明执法行为规范。执法人员在执法时，应当主动出示行政执法证件，使用规范用语，公正文明执法。
-/

/- 执法人员在执法时的行为要求。主动出示行政执法证件、使用规范用语并公正文明执法 -/
def enforcementConductMeetsRequirements
    (credentialsShown standardLanguage fairAndCivil : Bool) : Bool :=
  credentialsShown && standardLanguage && fairAndCivil

theorem enforcement_requires_showing_credentials (language conduct : Bool) :
    enforcementConductMeetsRequirements false language conduct = false := by
  cases language <;> cases conduct <;> decide

example : enforcementConductMeetsRequirements true true true = true := by decide
example : enforcementConductMeetsRequirements false true true = false := by decide

end LocalLaw.«河南省».«开封市».«开封市文明行为促进条例»
