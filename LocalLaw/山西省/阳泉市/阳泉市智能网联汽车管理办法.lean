import Std

/- 《阳泉市智能网联汽车管理办法》
阳泉市人民代表大会常务委员会 · 索引公布日 2023-12-08，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市智能网联汽车管理办法»

/- 原文
第二十一条　智能网联汽车已经在其他省、市进行道路测试，取得准入和测试牌照，经省、市人民政府相关主管部门确认，准予在本市具备支撑自动驾驶及网联功能实现的行政区域内进行道路测试。如有附加项目测试，应当取得国家或省、市认可的从事汽车相关业务的第三方检测机构出具的附加项目检验报告。
-/

/- 异地道路测试。已有异地道路测试并取得准入和测试牌照，经主管部门确认后，可在本市具备支撑能力的区域测试。附加项目须有获认可的第三方检验报告。 -/
def localRoadTestQualifies (testedElsewhere hasAdmission hasTestPlate confirmed supportedArea additional hasRecognisedReport : Bool) : Bool :=
  testedElsewhere && hasAdmission && hasTestPlate && confirmed && supportedArea &&
    (!additional || hasRecognisedReport)

theorem additionalTestWithoutReportFails :
    localRoadTestQualifies true true true true true true false = false := by decide

example : localRoadTestQualifies true true true true true true true = true := by decide
example : localRoadTestQualifies true true true true false false false = false := by decide
example : localRoadTestQualifies true true true true true false false = true := by decide

/- 原文
第三十条　隐瞒有关情况或者提供虚假材料办理本市智能网联汽车道路测试、示范应用和示范运营资质的，市人民政府相关主管部门不予办理，给予警告，申请人在一年内不得再次申请本市智能网联汽车产品测试、示范应用和示范运营。
以欺骗、贿赂等不正当手段取得本市智能网联汽车产品道路测试、示范应用和示范运营资质的，市人民政府相关主管部门确认后应当撤销已授予资质，给予警告，申请人在三年内不得再次申请本市智能网联汽车测试、示范应用和示范运营活动。
-/

/- 不实申请及不正当取得资质。隐瞒或提交虚假材料办理资质的，不予办理并警告，一年内不得再申请。不正当手段取得资质经确认的，撤销并警告，三年内不得再申请。 -/
inductive QualificationCase where
  | concealmentOrFalseMaterial
  | confirmedImproperAcquisition

def renewalBarYears : QualificationCase → Nat
  | .concealmentOrFalseMaterial => 1
  | .confirmedImproperAcquisition => 3

def withinRenewalBar (qualificationCase : QualificationCase) (elapsedFullYears : Nat) : Bool :=
  decide (elapsedFullYears < renewalBarYears qualificationCase)

theorem renewalBarsDifferAfterOneYear :
    withinRenewalBar .concealmentOrFalseMaterial 1 = false ∧
    withinRenewalBar .confirmedImproperAcquisition 1 = true := by decide

example : withinRenewalBar .concealmentOrFalseMaterial 0 = true := by decide
example : withinRenewalBar .confirmedImproperAcquisition 3 = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市智能网联汽车管理办法»


/- 《阳泉市智能网联汽车管理办法》
阳泉市人民代表大会常务委员会 · 索引公布日 2023-12-08，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市智能网联汽车管理办法».Extra10

/- 原文
第十条　智能网联汽车道路测试、示范应用和示范运营在本市具备支撑自动驾驶及网联功能实现的行政区域内全域开放。
-/

/- 道路测试和示范区域范围。在本市具备自动驾驶及网联功能支撑的行政区域，全域开放道路测试与示范应用运营 -/
def connectedVehicleOpeningArea (insideCity supportsAutomatedDriving supportsConnectivity roadTesting demonstrationApplication demonstrationOperation : Bool) : Bool :=
  insideCity && supportsAutomatedDriving && supportsConnectivity && (roadTesting || demonstrationApplication || demonstrationOperation)

theorem connectedVehicleOpeningAreaBoundary :
    connectedVehicleOpeningArea true true true true true true = true ∧ connectedVehicleOpeningArea true true false true true true = false := by decide

example : connectedVehicleOpeningArea true true true true true true = true := by decide
example : connectedVehicleOpeningArea true true false true true true = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市智能网联汽车管理办法».Extra10
