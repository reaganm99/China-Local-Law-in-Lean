import Std

/- 《浙江省促进长三角政务服务“一网通办”规定》
浙江省人民代表大会常务委员会 · 索引公布日 2026-03-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
-/

namespace LocalLaw.«浙江省».«本级».«浙江省促进长三角政务服务“一网通办”规定»

/- 原文
第六条　本省与上海市、江苏省、安徽省创新长三角政务服务“一网通办”服务模式，强化跨省域、跨部门、跨层级协同和数据共享，优化整合办理流程，实现接续办、集成办、免申办：
（一）对需要跨省域多地办理的迁出迁入、转移接续等政务服务事项，实行申请人在一地申请、多地协同接续办理；
（二）对涉及多个部门且关联性强、办理量大、办理时间相对集中的跨省域办理事项，逐步实现一次申请、集成办理；
（三）对惠企利民政策，依托长三角政务服务“一网通办”线上平台，建设企业和个人专属服务空间，主动推送跨省域适配政策，推动“免申即享”“直达快享”。
-/

/- 第二项。集成办理的推进对象须是跨省域事项，并同时涉及多部门、关联性强、办理量大且办理时间相对集中 -/
def integratedHandlingScope
    (crossProvince multipleDepartments stronglyRelated highVolume concentratedTiming : Bool) : Bool :=
  crossProvince && multipleDepartments && stronglyRelated && highVolume && concentratedTiming

theorem integratedHandlingNeedsConcentratedTiming :
    integratedHandlingScope true true true true false = false := rfl

example : integratedHandlingScope true true true true true = true := rfl
example : integratedHandlingScope true false true true true = false := rfl

/- 原文
第十三条　本省在制定地方性法规、政府规章以及重大政策、地方标准时，涉及长三角政务服务“一网通办”的，应当加强与上海市、江苏省和安徽省的沟通与协作。
本省与上海市、江苏省、安徽省加强政务服务创新举措的交流互鉴，共同推动先进经验做法在长三角复制推广。
-/

/- 第一款。浙江制定地方性法规、政府规章、重大政策或地方标准时，只有涉及长三角政务服务一网通办才触发本款的跨地区沟通协作要求 -/
inductive DraftingActivity where
  | localRegulation | governmentRule | majorPolicy | localStandard | other

def cooperationRequired (activity : DraftingActivity) (concernsOneStopService : Bool) : Bool :=
  match activity with
  | .localRegulation | .governmentRule | .majorPolicy | .localStandard => concernsOneStopService
  | .other => false

theorem cooperationNeedsListedDrafting (concernsOneStopService : Bool) :
    cooperationRequired .other concernsOneStopService = false := rfl

example : cooperationRequired .majorPolicy true = true := rfl
example : cooperationRequired .localStandard false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省促进长三角政务服务“一网通办”规定»
