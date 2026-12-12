import Std

/- 《大连金石滩国家旅游度假区条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133
-/

namespace LocalLaw.«辽宁省».«大连市».«大连金石滩国家旅游度假区条例»

/- 原文
第五条　鼓励、支持度假区创新管理体制和运营模式，按照精简、高效的原则，设置管委会内部机构和岗位。
管委会应当建立工作人员市场化选聘机制和薪酬分配机制。
-/

/- 管委会工作人员机制。管委会应同时建立市场化选聘机制和薪酬分配机制。 -/
def staffMechanismsComplete (marketSelection payAllocation : Bool) : Bool :=
  marketSelection && payAllocation

theorem staffSelectionAloneInsufficient :
    staffMechanismsComplete true false = false := by decide

example : staffMechanismsComplete true true = true := by decide
example : staffMechanismsComplete false true = false := by decide

/- 原文
第七条　管委会应当依据本市国民经济和社会发展规划、旅游业发展总体规划依法编制度假区发展规划，明确度假区功能定位、主导产业等内容。
度假区发展规划主要内容应当符合本市国土空间规划，并与生态环境保护规划、风景名胜区规划、自然保护地规划等相衔接。
-/

/- 度假区发展规划主要内容。主要内容应符合本市国土空间规划，并衔接生态环境保护、风景名胜区、自然保护地等规划。 -/
def mainPlanContentAligned (spatial environmental scenic protectedArea
    otherRequiredPlans : Bool) : Bool :=
  spatial && environmental && scenic && protectedArea && otherRequiredPlans

theorem missingProtectedAreaAlignment (otherRequiredPlans : Bool) :
    mainPlanContentAligned true true true false otherRequiredPlans = false := by
  cases otherRequiredPlans <;> decide

example : mainPlanContentAligned true true true true true = true := by decide
example : mainPlanContentAligned true false true true true = false := by decide

/- 原文
第八条　鼓励在度假区投资、经营符合“旅游+度假、文化、体育、康养、研学、婚庆、会展”等产业发展方向的旅游项目和产品。
管委会可以在规定的权限范围内制定政策，对符合前款规定的项目和产品给予扶持或者奖励。
-/

/- 制定旅游项目和产品扶持奖励政策。管委会可在规定权限内制定政策，对度假区内符合所列产业发展方向的旅游项目和产品给予扶持或奖励。 -/
def supportPolicyWithinArticle (inResort directionAligned withinAuthority : Bool) : Bool :=
  inResort && directionAligned && withinAuthority

theorem supportRequiresAuthority :
    supportPolicyWithinArticle true true false = false := by decide

example : supportPolicyWithinArticle true true true = true := by decide
example : supportPolicyWithinArticle true false true = false := by decide

/- 原文
第九条　管委会应当按照国家5A级旅游景区评定标准，不断提升景区服务质量、环境质量、景观质量。
管委会应当加强旅游信息化建设，完善旅游公共服务网络平台，向旅游者提供线上度假区全域导览、交通、气象、投诉、点评等公共信息服务，推进智慧旅游发展。
-/

/- 线上旅游公共信息服务。管委会应完善公共服务网络平台并提供全域导览、交通、气象、投诉、点评等线上公共信息服务。本定义仅核对明列五项。 -/
def listedOnlineServicesComplete (guide transport weather complaints reviews : Bool) : Bool :=
  guide && transport && weather && complaints && reviews

theorem complaintServiceRequired :
    listedOnlineServicesComplete true true true false true = false := by decide

example : listedOnlineServicesComplete true true true true true = true := by decide
example : listedOnlineServicesComplete true true false true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连金石滩国家旅游度假区条例»
