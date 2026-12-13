import Std

/- 《河北省渔业船舶管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
-/

namespace LocalLaw.«河北省».«本级».«河北省渔业船舶管理条例»

/- 原文
第二十二条　渔业船舶所有者需要变更渔业船舶下列事项的，应当向原登记部门申请办理变更登记：
（一）船名；
（二）船舶主尺度、吨位或者船舶种类；
（三）船舶主机类型、数量或者功率；
（四）船舶所有者姓名、名称或者地址，船舶所有权发生转移的除外；
（五）船舶产权的共有情况；
（六）船舶抵押合同、租赁合同。
-/

/- 第一项至第六项。所有者拟变更列明事项时须向原登记部门申请变更登记，其中所有者姓名、名称或地址的变更排除所有权转移情形 -/
inductive RegistrationChange where
  | vesselName | dimensionsTonnageOrType | engineDetails
  | ownerDetails | coOwnership | mortgageOrLease

def requiresOriginalRegistrationApplication
    (change : RegistrationChange) (ownershipTransferred : Bool) : Bool :=
  match change with
  | .ownerDetails => !ownershipTransferred
  | _ => true

theorem vesselNameStillTriggersApplication :
    requiresOriginalRegistrationApplication .vesselName true = true ∧
    requiresOriginalRegistrationApplication .ownerDetails true = false := by decide

example : requiresOriginalRegistrationApplication .ownerDetails false = true := by decide
example : requiresOriginalRegistrationApplication .ownerDetails true = false := by decide
example : requiresOriginalRegistrationApplication .mortgageOrLease false = true := by decide

/- 原文
第三十八条　沿海设区的市、县（市）人民政府应当根据经济社会发展需要，依据国土空间规划，统筹渔业港口布局，编制本地渔业港口建设规划，报省人民政府渔业行政主管部门备案。
对投入使用并符合规划建设要求，需要认定为渔业港口的，由港口所在地县级人民政府提出认定申请，经设区的市人民政府同意，报省人民政府渔业行政主管部门审核，由省人民政府批准后公布。
渔业港口建设使用土地和水域的，按照城乡规划、土地、海洋生态环境保护、海域使用、河道和航道管理等法律、法规的规定办理。
-/

/- 第二款渔业港口认定。对已投入使用并符合规划建设要求且需要认定的港口，由所在地县级政府提出申请，设区的市政府同意后报省政府渔业行政主管部门审核，省政府批准后公布 -/
def readyToAnnouncePortRecognition
    (inUse meetsPlan needsRecognition countyApplied cityAgreed
      fisheriesReviewed provinceApproved : Bool) : Bool :=
  inUse && meetsPlan && needsRecognition && countyApplied && cityAgreed &&
    fisheriesReviewed && provinceApproved

theorem withoutProvincialApprovalNotReady :
    readyToAnnouncePortRecognition true true true true true true false = false := by decide

example : readyToAnnouncePortRecognition true true true true true true true = true := by decide
example : readyToAnnouncePortRecognition true false true true true true true = false := by decide
example : readyToAnnouncePortRecognition true true true true false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省渔业船舶管理条例»
