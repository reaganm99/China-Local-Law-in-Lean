import Std

/- 《石家庄市养犬管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2022-04-03，施行日 2022-06-15
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市养犬管理条例»

/- 原文
第七条　任何单位和个人有权对违反本条例的行为进行劝阻、举报和投诉。
相关部门应当公布举报、投诉方式，及时登记和处理举报、投诉信息，并为举报人、投诉人保密。
-/

/- 举报和投诉的登记处理与保密。相关部门应及时登记处理违反条例的举报和投诉并为举报人和投诉人保密 -/
inductive PublicAction where
  | dissuasion
  | report
  | complaint

def requiredFollowup : PublicAction → Bool × Bool × Bool
  | .dissuasion => (false, false, false)
  | .report | .complaint => (true, true, true)

theorem report_and_complaint_require_followup (action : PublicAction)
    (submitted : action = .report ∨ action = .complaint) :
    requiredFollowup action = (true, true, true) := by
  rcases submitted with h | h
  · simp [h, requiredFollowup]
  · simp [h, requiredFollowup]

example : requiredFollowup .complaint = (true, true, true) := by decide
example : requiredFollowup .dissuasion = (false, false, false) := by decide

/- 原文
第五十条　盲人、肢体重残人士携带的导盲犬、扶助犬，不受本条例关于禁养犬、禁止携带犬只进入有关场所和乘坐公共交通工具的限制。
-/

/- 导盲犬和扶助犬的例外。盲人携带导盲犬或肢体重残人士携带扶助犬时免受禁养犬、场所进入及公共交通三类限制 -/
inductive DogRestriction where
  | prohibitedDog
  | premises
  | publicTransport

def assistanceDogExempt (blind guideDog severePhysicalDisability assistanceDog : Bool)
    (_restriction : DogRestriction) : Bool :=
  (blind && guideDog) || (severePhysicalDisability && assistanceDog)

theorem qualified_pair_exempt_from_all_three
    (blind guideDog severePhysicalDisability assistanceDog : Bool)
    (paired : (blind = true ∧ guideDog = true) ∨
      (severePhysicalDisability = true ∧ assistanceDog = true))
    (restriction : DogRestriction) :
    assistanceDogExempt blind guideDog severePhysicalDisability assistanceDog restriction = true := by
  rcases paired with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · simp [assistanceDogExempt, h₁, h₂]
  · simp [assistanceDogExempt, h₁, h₂]

example : assistanceDogExempt false false true true .publicTransport = true := by decide
example : assistanceDogExempt true false false true .premises = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市养犬管理条例»


/- 《石家庄市养犬管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2022-04-03，施行日 2022-06-15
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市养犬管理条例».Extra4

/- 原文
第四条　对养犬行为按照重点管理区、一般管理区实施管理。市、县(市、区)人民政府所在地的城区以及实行城市化管理的区域为重点管理区，其他区域为一般管理区。
重点管理区的具体范围，由市、县(市、区）人民政府向社会公布。
-/

/- 管理区域划分与公布。政府所在地城区或实行城市化管理的区域实行重点管理，其他区域实行一般管理，重点范围由相应市、县级政府公布 -/
inductive AreaDuty where
  | keyAreaPublication | generalManagement
  deriving DecidableEq

def areaDuty (seatUrban urbanized : Bool) : AreaDuty :=
  if seatUrban || urbanized then .keyAreaPublication else .generalManagement

theorem urbanized_area_requires_publication (seatUrban : Bool) :
    areaDuty seatUrban true = .keyAreaPublication := by
  cases seatUrban <;> decide

example : areaDuty true false = .keyAreaPublication := by decide
example : areaDuty false false = .generalManagement := by decide

/- 原文
第十一条　城市管理综合行政执法部门在养犬管理工作中，负责指导和监督公园、广场等公共场所设置犬只禁入标识，查处破坏城市市容和环境卫生的违法养犬行为，协助公安机关查处无证养犬、违法携犬外出等违法行为。
-/

/- 城市管理综合行政执法职责。指导监督公共场所设置犬只禁入标识，查处破坏市容环境卫生的违法养犬，协助公安机关查处无证养犬及违法携犬外出 -/
inductive DogMatter where
  | publicSign | sanitationViolation | unlicensedDog | unlawfulOuting
inductive CityDogDuty where
  | guideAndSuperviseSigns | investigateAndHandle | assistPolice
  deriving DecidableEq

def cityDogDuty : DogMatter → CityDogDuty
  | .publicSign => .guideAndSuperviseSigns
  | .sanitationViolation => .investigateAndHandle
  | .unlicensedDog | .unlawfulOuting => .assistPolice

theorem unlicensed_dog_and_unlawful_outing_are_assisted :
    cityDogDuty .unlicensedDog = .assistPolice ∧
    cityDogDuty .unlawfulOuting = .assistPolice := by decide

example : cityDogDuty .publicSign = .guideAndSuperviseSigns := by decide
example : cityDogDuty .sanitationViolation ≠ .assistPolice := by decide

/- 原文
第十二条　卫生健康部门负责对医疗机构人用狂犬病疫苗接种以及被犬只咬伤人员救治等工作进行监督管理；做好人患狂犬病疫情的监测、报告和调查处理工作，预防和控制狂犬病在人群中的传播流行。
-/

/- 卫生健康部门行政职责。卫生健康部门负责相关医疗机构监督管理及公共卫生事件行政管理 -/
inductive DogHealthTask where
  | medicalInstitutionOversight | publicHealthAdministration | signage

def healthDepartmentResponsible : DogHealthTask → Bool
  | .medicalInstitutionOversight | .publicHealthAdministration => true
  | .signage => false

theorem health_department_administrative_duties :
    healthDepartmentResponsible .medicalInstitutionOversight = true ∧
    healthDepartmentResponsible .publicHealthAdministration = true := by decide

example : healthDepartmentResponsible .publicHealthAdministration = true := by decide
example : healthDepartmentResponsible .signage = false := by decide

/- 原文
第三十三条　养犬人、诊疗机构和其他人员发现犬只感染或者疑似感染狂犬病的，应当立即向农业农村部门或者公安机关报告，由农业农村部门会同公安机关、卫生防疫等部门依照国家有关规定处理。
-/

/- 立即报告义务与受理机关。养犬人、诊疗机构或其他人员发现本条规定情形时须立即向农业农村部门或者公安机关报告 -/
inductive DogReportRecipient where
  | agricultureAndRuralAffairs | publicSecurity | other

def compliantDogReport (immediate : Bool) : DogReportRecipient → Bool
  | .agricultureAndRuralAffairs | .publicSecurity => immediate
  | .other => false

theorem immediate_report_to_either_authority :
    compliantDogReport true .agricultureAndRuralAffairs = true ∧
    compliantDogReport true .publicSecurity = true := by decide

example : compliantDogReport false .publicSecurity = false := by decide
example : compliantDogReport true .other = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市养犬管理条例».Extra4
