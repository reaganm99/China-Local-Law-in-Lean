import Std

/- 《山西省大数据发展应用促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
-/

namespace LocalLaw.«山西省».«本级».«山西省大数据发展应用促进条例»

/- 原文
第二十三条　县级以上人民政府应当支持和促进大数据产业园区配套建设可再生能源发电和大型储能项目，形成园区并网型微电网，实现"源-网-荷-储"一体化运营；主动协调解决配电网规划、建设等问题，完善道路、管网、市政等配套基础设施建设。
-/

/- 园区配套建设与政府协调。模型记录县级以上人民政府对两类配套项目的支持促进、配电网协调及配套基础设施完善。 -/
def ParkSupport (countyOrAbove renewable storage gridCoordination infrastructure : Bool) :
    Prop :=
  countyOrAbove = true →
    renewable = true ∧ storage = true ∧ gridCoordination = true ∧ infrastructure = true

theorem coordinationRequired (renewable storage infrastructure : Bool) :
    ¬ ParkSupport true renewable storage false infrastructure := by
  intro h
  have coordination := (h rfl).2.2.1
  cases coordination

example : ParkSupport true true true true true := by
  unfold ParkSupport
  decide
example : ¬ ParkSupport true true true false true := by
  unfold ParkSupport
  decide

/- 原文
第三十二条　数据采集、存储、开发、应用、服务、管理等单位应当按照国家网络安全等级保护、关键信息基础设施保护制度的要求，落实相关安全保护制度、标准和技术措施等。
产生、使用数据的程序、软件、系统和平台，在开发阶段应当进行安全可控修复手段的检测，保障数据的安全。
-/

/- 单位行政义务与开发阶段要求。模型仅记录单位是否从事所列数据活动、制度是否落实，以及开发阶段检测是否完成。 -/
def DataCompliance (coveredUnit relevantDevelopment implementsRequirements
    completesReview : Bool) : Prop :=
  (coveredUnit = true → implementsRequirements = true) ∧
    (relevantDevelopment = true → completesReview = true)

theorem bothDutiesApply (requirements review : Bool)
    (h : DataCompliance true true requirements review) :
    requirements = true ∧ review = true :=
  ⟨h.1 rfl, h.2 rfl⟩

example : DataCompliance true false true false := by
  unfold DataCompliance
  decide
example : ¬ DataCompliance true true true false := by
  unfold DataCompliance
  decide

end LocalLaw.«山西省».«本级».«山西省大数据发展应用促进条例»
