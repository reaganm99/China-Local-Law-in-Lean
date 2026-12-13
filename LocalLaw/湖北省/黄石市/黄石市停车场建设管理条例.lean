import Std

/- 《黄石市停车场建设管理条例》
黄石市人民代表大会常务委员会 · 索引公布日 2026-08-18，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市停车场建设管理条例»

/- 原文
第十六条　城市道路规划红线外与建筑物外缘之间的开放式区域，需要设置停车位，属于业主共有的，经业主依法共同决定后，由业主委员会或者其委托的物业服务企业向城市管理主管部门提出申请，符合要求的，由城市管理主管部门会同公安机关交通管理、房地产行政等部门设置；非业主所有的，由城市管理主管部门会同公安机关交通管理、自然资源等部门，在充分听取相邻各方的意见后设置，必要时城市管理主管部门应当组织召开听证会。
-/

/- 业主共有开放式区域的申请。道路规划红线外与建筑外缘之间的共有开放式区域确需设置停车位时，由业主依法共同决定后，业委会或其委托的物业服务企业申请。 -/
def sharedAreaApplicationEligible
    (sharedOpenAreaNeedsParking ownersDecided committee authorizedPropertyService : Bool) : Bool :=
  sharedOpenAreaNeedsParking && ownersDecided && (committee || authorizedPropertyService)

theorem sharedAreaApplicationNeedsOwnersDecision (committee authorized : Bool) :
    sharedAreaApplicationEligible true false committee authorized = false := rfl

example : sharedAreaApplicationEligible true true false true = true := rfl
example : sharedAreaApplicationEligible true true false false = false := rfl

/- 原文
第三十三条　违反本条例第二十七条第六项规定，持续占用免费道路停车泊位超过四十八小时，机动车驾驶人不在现场或者虽在现场但拒绝驶离，妨碍其他车辆或者行人通行的，由公安机关交通管理部门责令改正；拒不改正的，处以100元罚款，并可以将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
-/

/- 责令改正及固定罚款。持续占用免费道路停车泊位超过四十八小时，驾驶人不在现场或拒绝驶离，且妨碍通行的，责令改正。拒不改正的，罚款一百元。 -/
def freeRoadParkingCorrection
    (hours : Nat) (freeRoadSpace driverPresent refusesToLeave obstructsPassage : Bool) : Bool :=
  freeRoadSpace && decide (hours > 48) && (!driverPresent || refusesToLeave) && obstructsPassage

def freeRoadParkingFine (correctionRequired refusesToCorrect : Bool) : Nat :=
  if correctionRequired && refusesToCorrect then 100 else 0

theorem exactly48HoursDoesNotTriggerFine :
    freeRoadParkingFine (freeRoadParkingCorrection 48 true false false true) true = 0 := rfl

example : freeRoadParkingFine (freeRoadParkingCorrection 49 true false false true) true = 100 := rfl
example : freeRoadParkingFine (freeRoadParkingCorrection 49 true true false true) true = 0 := rfl
example : freeRoadParkingFine (freeRoadParkingCorrection 49 true true true true) false = 0 := rfl

/- 原文
第三十四条　违反本条例第二十八条规定，妨碍机动车停放或者通行的，由公安机关交通管理部门或者城市管理主管部门、房地产行政主管部门依照各自管理权限，责令限期改正；逾期不改正的，处以200元以上1千元以下罚款，并予以清除或者拆除。
-/

/- 逾期不改的罚款幅度。违反第二十八条并妨碍机动车停放或者通行，逾期不改正的，处二百元至一千元罚款。 -/
def obstructionFinePermitted
    (article28Violation obstructsParking obstructsPassage missedCorrectionDeadline : Bool)
    (amount : Nat) : Bool :=
  article28Violation && (obstructsParking || obstructsPassage) && missedCorrectionDeadline &&
    decide (200 ≤ amount ∧ amount ≤ 1000)

theorem obstructionFineIncludesEndpoints :
    obstructionFinePermitted true false true true 200 = true ∧
    obstructionFinePermitted true false true true 1000 = true := ⟨rfl, rfl⟩

example : obstructionFinePermitted true true false true 500 = true := rfl
example : obstructionFinePermitted true true false true 199 = false := rfl
example : obstructionFinePermitted true true false false 500 = false := rfl

end LocalLaw.«湖北省».«黄石市».«黄石市停车场建设管理条例»
