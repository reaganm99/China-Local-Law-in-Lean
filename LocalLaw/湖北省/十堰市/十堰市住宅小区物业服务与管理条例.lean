import Std

/- 《十堰市住宅小区物业服务与管理条例》
十堰市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市住宅小区物业服务与管理条例»

/- 原文
第七条　建立健全社区（村）党组织领导下的居（村）民委员会、业主委员会、物业服务人等共同参与的物业管理协调联动机制，推动在业主委员会、物业服务人中设立党组织。
-/

/- 协调联动机制主体。社区（村）党组织领导居（村）民委员会、业主委员会和物业服务人等共同参与的机制。 -/
def coordinationComplete (partyLead residents owners provider : Bool) : Bool :=
  partyLead && residents && owners && provider

theorem coordinationRequiresProvider (provider : Bool) :
    coordinationComplete true true true provider = true ↔ provider = true := by
  cases provider <;> decide

example : coordinationComplete true true true true = true := by decide
example : coordinationComplete true true true false = false := by decide

/- 原文
第二十二条　前期物业服务人应当在业主大会成立之日起十日内，向业主委员会移交物业承接查验档案；三十日内，移交物业区域的基本资料、公共收益和业主委员会办公用房，报告共用部位、共用设施设备的使用、经营和收益情况。
-/

/- 自业主大会成立日起的两项期限。前期物业服务人十日内移交承接查验档案，三十日内移交基本资料等并报告相关情况。 -/
def handoverTimely (archiveElapsed otherElapsed : Nat) : Bool :=
  decide (archiveElapsed ≤ 10) && decide (otherElapsed ≤ 30)

theorem tenthDayArchiveLeavesThirtyDayDeadline (elapsed : Nat) :
    handoverTimely 10 elapsed = true ↔ elapsed ≤ 30 := by
  simp [handoverTimely]

example : handoverTimely 10 30 = true := by decide
example : handoverTimely 11 30 = false := by decide

/- 原文
第三十二条　物业服务人应当按照物业服务合同的约定提供物业服务，并遵守下列规定：
（一）在业主、物业使用人使用物业前，将物业的共用部位、共用设施设备使用方法、维护要求、注意事项等书面告知业主、物业使用人；
（二）落实安防人员、设施及安保措施，安装高空抛物监控设备，确保安防监控设施正常运转；
（三）维护物业区域环境卫生，引导业主进行垃圾分类处理；
（四）定期对物业共用部位、共用设施设备进行养护，按照有关规范组织维修；
（五）做好物业维修、养护、更新及其费用收支的各项记录，妥善保管物业档案资料和有关财务账册，建立物业服务信息平台，为业主提供免费查询服务；
（六）实行二十四小时值班制，建立和完善物业服务应急预案，及时处理物业服务中的突发事件；
（七）听取业主委员会、业主、物业使用人的意见，定期调查物业服务的满意度；
（八）在物业区域内显著位置公布物业服务信息，及时答复业主对物业服务情况提出的询问；
（九）为业主接收邮件、快递、配送，安装充电设施等提供便利；
（十）法律法规的其他规定。
-/

/- 投入使用前的书面告知。物业服务人应在业主或物业使用人使用前书面告知共用部位和设施设备的相关事项。 -/
def priorNoticeCompliance (propertyUseBegins writtenNoticeGivenBeforeUse : Bool) : Bool :=
  !propertyUseBegins || writtenNoticeGivenBeforeUse

theorem priorNoticeComplianceRequiresWrittennoticegivenbeforeuse (writtenNoticeGivenBeforeUse : Bool) :
    priorNoticeCompliance true writtenNoticeGivenBeforeUse = true ↔ writtenNoticeGivenBeforeUse = true := by
  cases writtenNoticeGivenBeforeUse <;> decide

example : priorNoticeCompliance true true = true := by decide
example : priorNoticeCompliance true false = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市住宅小区物业服务与管理条例»
