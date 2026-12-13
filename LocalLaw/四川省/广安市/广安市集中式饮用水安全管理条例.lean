import Std

/- 《广安市集中式饮用水安全管理条例》
广安市人民代表大会常务委员会 · 索引公布日 2017-09-30，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
-/

namespace LocalLaw.«四川省».«广安市».«广安市集中式饮用水安全管理条例»

/- 原文
第二条　本条例所称集中式饮用水，是指从水源地集中取水，经供水企业统一净化和消毒后，进入输水管网送至用户且日供水规模达到一百立方米或者供水人口一千人以上的饮用水。
集中式饮用水安全包括水质安全和水量安全。水质安全是指集中式饮用水水源、出厂水和管网末梢水水质符合国家饮用水相关卫生标准；水量安全是指集中式饮用水水量能够持续、稳定满足居民生活用水需求。
-/

/- 规模条件。集中式饮用水日供水量达一百立方米或者供水人口一千人以上。 -/
def art2 (dailyVolume population : Nat) : Bool :=
  decide (100 ≤ dailyVolume ∨ 1000 ≤ population)
theorem scaleMeetsEitherThreshold : art2 99 1000 = true := by decide
example : art2 100 999 = true := by decide
example : art2 99 999 = false := by decide

/- 原文
第十九条　市、县级环境保护和水行政主管部门应当会同供水企业，根据国家有关规定和监测规范的要求，对集中式饮用水水源地水质进行实时监测，发现水质不符合国家相关标准的，供水企业应当立即启动应急预案，并将实际情况及时上报当地人民政府及相关部门。
-/

/- 异常报告。不达相关标准时，供水企业应及时向当地政府及相关部门报告。 -/
def art19 (belowNationalStandard timelyReport : Bool) : Bool :=
  !belowNationalStandard || timelyReport
theorem art19TriggeredDuty : art19 true false = false := by decide
example : art19 true true = true := by decide
example : art19 true false = false := by decide

/- 原文
第二十条　集中式饮用水水源的保护除遵守本条例规定外，法律、法规已有相应规定的，从其规定。
-/

/- 规范适用。法律法规已有相应规定时从其规定。 -/
def art20 (otherLegalRuleExists appliesOtherLegalRule : Bool) : Bool :=
  !otherLegalRuleExists || appliesOtherLegalRule
theorem art20TriggeredDuty : art20 true false = false := by decide
example : art20 true true = true := by decide
example : art20 true false = false := by decide

/- 原文
第二十一条　从事集中式饮用水生产供应的企业，依法取得公共供水特许经营、取水许可和卫生许可证后，方可开展生产经营活动。
-/

/- 生产经营许可。开展生产经营前需依法取得公共供水特许经营、取水许可及卫生许可证。 -/
def art21 (publicSupplyFranchise withdrawalPermit healthPermit : Bool) : Bool :=
  publicSupplyFranchise && withdrawalPermit && healthPermit
theorem art21AllConditions : art21 true true true = true := by decide
example : art21 true true true = true := by decide
example : art21 false true true = false := by decide

/- 原文
第三十五条　违反本条例第二十七条第一款规定，城市供水企业未建立完整档案的，由城市管理行政执法部门给予警告，责令限期改正，并处五百元以上五千元以下的罚款；逾期不改的，处五千元以上一万元以下的罚款。
村镇供水企业未建立完整档案的，由水行政主管部门给予警告，责令限期改正，并处五百元以上五千元以下的罚款；逾期不改的，处五千元以上一万元以下的罚款。
-/

/- 档案责任。供水企业未建完整档案时触发警告和责令限期改正。 -/
def art35 (incompleteArchives warningAndCorrectionDeadline : Bool) : Bool :=
  !incompleteArchives || warningAndCorrectionDeadline
theorem art35TriggeredDuty : art35 true false = false := by decide
example : art35 true true = true := by decide
example : art35 true false = false := by decide

/- 原文
第三十八条　本市行政区域内有权机关、有关单位应当对于因集中式饮用水水源受到污染、众多消费者合法权益等社会公共利益受到损害而提起的诉讼，依法予以支持和配合。
-/

/- 诉讼支持。因水源污染及公共利益受损提起诉讼时有权机关及有关单位依法支持配合。 -/
def art38 (coveredPublicInterestLawsuit lawfulSupportAndCooperation : Bool) : Bool :=
  !coveredPublicInterestLawsuit || lawfulSupportAndCooperation
theorem art38TriggeredDuty : art38 true false = false := by decide
example : art38 true true = true := by decide
example : art38 true false = false := by decide

/- 原文
第三十九条　本条例自2018年1月1日起施行。
PAGE
— 2 —
-/

/- 施行起点。自2018年1月1日起施行。 -/
def art39 (date : Nat) : Bool := decide (20180101 ≤ date)
theorem commencementBoundary : art39 20180101 = true := by decide
example : art39 20180102 = true := by decide
example : art39 20171231 = false := by decide

end LocalLaw.«四川省».«广安市».«广安市集中式饮用水安全管理条例»
