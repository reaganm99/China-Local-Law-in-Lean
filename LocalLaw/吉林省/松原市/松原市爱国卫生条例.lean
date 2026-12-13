import Std

/- 《松原市爱国卫生条例》
松原市人民代表大会常务委员会 · 索引公布日 2022-05-12，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
-/

namespace LocalLaw.«吉林省».«松原市».«松原市爱国卫生条例»

/- 原文
第十一条　市、县（市、区）爱卫会办公室（以下简称爱卫办）是爱卫会常设办事机构，在政府或本级卫生健康部门设置，具体承担同级爱卫会日常工作。机关、团体、企事业单位和其他组织的爱国卫生组织或者人员，负责本单位的爱国卫生工作。乡镇人民政府、街道办事处设立爱国卫生组织，负责本辖区的爱国卫生工作。
-/

/- 市、县（市、区）爱卫会办公室的设置。爱卫办可以设置在政府或本级卫生健康部门，并承担同级爱卫会日常工作。 -/
inductive HealthCampaignOfficeHost where
  | government | sameLevelHealthDepartment | other

def healthCampaignOfficeComplies (host : HealthCampaignOfficeHost) (sameLevelDailyWork : Bool) : Bool :=
  match host with
  | .government | .sameLevelHealthDepartment => sameLevelDailyWork
  | .other => false

theorem office_requires_same_level_daily_work (host : HealthCampaignOfficeHost) :
    healthCampaignOfficeComplies host false = false := by cases host <;> rfl

example : healthCampaignOfficeComplies .sameLevelHealthDepartment true = true := rfl
example : healthCampaignOfficeComplies .other true = false := rfl

/- 原文
第三十九条　市、县（市、区）爱卫会成员单位有下列情形之一的，予以通报批评，责令限期改正；情节严重的，应当依法建议有关部门对该单位、单位负责人或直接责任人追责：
(一)不履行爱国卫生职责和义务的；
(二)对监督、检查中发现的问题不予以整改的；
(三)违反本条例的其他行为的。
有关部门对市、县（市、区）爱卫会提出的处理建议，应当及时办理并反馈办理结果。
-/

/- 市、县（市、区）爱卫会成员单位责任。成员单位未履责、未整改或存在其他条例违规时，予以通报批评并责令限期改正。情节严重时另依法提出追责建议。 -/
def healthCampaignResponses
    (member failedDuty failedRectification otherViolation serious : Bool) :
    Bool × Bool × Bool :=
  let violation := member && (failedDuty || failedRectification || otherViolation)
  (violation, violation, violation && serious)

theorem serious_violation_triggers_all_responses (a b c : Bool)
    (violation : (a || b || c) = true) :
    healthCampaignResponses true a b c true = (true, true, true) := by
  simp [healthCampaignResponses, violation]

example : healthCampaignResponses true false true false true = (true, true, true) := by decide
example : healthCampaignResponses true true false false false = (true, true, false) := by decide
example : healthCampaignResponses false true true true true = (false, false, false) := by decide

end LocalLaw.«吉林省».«松原市».«松原市爱国卫生条例»


/- 《松原市爱国卫生条例》
松原市人民代表大会常务委员会 · 索引公布日 2022-05-12，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
-/

namespace LocalLaw.«吉林省».«松原市».«松原市爱国卫生条例».Extra15

/- 原文
第十五条　在发生传染病疫情、突发公共卫生事件和重大自然灾害时，爱卫会应当积极组织动员群众参与爱国卫生工作，落实群防群治措施。
-/

/- 事件触发的组织动员义务。传染病疫情、突发公共卫生事件或重大自然灾害发生时，爱卫会应当组织动员群众参与爱国卫生工作并落实群防群治措施 -/
def committeeDutyMet (epidemic publicHealthEmergency majorDisaster mobilized
    collectiveMeasuresImplemented : Bool) : Bool :=
  !(epidemic || publicHealthEmergency || majorDisaster) ||
    (mobilized && collectiveMeasuresImplemented)

theorem majorDisasterTriggersBothDuties (mobilized collectiveMeasuresImplemented : Bool) :
    committeeDutyMet false false true mobilized collectiveMeasuresImplemented =
      (mobilized && collectiveMeasuresImplemented) := by
  rfl

example : committeeDutyMet false true false true true = true := by decide
example : committeeDutyMet true false false true false = false := by decide
example : committeeDutyMet false false true false true = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市爱国卫生条例».Extra15
