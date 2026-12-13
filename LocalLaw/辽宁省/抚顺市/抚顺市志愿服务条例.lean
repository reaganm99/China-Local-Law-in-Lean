import Std

/- 《抚顺市志愿服务条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128191b8259e8
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市志愿服务条例»

/- 原文
第十二条　符合以下条件的人员，经向志愿者组织提出申请和志愿者组织同意，可以登记成为志愿者：
（一）自愿从事志愿服务；
（二）具备与志愿服务相应的健康条件；
（三）具有相应的体能和服务技能；
（四）遵守国家法律。
-/

/- 第十二条登记条件。登记许可要求申请、组织同意及四项服务和守法条件 -/
def VolunteerRegistration (willing healthy fitAndSkilled lawAbiding applied consented : Prop) : Prop :=
  willing ∧ healthy ∧ fitAndSkilled ∧ lawAbiding ∧ applied ∧ consented

theorem registrationRequiresConsent {willing healthy fitAndSkilled lawAbiding applied consented : Prop}
    (h : VolunteerRegistration willing healthy fitAndSkilled lawAbiding applied consented) :
    consented :=
  h.2.2.2.2.2

example : VolunteerRegistration True True True True True True := by
  unfold VolunteerRegistration
  decide

example : ¬ VolunteerRegistration True True True True True False := by
  unfold VolunteerRegistration
  decide

/- 原文
第十八条　对违反本条例及市志愿服务联合会章程的注册志愿者，情节严重的可以撤销其注册志愿者资格。
-/

/- 第十八条撤销资格条件。注册志愿者违反条例及章程并且情节严重时，可以撤销资格 -/
def VolunteerRevocation (registered violatedOrdinance violatedCharter serious : Prop) : Prop :=
  registered ∧ violatedOrdinance ∧ violatedCharter ∧ serious

theorem noRevocationWithoutSeriousness {registered violatedOrdinance violatedCharter serious : Prop}
    (h : ¬ serious) : ¬ VolunteerRevocation registered violatedOrdinance violatedCharter serious :=
  fun eligible => h eligible.2.2.2

example : VolunteerRevocation True True True True := by
  unfold VolunteerRevocation
  decide

example : ¬ VolunteerRevocation True True True False := by
  unfold VolunteerRevocation
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市志愿服务条例»
