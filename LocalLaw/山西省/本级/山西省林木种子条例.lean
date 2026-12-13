import Std

/- 《山西省林木种子条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-09-24，施行日 2025-09-24
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
-/

namespace LocalLaw.«山西省».«本级».«山西省林木种子条例»

/- 原文
第七条　财政投资或者以财政投资为主的造林项目和国有林业单位造林，应当根据林业和草原主管部门制定的计划使用适宜本生态区域的林木良种，并优先选用当地的良种壮苗，实行合同管理。
-/

/- 财政出资或国有林业单位造林的合同管理。财政投资、以财政投资为主或由国有林业单位造林的项目实行合同管理 -/
def contractManagementRequired (publicInvestment mainlyPublic stateForestry : Bool) : Bool :=
  publicInvestment || mainlyPublic || stateForestry

theorem contractManagementForMainPublicFunding (publicInvestment stateForestry : Bool) :
    contractManagementRequired publicInvestment true stateForestry = true := by
  cases publicInvestment <;> rfl

example : contractManagementRequired false false true = true := by decide
example : contractManagementRequired false false false = false := by decide

/- 原文
第八条　县级以上林业和草原主管部门应当根据需要对下列种质资源确定保护范围，设立保护标志，加强保护和管理：
（一）优树、良种采穗圃、种子园、母树林、科学实验林、省级采种基地；
（二）优良林分和珍稀、濒危树种的林木种质资源；
（三）其他依法应当保护的林木种质资源。
-/

/- 县级以上林草主管部门划定保护范围的条件。县级以上林草主管部门根据需要，为条文列举或其他依法应保护的资源划定保护范围 -/
def protectionScopeRequired (competentAuthority needed listed otherwiseProtected : Bool) : Bool :=
  competentAuthority && needed && (listed || otherwiseProtected)

theorem scopeForOtherwiseProtectedResource (listed : Bool) :
    protectionScopeRequired true true listed true = true := by
  cases listed <;> rfl

example : protectionScopeRequired true true true false = true := by decide
example : protectionScopeRequired true false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省林木种子条例»
