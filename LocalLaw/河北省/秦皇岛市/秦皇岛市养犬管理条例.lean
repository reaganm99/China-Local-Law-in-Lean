import Std

/- 《秦皇岛市养犬管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市养犬管理条例»

/- 原文
第二条　本市行政区域内犬只的饲养、经营、服务以及相关管理活动适用本条例。
军用犬、警用犬等特种犬，教学、科研用犬，动物园、专业表演团体等饲养的特定用途犬只的管理，按照国家有关规定执行。
盲人饲养导盲犬、肢体重残人士饲养扶助犬的，不受本条例关于不得饲养大型犬、禁止携犬进入公共场所和禁止携犬出户时间的限制。
-/

/- 第三款辅助犬例外。分别匹配盲人与导盲犬、肢体重残人士与扶助犬的饲养情形 -/
def qualifyingAssistanceDog (blind guideDog severelyPhysicallyDisabled supportDog : Bool) : Bool :=
  (blind && guideDog) || (severelyPhysicallyDisabled && supportDog)

def listedRestrictionsApply (blind guideDog severelyPhysicallyDisabled supportDog : Bool) : Bool :=
  !(qualifyingAssistanceDog blind guideDog severelyPhysicallyDisabled supportDog)

theorem assistanceDogExemptions (blind guideDog disabled supportDog : Bool) :
    listedRestrictionsApply blind guideDog disabled supportDog = false ↔
      (blind = true ∧ guideDog = true) ∨ (disabled = true ∧ supportDog = true) := by
  cases blind <;> cases guideDog <;> cases disabled <;> cases supportDog <;> decide

example : listedRestrictionsApply true true false false = false := by decide
example : listedRestrictionsApply false false true true = false := by decide
example : listedRestrictionsApply true false false true = true := by decide

/- 原文
第四十二条　养犬人违反本条例规定，受到两次以上行政处罚的，记入个人信用记录；养犬人受到三次以上行政处罚的，由公安机关没收犬只，五年内不得养犬。
-/

/- 违反本条例受到行政处罚的次数。两次以上记入信用记录，三次以上触发没收及五年禁养 -/
def creditRecordRequired (penalties : Nat) : Prop := 2 ≤ penalties

def confiscationAndFiveYearBanRequired (penalties : Nat) : Prop := 3 ≤ penalties

theorem confiscationAlsoTriggersCreditRecord (penalties : Nat)
    (h : confiscationAndFiveYearBanRequired penalties) : creditRecordRequired penalties := by
  unfold confiscationAndFiveYearBanRequired at h
  unfold creditRecordRequired
  exact Nat.le_trans (by decide : 2 ≤ 3) h

example : creditRecordRequired 2 ∧ ¬ confiscationAndFiveYearBanRequired 2 := by
  unfold creditRecordRequired confiscationAndFiveYearBanRequired
  decide
example : confiscationAndFiveYearBanRequired 3 := by
  unfold confiscationAndFiveYearBanRequired
  decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市养犬管理条例»


/- 《秦皇岛市养犬管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市养犬管理条例».Extra14

/- 原文
第十四条　本市行政区域内实行犬狂犬病强制免疫制度，养犬人应当依法履行犬狂犬病强制免疫义务。
初生幼犬满三月龄，养犬人应当携犬到农业农村部门设置的犬狂犬病免疫点或者委托的动物诊疗机构申请接种犬狂犬病疫苗、植入电子标识、登记录入犬主和犬只信息，并取得免疫证明。免疫有效期满前，养犬人应当携犬进行年度犬狂犬病免疫接种。
犬只注射犬狂犬病疫苗发生严重应激反应的，养犬人应当放弃饲养，交由农业农村部门依法处理。
-/

/- 犬主犬只登记与免疫证明。本市初生幼犬满三月龄触发登记犬主和犬只信息及取得证明的行政要求。 -/
def puppyAdministrativeStepsRequired (inCity : Bool) (ageMonths : Nat) : Bool × Bool :=
  let due := inCity && decide (3 ≤ ageMonths)
  (due, due)

theorem threeMonthsTriggersAdministrativeSteps :
    puppyAdministrativeStepsRequired true 3 = (true, true) := by decide

example : puppyAdministrativeStepsRequired true 2 = (false, false) := by decide
example : puppyAdministrativeStepsRequired false 3 = (false, false) := by decide

/- 原文
第三十一条　从事犬只养殖、销售、诊疗、美容、寄养等经营活动的企业和个体工商户，应当有固定场所以及笼养或者圈养设施，具备符合法律法规规定的注册登记、动物防疫、环境卫生、城市管理和公共安全条件，建立登记档案并如实记录相关信息。
从事犬只养殖、销售的，除符合第一款规定外，还应当按照本条例第十四条、第十五条的规定接种犬狂犬病疫苗、植入电子标识，办理养犬登记证并年检。
-/

/- 犬只经营场所、登记档案及证件。企业和个体工商户经营所列业务须有固定场所、圈笼设施及如实登记档案；养殖或销售业务须办理养犬登记证并年检。 -/
def premisesAndRecordsCompliant (fixedSite cage pen registered conditionsMet
    hasRecords recordsAccurate : Bool) : Bool :=
  fixedSite && (cage || pen) && registered && conditionsMet && hasRecords && recordsAccurate

def dogCertificateAndAnnualInspectionRequired (breeds sells : Bool) : Bool :=
  breeds || sells

theorem breedingOrSellingTriggersCertificateChecks (breeds sells : Bool)
    (h : breeds = true ∨ sells = true) :
    dogCertificateAndAnnualInspectionRequired breeds sells = true := by
  rcases h with h | h <;> simp [dogCertificateAndAnnualInspectionRequired, h]

example : premisesAndRecordsCompliant true false true true true true true = true := by decide
example : premisesAndRecordsCompliant true true false true true true false = false := by decide
example : dogCertificateAndAnnualInspectionRequired false false = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市养犬管理条例».Extra14
