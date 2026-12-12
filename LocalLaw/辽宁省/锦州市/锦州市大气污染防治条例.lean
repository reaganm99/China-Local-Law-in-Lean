import Std

/- 《锦州市大气污染防治条例》
锦州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市大气污染防治条例»

/- 原文
第七条　任何单位和个人有权对污染大气环境的行为、不依法履行监督管理职责的行为进行举报。
市人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当公布举报电话、电子邮箱等，保证举报渠道畅通，方便公众举报。
接受举报的机关应当及时处理并对举报人的相关信息予以保密；对实名举报的，应当反馈处理结果等情况。
举报人举报所在单位的，该单位不得以解除、变更劳动合同、聘用合同，或者以其他方式对举报人进行打击报复。
-/

/- 接受大气环境举报的机关。接受举报后须及时处理并保密；实名举报还须反馈处理结果等情况。 -/
def reportHandlingSatisfied (named timely confidential feedback : Bool) : Bool :=
  timely && confidential && (!named || feedback)

theorem named_report_requires_feedback :
    reportHandlingSatisfied true true true false = false := rfl

example : reportHandlingSatisfied false true true false = true := rfl
example : reportHandlingSatisfied true true true true = true := rfl
example : reportHandlingSatisfied false true false true = false := rfl

/- 原文
第九条　向大气排放污染物的企业事业单位和其他生产经营者，应当保持大气污染物防治设施的正常使用，不得擅自拆除、闲置。
-/

/- 向大气排放污染物的企业事业单位和其他生产经营者。保持防治设施正常使用，且无擅自拆除、闲置；擅自与否由事实输入。 -/
def facilityUseSatisfied (normalUse unauthorizedRemoval unauthorizedIdling : Bool) : Bool :=
  normalUse && !unauthorizedRemoval && !unauthorizedIdling

theorem unauthorized_idling_precludes_compliance (removal : Bool) :
    facilityUseSatisfied true removal true = false := by
  cases removal <;> rfl

example : facilityUseSatisfied true false false = true := rfl
example : facilityUseSatisfied true true false = false := rfl

/- 原文
第十条　市、县（市、区）人民政府应当组织、协调、督促有关部门依法履行大气环境保护监督管理职责。
对重大的大气环境违法案件或者突出的大气污染问题，查处不力或者社会反映强烈的，市人民政府生态环境主管部门应当按照有关规定重点督办，并向社会公开督办情况。
-/

/- 市政府生态环境主管部门的重点督办。重大环境违法案件或突出污染问题，且查处不力或社会反映强烈时，触发依法重点督办及公开督办情况的义务；具体规定由外部确定。 -/
def oversightRequired (majorCase prominentProblem weakEnforcement strongPublicReaction : Bool) :
    Bool :=
  (majorCase || prominentProblem) && (weakEnforcement || strongPublicReaction)

theorem prominent_problem_and_public_concern_trigger_oversight :
    oversightRequired false true false true = true := rfl

example : oversightRequired true false true false = true := rfl
example : oversightRequired true false false false = false := rfl
example : oversightRequired false false true true = false := rfl

/- 原文
第十一条　市人民政府可以划定高污染燃料禁燃区，并根据大气环境质量改善要求逐步扩大范围。划定的高污染燃料禁燃区应当向社会公布并按照规定备案。
-/

/- 市人民政府已划定的高污染燃料禁燃区。划定后应向社会公布并按规定备案；按规定备案由外部规则确定。 -/
def designationProcedureSatisfied (designated published filedAsRequired : Bool) : Bool :=
  !designated || (published && filedAsRequired)

theorem publication_alone_insufficient_after_designation :
    designationProcedureSatisfied true true false = false := rfl

example : designationProcedureSatisfied true true true = true := rfl
example : designationProcedureSatisfied true false true = false := rfl
example : designationProcedureSatisfied false false false = true := rfl

/- 原文
第十九条　本条例所称县（市、区）人民政府包括具有社会管理职能的国家级经济技术开发区管理委员会、高新技术产业开发区管理委员会。但法律、法规规定应当由县级人民政府履行的职责，依照相关规定执行。
-/

/- 两类开发区管理委员会的职责适用。两类管理委员会须具有社会管理职能；法律法规规定县级政府履行的职责，从其规定。 -/
def committeeCoveredForDuty (listedCommittee socialManagement statutoryCountyDuty : Bool) :
    Bool :=
  listedCommittee && socialManagement && !statutoryCountyDuty

theorem statutory_county_duties_follow_other_provisions :
    committeeCoveredForDuty true true true = false := rfl

example : committeeCoveredForDuty true true false = true := rfl
example : committeeCoveredForDuty true false false = false := rfl
example : committeeCoveredForDuty false true false = false := rfl

end LocalLaw.«辽宁省».«锦州市».«锦州市大气污染防治条例»
