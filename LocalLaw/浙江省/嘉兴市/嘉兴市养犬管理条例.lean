import Std

/- 《嘉兴市养犬管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-10-13
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市养犬管理条例»

/- 原文
第十一条　养犬准养登记有效期为一年。养犬人应当于养犬准养登记有效期届满三十日前，凭养犬准养登记证明和狂犬病免疫证明向养犬主管部门申请办理延续。
养犬准养登记证明、犬牌、犬只电子身份标识毁损或者灭失的，养犬人应当申请补发或者重新植入。
-/

/- 准养登记延续申请的时点和证明。养犬人应于有效期届满三十日前，凭准养登记证明和狂犬病免疫证明向主管部门申请延续 -/
def renewalFiling (daysBeforeExpiry : Nat)
    (registrationProof immunityProof competentDepartment : Bool) : Bool :=
  decide (30 ≤ daysBeforeExpiry) && registrationProof && immunityProof && competentDepartment

theorem renewalFiling_iff (daysBeforeExpiry : Nat)
    (registrationProof immunityProof competentDepartment : Bool) :
    renewalFiling daysBeforeExpiry registrationProof immunityProof competentDepartment = true ↔
      30 ≤ daysBeforeExpiry ∧ registrationProof = true ∧ immunityProof = true ∧
        competentDepartment = true := by
  simp [renewalFiling, Bool.and_eq_true, and_assoc]

example : renewalFiling 30 true true true = true := by decide
example : renewalFiling 29 true true true = false := by decide
example : renewalFiling 30 true false true = false := by decide

/- 原文
第十七条　县（市、区）人民政府、嘉兴经济技术开发区（国际商务区）管委会、嘉兴港区管委会应当建立犬只收容、救助、领养制度，收容、救助弃养犬、走失犬、流浪犬和相关职能部门没收的犬只。
对收容、救助的犬只应当采取必要的免疫措施，登记造册，并采取必要措施控制收容犬只的数量。依法登记的走失犬只，应当通知养犬人在三个工作日内认领，养犬人无正当理由逾期不认领的，视为弃养。对弃养、没收或者依法发布认领公告后三个工作日内无人认领的犬只，经检疫合格的，可以由符合本条例第七条、第八条规定的个人和单位领养。
-/

/- 收容救助犬只的领养条件。弃养、没收或者依法发布认领公告后三个工作日内无人认领的犬只，经检疫合格，可以由符合第七条、第八条规定的个人和单位领养 -/
def adoptionRoute (abandoned confiscated unclaimedAfterLawfulNotice
    passedQuarantine qualifiedAdopter : Bool) : Bool :=
  (abandoned || confiscated || unclaimedAfterLawfulNotice) && passedQuarantine &&
    qualifiedAdopter

theorem adoptionRoute_iff (abandoned confiscated unclaimedAfterLawfulNotice
    passedQuarantine qualifiedAdopter : Bool) :
    adoptionRoute abandoned confiscated unclaimedAfterLawfulNotice passedQuarantine
        qualifiedAdopter = true ↔
      (abandoned = true ∨ confiscated = true ∨ unclaimedAfterLawfulNotice = true) ∧
        passedQuarantine = true ∧ qualifiedAdopter = true := by
  simp [adoptionRoute, Bool.and_eq_true, Bool.or_eq_true, and_assoc, or_assoc]

example : adoptionRoute false false true true true = true := by decide
example : adoptionRoute true false false false true = false := by decide
example : adoptionRoute false true false true false = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市养犬管理条例»


/- 《嘉兴市养犬管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-10-13
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市养犬管理条例».Extra5

/- 原文
第五条　重点管理区内实行犬只狂犬病免疫和养犬准养登记制度。未经狂犬病免疫和准养登记，任何单位和个人不得饲养犬只。
一般管理区内实行犬只狂犬病免疫制度。
-/

/- 分区养犬行政条件。两类区域均实行免疫制度，重点管理区另要求准养登记，此处仅使用免疫状态 -/
inductive DogManagementZone where
  | key
  | general

def meetsDogKeepingRequirements (zone : DogManagementZone) (immunized registered : Bool) : Bool :=
  match zone with
  | .key => immunized && registered
  | .general => immunized

theorem keyZoneRequiresRegistration :
    meetsDogKeepingRequirements .key true false = false := rfl
example : meetsDogKeepingRequirements .key true true = true := rfl
example : meetsDogKeepingRequirements .key false true = false := rfl
example : meetsDogKeepingRequirements .general true false = true := rfl
example : meetsDogKeepingRequirements .general false true = false := rfl

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市养犬管理条例».Extra5
