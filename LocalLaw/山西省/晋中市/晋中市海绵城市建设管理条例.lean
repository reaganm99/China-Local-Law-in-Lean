import Std

/- 《晋中市海绵城市建设管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2023-06-02，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市海绵城市建设管理条例»

/- 原文
第九条　编制详细规划以及道路、绿地、水系、排水防涝、再生水利用等相关专项规划，应当将海绵城市建设内容和有关要求纳入其中。
雨水年径流总量控制率应当作为详细规划的控制指标，在规划设计条件中予以明确。
-/

/- 规划编制。相关专项规划及详细规划纳入海绵城市内容，详细规划另明确径流指标 -/
def planReady (detailed relevantSpecial spongeContent runoffCondition : Bool) : Bool :=
  (!(detailed || relevantSpecial) || spongeContent) && (!detailed || runoffCondition)

theorem detailedPlanNeedsRunoffCondition (special content : Bool) :
    planReady true special content false = false := by
  cases special <;> cases content <;> decide

example : planReady false true true false = true := by decide
example : planReady true false true false = false := by decide

/- 原文
第十三条　位于地质灾害易发区、特殊污染源地区内的建设项目，以及桥梁、隧道、照明、文物保护、零星修缮、应急抢险、保密工程等建设项目可以在建设审批环节对其海绵城市建设管控指标不作要求，纳入海绵城市建设项目豁免清单。
海绵城市建设项目豁免清单由市人民政府海绵城市建设管理主管部门会同住房和城乡建设、城市管理、交通运输、水行政等主管部门制定，报市人民政府同意后实施。
-/

/- 项目豁免清单。列举情形在建设审批环节可以纳入豁免清单；清单经会同制定并经市政府同意后实施 -/
def mayApplyListedExemption
    (listedLocation listedProject approvalStage jointlyPrepared cityConsent : Bool) : Bool :=
  (listedLocation || listedProject) && approvalStage && jointlyPrepared && cityConsent

theorem exemptionNeedsCityConsent (location project : Bool) :
    mayApplyListedExemption location project true true false = false := by
  cases location <;> cases project <;> decide

example : mayApplyListedExemption false true true true true = true := by decide
example : mayApplyListedExemption true false false true true = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市海绵城市建设管理条例»
