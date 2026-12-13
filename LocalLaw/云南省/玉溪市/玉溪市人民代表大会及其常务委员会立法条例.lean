import Std

/- 《玉溪市人民代表大会及其常务委员会立法条例》
玉溪市人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
-/

namespace LocalLaw.«云南省».«玉溪市».«玉溪市人民代表大会及其常务委员会立法条例»

/- 原文
第二条　市人民代表大会及其常务委员会地方性法规的制定、修改和废止，适用本条例。
-/

/- 地方性法规立法程序适用范围。市人大及其常委会制定、修改或废止地方性法规适用本条例。 -/
def legislativeOrdinanceApplies (cityLegislature enactment amendment repeal : Bool) : Bool :=
  cityLegislature && (enactment || amendment || repeal)

theorem legislativeOrdinanceApplies_rule (cityLegislature enactment amendment repeal : Bool) :
    legislativeOrdinanceApplies cityLegislature enactment amendment repeal = (cityLegislature && (enactment || amendment || repeal)) := rfl

example : legislativeOrdinanceApplies true false false true = true := by decide
example : legislativeOrdinanceApplies false true false false = false := by decide

/- 原文
第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。
-/

/- 有关委员会审议研究职权。按法定职权开展地方性法规案的审议与研究。 -/
def committeeBillActivities (lawfulDeliberation lawfulResearch : Bool) : Bool :=
  lawfulDeliberation && lawfulResearch

theorem committeeBillActivities_rule (lawfulDeliberation lawfulResearch : Bool) :
    committeeBillActivities lawfulDeliberation lawfulResearch = (lawfulDeliberation && lawfulResearch) := rfl

example : committeeBillActivities true true = true := by decide
example : committeeBillActivities true false = false := by decide

/- 原文
第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的地方性法规项目，一般不列入常务委员会会议议程。
-/

/- 法案列入常委会会议议程的一般规则。进入议程的一般条件是项目已列入年度立法计划。 -/
def ordinaryAgendaEligibility (inAnnualPlan seeksAgendaEntry : Bool) : Bool :=
  !seeksAgendaEntry || inAnnualPlan

theorem ordinaryAgendaEligibility_rule (inAnnualPlan seeksAgendaEntry : Bool) :
    ordinaryAgendaEligibility inAnnualPlan seeksAgendaEntry = (!seeksAgendaEntry || inAnnualPlan) := rfl

example : ordinaryAgendaEligibility true true = true := by decide
example : ordinaryAgendaEligibility false true = false := by decide

/- 原文
第二十九条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。
-/

/- 分组审议意见简报。全面准确记录分组意见，整理成简报并发送会议和有关委员会。 -/
def groupDeliberationBrief (completeAccurateRecords briefPrepared sentToMeeting sentToCommittees : Bool) : Bool :=
  completeAccurateRecords && briefPrepared && sentToMeeting && sentToCommittees

theorem groupDeliberationBrief_rule (completeAccurateRecords briefPrepared sentToMeeting sentToCommittees : Bool) :
    groupDeliberationBrief completeAccurateRecords briefPrepared sentToMeeting sentToCommittees = (completeAccurateRecords && briefPrepared && sentToMeeting && sentToCommittees) := rfl

example : groupDeliberationBrief true true true true = true := by decide
example : groupDeliberationBrief true true true false = false := by decide

/- 原文
第三十八条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 第三次及以上审议程序。审议次数达到三次即适用本条规定的报告和分组审议程序。 -/
def laterReadingProcedureApplies (reading : Nat) : Bool :=
  3 ≤ reading |> decide

theorem laterReadingProcedureApplies_rule (reading : Nat) :
    laterReadingProcedureApplies reading = (3 ≤ reading |> decide) := rfl

example : laterReadingProcedureApplies 3 = true := by decide
example : laterReadingProcedureApplies 2 = false := by decide

/- 原文
第四十一条　报请批准的地方性法规，省人民代表大会常务委员会审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 退回修改后的重新报请批准。根据省常委会意见审改及报告，经主任会议决定和市人大或常委会审议通过，再报批。 -/
def returnedRegulationReadyForResubmission (provincialFeedbackAddressed reportPrepared chairpersonsMeetingDecided cityLegislaturePassed : Bool) : Bool :=
  provincialFeedbackAddressed && reportPrepared && chairpersonsMeetingDecided && cityLegislaturePassed

theorem returnedRegulationReadyForResubmission_rule (provincialFeedbackAddressed reportPrepared chairpersonsMeetingDecided cityLegislaturePassed : Bool) :
    returnedRegulationReadyForResubmission provincialFeedbackAddressed reportPrepared chairpersonsMeetingDecided cityLegislaturePassed = (provincialFeedbackAddressed && reportPrepared && chairpersonsMeetingDecided && cityLegislaturePassed) := rfl

example : returnedRegulationReadyForResubmission true true true true = true := by decide
example : returnedRegulationReadyForResubmission true true true false = false := by decide

/- 原文
第四十四条　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。常务委员会对地方性法规的解释同地方性法规具有同等效力。
-/

/- 市地方性法规解释效力。本市人大及其常委会制定的地方性法规由常委会解释，解释同法规具有同等效力。 -/
def interpretationHasEqualEffect (cityLocalRegulation standingCommitteeInterprets : Bool) : Bool :=
  cityLocalRegulation && standingCommitteeInterprets

theorem interpretationHasEqualEffect_rule (cityLocalRegulation standingCommitteeInterprets : Bool) :
    interpretationHasEqualEffect cityLocalRegulation standingCommitteeInterprets = (cityLocalRegulation && standingCommitteeInterprets) := rfl

example : interpretationHasEqualEffect true true = true := by decide
example : interpretationHasEqualEffect true false = false := by decide

/- 原文
第五十一条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。
-/

/- 区域协同立法。市人大及其常委会按区域协调发展需要，可会同有关设区的市、自治州人大及其常委会开展协同立法。 -/
def regionalLegislationPermitted (regionalDevelopmentNeed eligiblePartner : Bool) : Bool :=
  regionalDevelopmentNeed && eligiblePartner

theorem regionalLegislationPermitted_rule (regionalDevelopmentNeed eligiblePartner : Bool) :
    regionalLegislationPermitted regionalDevelopmentNeed eligiblePartner = (regionalDevelopmentNeed && eligiblePartner) := rfl

example : regionalLegislationPermitted true true = true := by decide
example : regionalLegislationPermitted true false = false := by decide

/- 原文
第五十五条　本条例自公布之日起施行。
-/

/- 施行日期边界。按档案公布日2025年4月1日开始施行，日期参数采用有效公历日的年月日编码。 -/
def onOrAfterPromulgation (date : Nat) : Bool :=
  20250401 ≤ date |> decide

theorem onOrAfterPromulgation_rule (date : Nat) :
    onOrAfterPromulgation date = (20250401 ≤ date |> decide) := rfl

example : onOrAfterPromulgation 20250401 = true := by decide
example : onOrAfterPromulgation 20250331 = false := by decide

end LocalLaw.«云南省».«玉溪市».«玉溪市人民代表大会及其常务委员会立法条例»
