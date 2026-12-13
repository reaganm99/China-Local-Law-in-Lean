import Std

/- 《济南市优化营商环境条例》
济南市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
-/

namespace LocalLaw.«山东省».«济南市».«济南市优化营商环境条例»

/- 原文
第十三条　禁止违反收费目录清单规定，向市场主体收费或者变相收费。禁止违法强制或者变相强制市场主体参加评比、达标、表彰、培训、考核、考试等活动，禁止向市场主体摊派和强制捐赠。
-/

/- 收费目录清单。禁止违反收费目录清单规定向市场主体收费或者变相收费。 -/
def prohibitedCharge (marketEntity violatesFeeList directCharge disguisedCharge : Bool) : Bool :=
  marketEntity && violatesFeeList && (directCharge || disguisedCharge)

theorem disguisedChargeAgainstListProhibited :
    prohibitedCharge true true false true = true := by
  decide

example : prohibitedCharge true true true false = true := by decide
example : prohibitedCharge true false false true = false := by decide

/- 原文
第三十八条　市、区县优化营商环境工作机构应当组织实施政务服务"好差评"制度，对政务服务质量进行评价，健全评价、反馈、整改、监督工作机制，强化评价数据综合分析和结果应用。
健全政务服务奖惩机制，将政务服务"好差评"情况纳入绩效评价，对在政务服务中不作为、慢作为、乱作为反复被差评、投诉的，依法依规严肃追责。
-/

/- 政务服务差评追责。政务服务中不作为、慢作为、乱作为反复被差评、投诉的，应依法依规追责。 -/
def accountabilityRequired (governmentService omission delay misconduct repeatedPoorRatings repeatedComplaints : Bool) : Bool :=
  governmentService && (omission || delay || misconduct) &&
    (repeatedPoorRatings || repeatedComplaints)

theorem repeatedPoorRatingsForDelay :
    accountabilityRequired true false true false true false = true := by
  decide

example : accountabilityRequired true true false false false true = true := by decide
example : accountabilityRequired true false true false false false = false := by decide

/- 原文
第四十二条　深化综合行政执法改革，最大限度减少不必要的行政执法检查事项。除法律、法规和规章另有规定外，同一部门对市场主体实施的多项行政执法检查能够合并进行的，应当合并进行;多个部门对同一市场主体实施行政执法检查的，由同级司法行政部门协调，明确由一个部门组织实施联合检查，检查结果互认共享。
-/

/- 合并与联合检查。无法律、法规或规章另行规定时，同部门对市场主体实施的可合并多项检查应当合并，多部门对同一市场主体检查应当协调联合检查。 -/
def mustMergeInspections (exception sameDepartment multipleInspections canMerge : Bool) : Bool :=
  !exception && sameDepartment && multipleInspections && canMerge

def mustCoordinateJointInspection (exception multipleDepartments sameMarketEntity : Bool) : Bool :=
  !exception && multipleDepartments && sameMarketEntity

theorem jointInspectionRequiredByDefault :
    mustCoordinateJointInspection false true true = true := by
  decide

example : mustMergeInspections false true true true = true := by decide
example : mustMergeInspections false true true false = false := by decide
example : mustCoordinateJointInspection true true true = false := by decide

end LocalLaw.«山东省».«济南市».«济南市优化营商环境条例»
