import Std

/- 《东莞市生态文明建设促进与保障条例》
东莞市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市生态文明建设促进与保障条例»

/- 原文
第十四条　以高污染、高能耗行业以及重点监管企业为重点，建立清洁生产信息通报机制，推进绿色清洁生产审核，推广先进适用的清洁生产技术、工艺和装备。
-/

/- 清洁生产信息通报、审核与推广工作。高污染行业、高能耗行业和重点监管企业均纳入重点范围。 -/
def cleanProductionPriorityRule (highPollution highEnergy keyEnterprise : Bool) : Bool :=
  highPollution || highEnergy || keyEnterprise

theorem cleanProductionPriority : cleanProductionPriorityRule false false true = true := by
  decide

example : cleanProductionPriorityRule false true false = true := by decide
example : cleanProductionPriorityRule false false false = false := by decide

/- 原文
第二十一条　市生态环境主管部门应当在跨镇（街道、园区）河涌交界断面、重要河涌断面等设置河涌断面监测点，加强对断面水质的监测，发现水质异常的，应当通报有关镇人民政府（街道办事处、园区管理委员会）进行调查处理。
跨镇（街道、园区）河涌交界断面、重要河涌断面由其下游的镇人民政府（街道办事处、园区管理委员会）进行监测。
-/

/- 跨镇河涌交界断面和重要河涌断面。下游镇街园区负责相关断面监测。 -/
def downstreamMonitoringRule (boundary important downstream : Bool) : Bool :=
  (boundary || important) && downstream

theorem downstreamMonitoring : downstreamMonitoringRule true false true = true := by
  decide

example : downstreamMonitoringRule false true true = true := by decide
example : downstreamMonitoringRule true false false = false := by decide

/- 原文
第四十八条　单位或者个人违反法律、法规规定，有下列情形之一，造成大气、地表水、地下水、土壤、森林等环境要素和植物、动物、微生物等生物要素的不利改变，以及上述要素构成的生态系统功能退化，导致生态环境损害且应当依法赔偿的，市人民政府或者其指定的部门可以在运用司法途径维权之前，协商赔偿相关事宜。
（一）发生较大及以上突发环境事件的；
（二）在国家和省级主体功能区规划中划定的重点生态功能区、禁止开发区发生环境污染、生态破坏事件的；
（三）发生其他严重影响生态环境后果的。
-/

/- 生态环境损害赔偿的诉前协商。存在违法、依法应赔的生态损害、法定情形及适格主体时，可在司法维权前协商。 -/
def preLitigationConsultationRule (violation compensableDamage authorized beforeJudicialAction majorEvent plannedZoneEvent severeEffect : Bool) : Bool :=
  violation && compensableDamage && authorized && beforeJudicialAction && (majorEvent || plannedZoneEvent || severeEffect)

theorem preLitigationConsultation : preLitigationConsultationRule true true true true true false false = true := by
  decide

example : preLitigationConsultationRule true true true true false true false = true := by decide
example : preLitigationConsultationRule true true true false true false false = false := by decide

/- 原文
第五十条　市人民政府、镇人民政府（街道办事处、园区管理委员会）鼓励生产经营企业和个人购买环境污染责任保险。
-/

/- 环境污染责任保险。市政府和镇街园区面向生产经营企业与个人开展投保鼓励。 -/
def insuranceEncouragementRule (city township operatingBusiness individual : Bool) : Bool :=
  (city || township) && (operatingBusiness || individual)

theorem insuranceEncouragement : insuranceEncouragementRule false true false true = true := by
  decide

example : insuranceEncouragementRule true false true false = true := by decide
example : insuranceEncouragementRule true false false false = false := by decide

/- 原文
第五十八条　年度评价和目标考核结果分为优秀、良好、合格与不合格。评价考核结果作为责任主体主要负责人、相关直接责任人综合评价及责任追究、离任审计的重要参考。
-/

/- 年度评价和目标考核结果的运用。责任主体主要负责人和相关直接责任人的综合评价、责任追究、离任审计均可参考考核结果。 -/
def assessmentReferenceRule (principal directlyResponsible evaluation accountability departureAudit : Bool) : Bool :=
  (principal || directlyResponsible) && (evaluation || accountability || departureAudit)

theorem assessmentReference : assessmentReferenceRule false true false false true = true := by
  decide

example : assessmentReferenceRule true false true false false = true := by decide
example : assessmentReferenceRule false false false true false = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市生态文明建设促进与保障条例»
