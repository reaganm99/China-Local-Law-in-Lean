import Std

/- 《天津市消防条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-09-27，施行日 2021-11-09
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
-/

namespace LocalLaw.«天津市».«本级».«天津市消防条例»

/- 原文
第五条　维护消防安全是全社会的共同责任。
任何单位和个人都有维护消防安全、保护消防设施、预防火灾、报告火警的义务。任何单位和成年人都有参加有组织的灭火工作的义务。
-/

/- 有组织灭火参与义务。单位和成年人有参加有组织灭火工作的义务 -/
def organizedSuppressionDuty (organizedSuppression unit adult : Bool) : Bool :=
  organizedSuppression && (unit || adult)

theorem organizedSuppressionDutyBoundary :
    organizedSuppressionDuty true true true = true ∧ organizedSuppressionDuty false true true = false := by decide

example : organizedSuppressionDuty true true true = true := by decide
example : organizedSuppressionDuty false true true = false := by decide

/- 原文
第三十条　人员密集场所应当在醒目位置设置视频、警示牌或者采用广播等形式对公众提示下列事项：
场所的消防安全注意事项；
场所的安全逃生路线、安全出口的具体位置以及遇到火灾等紧急情况时正确逃生、自救的方法；
场所内灭火器、火灾逃生面罩、手电筒等灭火、逃生设备器材的具体位置和使用方法。
-/

/- 人员密集场所提供消防提示。人员密集场所在醒目位置或者通过广播向公众告知消防安全注意事项 -/
def publicFireNoticeDuty (crowdedVenue publicNotice prominentDisplay broadcast : Bool) : Bool :=
  crowdedVenue && publicNotice && (prominentDisplay || broadcast)

theorem publicFireNoticeDutyBoundary :
    publicFireNoticeDuty true true true true = true ∧ publicFireNoticeDuty true false true true = false := by decide

example : publicFireNoticeDuty true true true true = true := by decide
example : publicFireNoticeDuty true false true true = false := by decide

/- 原文
第四十九条　公安派出所按照国务院公安部门的消防监督检查的有关规定，负责日常消防监督检查，开展消防宣传教育。
-/

/- 公安派出所的宣传和日常监督职责。公安派出所按照国务院公安部门有关规定负责日常检查及宣传教育 -/
def policeStationFireResponsibilities (policeStation actsUnderNationalRules routineInspection publicEducation : Bool) : Bool :=
  policeStation && actsUnderNationalRules && routineInspection && publicEducation

theorem policeStationFireResponsibilitiesBoundary :
    policeStationFireResponsibilities true true true true = true ∧ policeStationFireResponsibilities true true true false = false := by decide

example : policeStationFireResponsibilities true true true true = true := by decide
example : policeStationFireResponsibilities true true true false = false := by decide

/- 原文
第五十四条　住房和城乡建设部门在开展施工现场消防安全检查过程中，发现施工单位在尚未竣工的建筑物内设置员工宿舍或者允许员工留宿等违法违规行为的，依据《中华人民共和国消防法》《建设工程安全生产管理条例》处理。
-/

/- 未竣工建筑违规安排住宿的处理机关。住建部门在施工现场消防检查中发现施工单位安排宿舍或允许留宿时依法处理 -/
def constructionAccommodationEnforcement (constructionAuthority siteInspection buildingIncomplete employeeDormitory employeesAllowedOvernight : Bool) : Bool :=
  constructionAuthority && siteInspection && buildingIncomplete && (employeeDormitory || employeesAllowedOvernight)

theorem constructionAccommodationEnforcementBoundary :
    constructionAccommodationEnforcement true true true true true = true ∧ constructionAccommodationEnforcement true true false true true = false := by decide

example : constructionAccommodationEnforcement true true true true true = true := by decide
example : constructionAccommodationEnforcement true true false true true = false := by decide

/- 原文
第五十八条　违反本条例规定，在共用走道、楼梯间、安全出口等公共区域停放电动车、在禁止停放区域充电，或者给电动车充电不符合用电安全要求的，由消防救援机构或者乡镇人民政府、街道办事处责令改正，拒不改正的，处警告或者一千元以下罚款。
-/

/- 责令改正与拒不改正时处罚。电动车停放或充电违反条示规定由法定主体责令改正，拒不改正可处警告或者不超过一千元罚款 -/
def refusalFineAllowed (listedParkingOrChargingViolation refusedCorrection : Bool) (yuan : Nat) : Bool :=
  listedParkingOrChargingViolation && refusedCorrection && decide (0 < yuan ∧ yuan ≤ 1000)

theorem refusalFineAtLimit :
    refusalFineAllowed true true 1000 = true ∧ refusalFineAllowed true true 1001 = false := by decide

example : refusalFineAllowed true true 1 = true := by decide
example : refusalFineAllowed true false 1000 = false := by decide

end LocalLaw.«天津市».«本级».«天津市消防条例»
