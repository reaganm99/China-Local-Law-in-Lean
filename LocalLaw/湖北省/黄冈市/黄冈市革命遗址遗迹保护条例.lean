import Std

/- 《黄冈市革命遗址遗迹保护条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2025-06-18，施行日 2025-06-18
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市革命遗址遗迹保护条例»

/- 原文
第三条　本条例所称革命遗址遗迹是指近代民主革命以来，在争取民族独立、实现民族复兴进程中产生的重要历史活动的遗址、遗迹和纪念设施，主要包括：
（一）重要机构旧址；
（二）重要人物故居、旧居、活动地；
（三）重要事件和重大战斗遗址、遗迹；
（四）具有重要影响的烈士事迹发生地或者烈士纪念设施；
（五）中华人民共和国成立后兴建的有关纪念设施。
-/

/- 重要机构旧址类别。处于条文所列历史范围的重要机构旧址属于所列遗址类型。 -/
def institutionalRevolutionarySite (withinHistoricalScope importantInstitution formerSite : Bool) : Bool :=
  withinHistoricalScope && importantInstitution && formerSite

theorem institutionalRevolutionarySiteRule : institutionalRevolutionarySite true true true = true := by decide

example : institutionalRevolutionarySite true true true = true := by decide
example : institutionalRevolutionarySite false true true = false := by decide

/- 原文
第六条　乡镇人民政府、街道办事处在县（市、区）文物主管部门和退役军人工作主管部门的指导下，协助开展本辖区革命遗址遗迹的保护管理工作。
村（居）民委员会协助做好本辖区内革命遗址遗迹保护的相关工作。
-/

/- 村居委会属地协助。村居委会协助本辖区革命遗址遗迹保护相关工作。 -/
def committeeAssistsSiteProtection (villageOrResidentsCommittee ownArea siteProtection : Bool) : Bool :=
  villageOrResidentsCommittee && ownArea && siteProtection

theorem committeeAssistsSiteProtectionRule : committeeAssistsSiteProtection true true true = true := by decide

example : committeeAssistsSiteProtection true true true = true := by decide
example : committeeAssistsSiteProtection true false true = false := by decide

/- 原文
第十一条　对列入革命遗址遗迹保护名录的，由市、县（市、区）人民政府根据其历史价值内涵和现状，依法登记公布为未定级不可移动文物或者认定为市、县级文物保护单位或者申报更高级别的文物保护单位。
-/

/- 名录内遗址的处理途径。对已列入保护名录的遗址，市县级政府依法采取登记公布、认定或申报三项途径之一。 -/
def usesListedSiteProtectionRoute (listed localGovernment registers designates nominates : Bool) : Bool :=
  listed && localGovernment && (registers || designates || nominates)

theorem usesListedSiteProtectionRouteRule : usesListedSiteProtectionRoute true true false false true = true := by decide

example : usesListedSiteProtectionRoute true true false false true = true := by decide
example : usesListedSiteProtectionRoute true true false false false = false := by decide

/- 原文
第十二条　实行革命遗址遗迹保护终身责任追究制，市、县（市、区）人民政府主要负责人对本行政区域内的革命遗址遗迹保护工作负总责，分管负责人负直接责任。
-/

/- 政府主要负责人总责。市县级政府主要负责人对本行政区域内的革命遗址遗迹保护工作负总责。 -/
def hasOverallSiteProtectionResponsibility (principalLocalOfficial ownArea siteProtection : Bool) : Bool :=
  principalLocalOfficial && ownArea && siteProtection

theorem hasOverallSiteProtectionResponsibilityRule : hasOverallSiteProtectionResponsibility true true true = true := by decide

example : hasOverallSiteProtectionResponsibility true true true = true := by decide
example : hasOverallSiteProtectionResponsibility true false true = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市革命遗址遗迹保护条例»
