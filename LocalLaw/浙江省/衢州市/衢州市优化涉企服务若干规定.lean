import Std

/- 《衢州市优化涉企服务若干规定》
衢州市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市优化涉企服务若干规定»

/- 原文
第十一条　行政机关发放的电子证照和按照规范形成的电子档案，可以作为法定办事依据和归档材料。
企业已经提供前款规定的电子证照和电子档案的，有关部门不得要求再提供纸质版本的材料，法律、行政法规另有规定除外。
-/

/- 企业已提交合规电子证照和电子档案后的纸件要求。企业已经提供行政机关发放的电子证照及规范形成的电子档案时，有关部门不得再要求纸质版，法律、行政法规另有规定的除外 -/
def paperRequestBarred (agencyCertificate conformingArchive legalException : Bool) : Bool :=
  agencyCertificate && conformingArchive && !legalException

theorem paperRequestBanException (certificate archive : Bool) :
    paperRequestBarred certificate archive true = false := by
  simp [paperRequestBarred]

example : paperRequestBarred true true false = true := by decide
example : paperRequestBarred true false false = false := by decide

/- 原文
第二十五条　各级人民政府和有关部门（含事业单位、国有企业）应当加强政务诚信建设，及时将依法与企业签订的合同（以下称涉企政府合同）录入或者共享至政府合同履约监管系统，并按照约定全面及时履行义务。
优化营商环境工作的主管部门应当会同司法行政、财政、公共资源监管等部门，指导、监督涉企政府合同履约信息的归集，加强对涉企政府合同履约情况的监督、评价。
-/

/- 涉企政府合同录入或共享与履约。及时录入和及时共享任选其一，同时须按约全面及时履行义务 -/
def governmentContractCompliance (recordedOnTime sharedOnTime full onTime : Bool) : Bool :=
  (recordedOnTime || sharedOnTime) && full && onTime

theorem sharedContractStillRequiresPerformance (full onTime : Bool) :
    governmentContractCompliance false true full onTime = (full && onTime) := by
  simp [governmentContractCompliance]

example : governmentContractCompliance false true true true = true := by decide
example : governmentContractCompliance true false true false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市优化涉企服务若干规定»
