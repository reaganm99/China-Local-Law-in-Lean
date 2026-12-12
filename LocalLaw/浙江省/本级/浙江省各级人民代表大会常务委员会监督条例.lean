import Std

/- 《浙江省各级人民代表大会常务委员会监督条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
-/

namespace LocalLaw.«浙江省».«本级».«浙江省各级人民代表大会常务委员会监督条例»

/- 原文
第四十二条　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以依法组织关于特定问题的调查委员会。
-/

/- 常务委员会依法组织关于特定问题的调查委员会。事项属于常务委员会职权范围、需要作出决议或决定、有关重大事实不清三项均具备时，本条授予依法组织调查委员会的权限 -/
def art42MayOrganizeInquiry (inJurisdiction needsDecision materialFactsUnclear : Bool) :
    Bool :=
  inJurisdiction && needsDecision && materialFactsUnclear

theorem outsideJurisdictionPrecludesArticle42Authorization
    (needsDecision materialFactsUnclear : Bool) :
    art42MayOrganizeInquiry false needsDecision materialFactsUnclear = false := rfl

example : art42MayOrganizeInquiry true true true = true := by decide
example : art42MayOrganizeInquiry true true false = false := by decide

/- 原文
第五十二条　常务委员会行使监督职权中的下列事项，应当向本级人民代表大会代表通报并向社会公布：
（一）常务委员会年度监督工作计划；
（二）常务委员会听取的专项工作报告、财政经济的有关报告、执法检查报告及审议意见；
（三）常务委员会作出的决议；
（四）人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况的报告；
（五）其他应当通报并公布的事项。
-/

/- 常务委员会行使监督职权中的事项通报与公布。年度计划、所听取的有关报告及审议意见、决议、有关机关处理或执行情况的报告，以及其他应当通报并公布的事项，均触发本级人大代表通报和社会公布两项义务 -/
inductive Art52Matter where
  | annualOversightPlan
  | reportsHeardOrDeliberationOpinions
  | standingCommitteeResolution
  | handlingOrImplementationReport
  | other (requiredToDisclose : Bool)

def art52Disclosures (matter : Art52Matter) : Bool × Bool :=
  match matter with
  | .other requiredToDisclose => (requiredToDisclose, requiredToDisclose)
  | _ => (true, true)

theorem oversightResolutionRequiresBothDisclosures :
    art52Disclosures .standingCommitteeResolution = (true, true) := rfl

example : art52Disclosures .annualOversightPlan = (true, true) := by decide
example : art52Disclosures (.other false) = (false, false) := by decide

end LocalLaw.«浙江省».«本级».«浙江省各级人民代表大会常务委员会监督条例»
