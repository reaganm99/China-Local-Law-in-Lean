import Std

/- 《上海市促进长三角政务服务“一网通办”规定》
上海市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
-/

namespace LocalLaw.«上海市».«上海市促进长三角政务服务“一网通办”规定»

/- 原文
第六条　本市与江苏省、浙江省、安徽省创新长三角政务服务“一网通办”服务模式，优化整合办理流程，强化跨省（市）、跨部门、跨层级协同和数据共享，实现接续办、集成办、免申办：
（一）对需要跨省（市）多地办理的迁出迁入、转移接续等政务服务事项，实行申请人在一地申请，多地协同接续办理；
（二）对涉及多个部门、关联性强、办理量大、办理时间相对集中的跨省（市）办理事项，逐步实现一次申请，高效集成办理；
（三）对惠企利民政策，依托长三角政务服务“一网通办”线上平台，建设企业和个人专属服务空间，主动推送跨省（市）适配政策，推动“免申即享”“直达快享”。
-/

/- 第六条第二项。跨省市事项涉及多个部门、关联性强、办理量大且办理时间相对集中时，逐步实现一次申请、高效集成办理。 -/
def targetsIntegratedHandling
    (crossRegion multipleDepartments closelyRelated highVolume concentratedTiming : Bool) : Bool :=
  crossRegion && multipleDepartments && closelyRelated && highVolume && concentratedTiming

theorem crossRegionIntegratedHandlingApplies
    (crossRegion multipleDepartments closelyRelated highVolume concentratedTiming : Bool)
    (hRegion : crossRegion = true) (hDepartments : multipleDepartments = true)
    (hRelated : closelyRelated = true) (hVolume : highVolume = true)
    (hTiming : concentratedTiming = true) :
    targetsIntegratedHandling crossRegion multipleDepartments closelyRelated highVolume concentratedTiming = true := by
  simp [targetsIntegratedHandling, hRegion, hDepartments, hRelated, hVolume, hTiming]

example : targetsIntegratedHandling true true true true true = true := by decide
example : targetsIntegratedHandling true true true true false = false := by decide

end LocalLaw.«上海市».«上海市促进长三角政务服务“一网通办”规定»
