import Std

/- 《江苏省通榆河水污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
-/

namespace LocalLaw.«江苏省».«本级».«江苏省通榆河水污染防治条例»

/- 原文
第二十一条　对超过规定的重点水污染物排放总量控制指标或者未完成水生态环境质量目标的地区，省生态环境主管部门应当会同有关部门约谈该地区人民政府的主要负责人，并暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。约谈整改情况应当向社会公开。
-/

/- 地区环境目标与新增重点水污染物排放项目审批。超总量指标或未完成质量目标的地区触发约谈，且新增重点水污染物排放总量的建设项目环评文件暂停审批。 -/
def interviewDue (exceedsLimit missedTarget : Prop) : Prop :=
  exceedsLimit ∨ missedTarget

def reviewSuspended (exceedsLimit missedTarget addsDischarge : Prop) : Prop :=
  interviewDue exceedsLimit missedTarget ∧ addsDischarge

theorem missedTargetSuspendsAddedDischargeReview
    (exceedsLimit missedTarget addsDischarge : Prop)
    (missed : missedTarget) (adds : addsDischarge) :
    reviewSuspended exceedsLimit missedTarget addsDischarge :=
  ⟨Or.inr missed, adds⟩

example : reviewSuspended True False True := by
  unfold reviewSuspended interviewDue
  decide

example : interviewDue True False ∧ ¬ reviewSuspended True False False := by
  unfold reviewSuspended interviewDue
  decide

/- 原文
第四十六条　沿线地区县级以上地方人民政府违反本条例规定，未完成地表水生态环境质量达标责任制以及行政区界上下游水体断面水质交接责任制所规定的地表水生态环境质量目标的，由上级人民政府给予通报；造成环境污染或者水环境功能退化的，对有关责任人依法给予处分或者处理。
-/

/- 沿线地区县级以上地方人民政府的地表水生态环境质量目标责任。违反条例并未完成相应责任制所规定的地表水生态环境质量目标时由上级政府通报，造成环境污染或水环境功能退化时依法处分或处理有关责任人。 -/
def reportDue (violatedRegulation missedRequiredTarget : Prop) : Prop :=
  violatedRegulation ∧ missedRequiredTarget

def personnelActionDue
    (violatedRegulation missedRequiredTarget causedPollution causedDegradation : Prop) : Prop :=
  reportDue violatedRegulation missedRequiredTarget ∧ (causedPollution ∨ causedDegradation)

theorem degradationTriggersPersonnelAction
    (violatedRegulation missedRequiredTarget causedPollution causedDegradation : Prop)
    (report : reportDue violatedRegulation missedRequiredTarget)
    (degradation : causedDegradation) :
    personnelActionDue violatedRegulation missedRequiredTarget causedPollution causedDegradation :=
  ⟨report, Or.inr degradation⟩

example : personnelActionDue True True True False := by
  unfold personnelActionDue reportDue
  decide

example : reportDue True True ∧ ¬ personnelActionDue True True False False := by
  unfold personnelActionDue reportDue
  decide

end LocalLaw.«江苏省».«本级».«江苏省通榆河水污染防治条例»
