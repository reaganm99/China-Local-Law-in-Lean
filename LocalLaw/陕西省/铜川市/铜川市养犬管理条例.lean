import Std

/- 《铜川市养犬管理条例》
铜川市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市养犬管理条例»

/- 原文
第九条　犬只收容留检场所应当建立、健全犬只防疫、鼓励领养及无害化处理等管理制度；不得从事犬只繁殖、非法营利活动；对收容的犬只，能够查明的，应当及时通知养犬人在十五日内认领，未认领的，视为遗弃犬；无人领养的无主犬，由犬只收容留检场所处理。
-/

/- 可查明养犬人的收容犬认领。可查明养犬人且通知后的十五日认领期限已经届满，仍未认领的收容犬视为遗弃犬。 -/
def deemedAbandoned (ownerIdentified notified claimed : Bool) (elapsedDays : Nat) : Bool :=
  ownerIdentified && notified && !claimed && decide (15 ≤ elapsedDays)

theorem unclaimedAtDeadlineDeemedAbandoned : deemedAbandoned true true false 15 = true := by decide

example : deemedAbandoned true true false 16 = true := by decide
example : deemedAbandoned true true false 14 = false := by decide
example : deemedAbandoned true true true 16 = false := by decide

/- 原文
第十三条　养犬人、犬只经营机构、动物诊疗机构和犬只收容留检场所等单位和个人，发现犬只染疫或者疑似染疫的，应当立即向农业农村部门或者动物疫病预防控制机构报告，并迅速采取隔离等控制措施，防止疫情传播。
-/

/- 发现染疫或疑似染疫时的报告程序。发现犬只染疫或疑似染疫时，应立即向农业农村部门或动物疫病预防控制机构报告。 -/
def satisfiesReportDuty (known suspected immediate agriculture animalDiseaseControl : Bool) : Bool :=
  !(known || suspected) || (immediate && (agriculture || animalDiseaseControl))

theorem suspectedCasePromptReportToAgriculture :
    satisfiesReportDuty false true true true false = true := by decide

example : satisfiesReportDuty false true true false true = true := by decide
example : satisfiesReportDuty false true false true false = false := by decide
example : satisfiesReportDuty true false true false false = false := by decide

/- 原文
第十四条　从事犬只销售、美容、诊疗等经营活动的，应当遵守下列规定：
（一）不得违反规定占用道路、桥梁等公共场所从事犬只经营活动；
（二）不得在住宅小区居民用房从事犬只美容、诊疗等经营活动；
（三）符合规定的防疫条件，依法建立健全并严格执行管理制度。
（四）诊疗从业人员应当具有相应资质；
（五）具备良好的排污、隔音设施；
（六）不得销售本条例规定的烈性犬、大型犬和未接种狂犬病疫苗的犬只，并建立销售档案；
（七）法律、法规的其他规定。
-/

/- 住宅小区居民用房的经营限制。犬只美容或诊疗业务在住宅小区居民用房内经营时属于第二项禁止情形。 -/
def residentialGroomingIsProhibitedRule (residentialUnit grooming treatment : Bool) : Bool :=
  residentialUnit && (grooming || treatment)

theorem residentialGroomingIsProhibited (a : Bool) : residentialGroomingIsProhibitedRule true true a = true := by
  simp [residentialGroomingIsProhibitedRule]

example : residentialGroomingIsProhibitedRule true false true = true := by decide
example : residentialGroomingIsProhibitedRule false true true = false := by decide

/- 原文
第十七条　违反本条例第七条第一款、第八条第三款规定，未定期为犬只进行狂犬病免疫接种或者未依法对死亡犬只进行无害化处理的，由农业农村部门依照《中华人民共和国动物防疫法》、《陕西省实施〈中华人民共和国动物防疫法〉办法》等规定进行处理。
-/

/- 农业农村部门的处理职责。未落实本条指明的任一义务，由农业农村部门依法处理。 -/
def eitherSpecifiedViolationReferredToAgricultureRule (omittedPeriodicDuty omittedDisposalDuty : Bool) : Bool :=
  omittedPeriodicDuty || omittedDisposalDuty

theorem eitherSpecifiedViolationReferredToAgriculture (a : Bool) : eitherSpecifiedViolationReferredToAgricultureRule a true = true := by
  simp [eitherSpecifiedViolationReferredToAgricultureRule]

example : eitherSpecifiedViolationReferredToAgricultureRule true false = true := by decide
example : eitherSpecifiedViolationReferredToAgricultureRule false false = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市养犬管理条例»
