import Std

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
六盘水市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
-/

namespace LocalLaw.«贵州省».«六盘水市».«六盘水市机动车和非道路移动机械排气污染防治条例»

/- 原文
第三条　机动车和非道路移动机械排气污染防治工作坚持预防为主、防治结合、公众参与、损害担责的原则。
-/

/- 排气污染防治原则。预防为主、防治结合、公众参与、损害担责共同适用。 -/
def preventionPrinciples (prevention jointControl participation liability : Bool) : Bool :=
  prevention && jointControl && participation && liability

theorem participation_required (prevention jointControl liability : Bool) :
    preventionPrinciples prevention jointControl false liability = false := by
  cases prevention <;> cases jointControl <;> cases liability <;> decide

example : preventionPrinciples true true true true = true := by decide
example : preventionPrinciples true true true false = false := by decide

/- 原文
第十八条　生态环境主管部门可以在机动车集中停放地、维修地，对在用机动车大气污染物排放状况进行监督抽测。
生态环境主管部门可以会同公安机关交通管理部门采用现场检测、电子监控、摄像拍照、遥感监测、车载诊断系统检查等技术手段，在不影响正常通行的情况下，对在道路上行驶的机动车大气污染物排放状况进行监督抽测。
监督抽测使用的仪器设备应当按照有关规定检定合格，并符合公安机关交通管理部门图像、视频取证技术规范要求。
-/

/- 监督抽测的行政条件。生态环境主管部门可在集中停放地或维修地抽测。道路抽测须不影响正常通行。设备须检定合格并符合取证规范。 -/
inductive SamplingPlace where
  | parking | repair | road | other

def samplingConditions (place : SamplingPlace) (environmentAuthority jointTrafficAuthority
    normalTraffic verifiedEquipment evidenceStandards : Bool) : Bool :=
  environmentAuthority && verifiedEquipment && evidenceStandards &&
    (match place with
      | .parking | .repair => true
      | .road => jointTrafficAuthority && normalTraffic
      | .other => false)

theorem road_testing_requires_normal_traffic :
    samplingConditions .road true true false true true = false := by decide

example : samplingConditions .repair true false false true true = true := by decide
example : samplingConditions .parking true true true false true = false := by decide

/- 原文
第二十四条　生态环境主管部门可以会同自然资源、住房城乡建设、交通运输、水务等部门，对非道路移动机械的大气污染物排放状况进行监督检查，排放不合格的，不得使用。
-/

/- 非道路移动机械监督检查。生态环境主管部门可会同相关部门进行监督检查，排放不合格的机械不得使用。 -/
def machineryUseProhibited (nonRoad emissionsQualified : Bool) : Bool :=
  nonRoad && !emissionsQualified

theorem failed_inspection_prohibits_use : machineryUseProhibited true false = true := by decide

example : machineryUseProhibited true false = true := by decide
example : machineryUseProhibited true true = false := by decide

/- 原文
第二十五条　违反本条例第十一条第一款规定，驾驶超过标准排放大气污染物或者排放黑烟等明显可见污染物的机动车上道路行驶的，由公安机关交通管理部门处以警告或者二百元罚款。
违反本条例第十一条第二款规定，使用超过标准排放大气污染物的非道路移动机械的，由生态环境主管部门责令改正，处每辆五千元的罚款。
-/

/- 排气违法行政处理。违法驾驶上道路的机动车处警告或者二百元罚款。使用超标非道路移动机械责令改正并每辆罚五千元。 -/
inductive EmissionsResponse where
  | warningOrFine (yuan : Nat)
  | correctionAndFine (yuan : Nat)
  deriving DecidableEq

def motorVehicleResponse (drivenOnRoad excessive visiblyPolluting : Bool) : Option EmissionsResponse :=
  if drivenOnRoad && (excessive || visiblyPolluting) then some (.warningOrFine 200) else none

def machineryResponse (used excessive : Bool) (units : Nat) : Option EmissionsResponse :=
  if used && excessive then some (.correctionAndFine (units * 5000)) else none

theorem three_nonroad_units : machineryResponse true true 3 = some (.correctionAndFine 15000) := by decide

example : motorVehicleResponse true false true = some (.warningOrFine 200) := by decide
example : motorVehicleResponse false true true = none := by decide

/- 原文
第二十八条　国家机关及其工作人员在机动车和非道路移动机械排气污染防治工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。
-/

/- 未构成犯罪的失职行为。对有列明行为尚不构成犯罪的直接负责人员和其他直接责任人依法处分。 -/
def disciplineUnderArticle (workRelated misconduct crime supervisor directlyResponsible : Bool) : Bool :=
  workRelated && misconduct && !crime && (supervisor || directlyResponsible)

theorem discipline_branch_requires_noncrime :
    disciplineUnderArticle true true true true true = false := by decide

example : disciplineUnderArticle true true false false true = true := by decide
example : disciplineUnderArticle true true false false false = false := by decide

/- 原文
第三十一条　农业机械以及因国防、安全生产、应急救援等公共利益需要使用的机动车和非道路移动机械不适用本条例。
-/

/- 排除适用的情形。农业机械，以及因相关公共利益需要使用的机动车和非道路移动机械，排除适用。 -/
def excludedFromRegulation (agricultural coveredVehicleOrMachine publicInterestUse : Bool) : Bool :=
  agricultural || (coveredVehicleOrMachine && publicInterestUse)

theorem agricultural_machinery_excluded (covered publicInterest : Bool) :
    excludedFromRegulation true covered publicInterest = true := by
  cases covered <;> cases publicInterest <;> decide

example : excludedFromRegulation false true true = true := by decide
example : excludedFromRegulation false true false = false := by decide

/- 原文
第三十二条　本条例自2024年1月1日起施行。
-/

/- 条文所载施行日。条文所载起点为2024年1月1日。日期参数为有效公历日期的年月日编码。 -/
def fromTextualStart (calendarDate : Nat) : Bool :=
  decide (20240101 ≤ calendarDate)

theorem textual_start_boundary :
    fromTextualStart 20240101 = true ∧ fromTextualStart 20231231 = false := by decide

example : fromTextualStart 20240101 = true := by decide
example : fromTextualStart 20231231 = false := by decide

end LocalLaw.«贵州省».«六盘水市».«六盘水市机动车和非道路移动机械排气污染防治条例»
