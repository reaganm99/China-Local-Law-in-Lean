import Std

/- 《杭州市精神卫生条例》
杭州市人民代表大会常务委员会 · 索引公布日 2016-10-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市精神卫生条例»

/- 原文
第六条　精神障碍患者病愈后，在入学、考试、就业等方面依法享有与其他公民平等的权利。
精神障碍患者病愈后，在劳动关系存续期间或者聘用合同期内，其所在单位应当为其安排适当的工种和岗位，在待遇和福利等方面不得歧视。
有劳动能力的精神障碍患者病愈后有权参加各种形式的职业技能培训，提高就业能力。公共职业介绍机构、残疾人联合会应当为其提供就业培训和推荐就业服务。
-/

/- 病愈人员的岗位安排和待遇保障。病愈后仍处于劳动关系存续期间或者聘用合同期内的，所在单位须安排适当工种和岗位，待遇福利不得歧视 -/
def workplaceDutiesApply (recovered employmentContinues appointmentActive : Bool) : Bool :=
  recovered && (employmentContinues || appointmentActive)

theorem activeAppointmentAfterRecovery (employmentContinues : Bool) :
    workplaceDutiesApply true employmentContinues true = true := by
  cases employmentContinues <;> decide

example : workplaceDutiesApply true true false = true := by decide
example : workplaceDutiesApply false true true = false ∧
    workplaceDutiesApply true false false = false := by decide

/- 原文
第二十九条　住院治疗的精神障碍患者的通信、受探视权利受法律保护。因病情或者治疗需要有必要对其通信、受探视的权利加以限制时，精神科执业医师应当征得精神障碍患者或者其监护人的同意，并记入病历。
-/

/- 住院人员通信和探视权利的限制程序。在本条所述确有必要限制的前提下，应取得本人或监护人同意并记入病历 -/
def restrictionProcedureMet (patientConsents guardianConsents recorded : Bool) : Bool :=
  (patientConsents || guardianConsents) && recorded

theorem noConsentFailsRestrictionProcedure (recorded : Bool) :
    restrictionProcedureMet false false recorded = false := by
  cases recorded <;> decide

example : restrictionProcedureMet false true true = true := by decide
example : restrictionProcedureMet true false false = false ∧
    restrictionProcedureMet false false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市精神卫生条例»
