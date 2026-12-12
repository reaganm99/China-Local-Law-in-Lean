import Std

/- 《浙江省港口管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
-/

namespace LocalLaw.«浙江省».«本级».«浙江省港口管理条例»

/- 原文
第十六条　港口建设项目施工时，建设单位应当采取相应的安全防护措施和生态环境保护措施；对航道、防波堤、锚地、导流堤、护岸等港口公共基础设施造成损坏的，应当及时予以修复；建设项目竣工后，建设单位应当及时清除港区内的废弃物。
建设单位未按前款规定修复港口公共基础设施、清除港区内废弃物的，所在地港口主管部门应当责令限期改正；逾期未改正的，港口主管部门应当组织修复、清除，所需费用由建设单位承担。
-/

/- 第二款责令改正与逾期替代履行。未按规定修复或清除时触发限期改正，只有相应欠缺逾期仍未改正才触发主管部门组织该项作业和建设单位承担费用 -/
def portCorrectionOrder (repairOutstanding wasteOutstanding : Bool) : Bool :=
  repairOutstanding || wasteOutstanding

def portSubstituteWorkAndCost (outstanding deadlinePassed : Bool) : Bool :=
  outstanding && deadlinePassed

theorem noOutstandingWorkMeansNoSubstituteCost (deadlinePassed : Bool) :
    portSubstituteWorkAndCost false deadlinePassed = false := rfl

example : portCorrectionOrder false true = true := by decide
example : portCorrectionOrder false false = false := by decide
example : portSubstituteWorkAndCost true true = true := by decide
example : portSubstituteWorkAndCost true false = false := by decide

/- 原文
第十九条　从事下列港口经营活动，应当依法取得港口经营许可证，并办理工商登记：
（一）从事码头和其他港口设施经营；
（二）港口旅客运输服务经营；
（三）在港区内从事货物的装卸、驳运、仓储经营；
（四）港口拖轮经营；
（五）其他依法需要取得港口经营许可的港口经营活动。
港口经营人应当在经营许可证核准的范围内从事经营活动。
-/

/- 经营许可、工商登记与许可范围。枚举法定经营活动类别，属于列举或法律另定许可项目时并行检查许可证、工商登记和核准范围 -/
inductive PortBusiness where
  | facilities | passengerServices | inPortCargo | tugboat | other

def portBusinessCovered : PortBusiness → Bool → Bool
  | .other, legallyListed => legallyListed
  | _, _ => true

def portBusinessCompliant (activity : PortBusiness) (legallyListed licensed registered
    withinScope : Bool) : Bool :=
  !portBusinessCovered activity legallyListed || (licensed && registered && withinScope)

theorem coveredPortBusinessNeedsRegistration (activity : PortBusiness)
    (legallyListed licensed withinScope : Bool)
    (covered : portBusinessCovered activity legallyListed = true) :
    portBusinessCompliant activity legallyListed licensed false withinScope = false := by
  simp [portBusinessCompliant, covered]

example : portBusinessCompliant .inPortCargo false true true true = true := by decide
example : portBusinessCompliant .tugboat false true true false = false := by decide
example : portBusinessCompliant .other true true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省港口管理条例»
