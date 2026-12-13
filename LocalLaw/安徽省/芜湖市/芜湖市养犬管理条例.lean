import Std

/- 《芜湖市养犬管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市养犬管理条例»

/- 原文
第二十一条　犬只收留所应当收留下列犬只：
（一）弃养犬只；
（二）无主犬只；
（三）没收的犬只。
-/

/- 犬只收留所的收留义务。弃养、无主、没收三种情形任一成立即负有收留义务 -/
def dogShelterRequired (abandoned ownerless confiscated : Bool) : Bool :=
  abandoned || ownerless || confiscated

theorem mustShelterOwnerlessDog (confiscated : Bool) :
    dogShelterRequired false true confiscated = true := by
  rfl

example : dogShelterRequired false false true = true := by decide
example : dogShelterRequired false false false = false := by decide

/- 原文
第三十六条　养犬管理相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处理。
-/

/- 养犬管理人员的责任处理。养犬管理部门或工作人员实施所列失职行为时，依法处理直接负责的主管人员或其他直接责任人员 -/
def dogAdministrationHandling (abuse neglect favoritism supervisor otherDirect : Bool) : Bool :=
  (abuse || neglect || favoritism) && (supervisor || otherDirect)

theorem directlyResponsiblePersonHandled (abuse neglect favoritism supervisor : Bool)
    (misconduct : (abuse || neglect || favoritism) = true) :
    dogAdministrationHandling abuse neglect favoritism supervisor true = true := by
  simp [dogAdministrationHandling, misconduct]

example : dogAdministrationHandling false true false false true = true := by decide
example : dogAdministrationHandling true false false false false = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市养犬管理条例»


/- 《芜湖市养犬管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市养犬管理条例».Extra23

/- 原文
第二十三条　收留的无主犬只，经农业农村部门检疫合格的，犬只收留所可以向社会公告领养，犬只领养人应当按照本条例的规定办理养犬登记。
-/

/- 收留无主犬只的领养公告与登记。收留的无主犬经农业农村部门检疫合格后，收留所可以向社会公告领养。领养人应依条例登记。 -/
def mayAnnounceAdoption(shelter shelteredOwnerless passedDepartmentQuarantine : Bool) : Bool :=
  shelter && shelteredOwnerless && passedDepartmentQuarantine

def adoptionRegistrationRequired (isAdopter : Bool) : Prop := isAdopter = true

theorem announcement_requires_clearance (shelter shelteredOwnerless : Bool) :
    mayAnnounceAdoption shelter shelteredOwnerless false = false := by
  simp [mayAnnounceAdoption]

example : mayAnnounceAdoption true true true = true := by decide
example : mayAnnounceAdoption true false true = false := by decide
example : adoptionRegistrationRequired true := by rfl
example : ¬ adoptionRegistrationRequired false := by simp [adoptionRegistrationRequired]

/- 原文
第二十七条　从事犬只诊疗和经营活动的单位和个人，发现犬只患有或者疑似患有狂犬病等疫病的，应当按照动物防疫法的相关规定报告并采取控制措施。
-/

/- 发现患病或疑似患病犬只后的法定义务。从事犬只诊疗或经营活动的单位和个人发现犬只患有或疑似患有狂犬病等疫病时，应依动物防疫法报告并采取控制措施。 -/
def animalDiseaseDuties(isUnit isIndividual treatsDogs tradesDogs foundDisease foundSuspectedDisease : Bool) : Prop :=
  ((isUnit || isIndividual) && (treatsDogs || tradesDogs) &&
    (foundDisease || foundSuspectedDisease)) = true

def animalDiseaseCompliance (dutiesApply reportedUnderLaw tookControlMeasuresUnderLaw : Prop) : Prop :=
  dutiesApply → reportedUnderLaw ∧ tookControlMeasuresUnderLaw

theorem suspicion_triggers_both_duties (u i t b : Bool) (hActor : (u || i) = true)
    (hActivity : (t || b) = true) (reported controlled : Prop)
    (hCompliance : animalDiseaseCompliance (animalDiseaseDuties u i t b false true) reported controlled) :
    reported ∧ controlled := by
  apply hCompliance
  simp [animalDiseaseDuties, hActor, hActivity]

example : animalDiseaseDuties false true false true false true := by rfl
example : ¬ animalDiseaseDuties true false false false true false := by simp [animalDiseaseDuties]
example : ¬ animalDiseaseCompliance (animalDiseaseDuties true false true false true false) True False := by
  intro h
  exact (h (by rfl)).2

end LocalLaw.«安徽省».«芜湖市».«芜湖市养犬管理条例».Extra23
