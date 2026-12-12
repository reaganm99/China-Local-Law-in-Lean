import Std

/- 《巴音郭楞蒙古自治州物业管理办法》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2019-02-15，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州物业管理办法»

/- 原文
第二十一条　解除或者终止物业服务合同，应当依据合同履行必要的通知义务；合同未约定通知期限的，应当提前九十日通知。
合同履行期限届满，业主委员会应当召开业主大会决定是否续签物业服务合同。决定续签的，应当与物业服务企业重新签订物业服务合同；决定不续签的，应当以书面形式通知该物业服务企业；未召开业主大会或者未作出续签决定，物业服务企业按照原合同继续提供物业服务的，原合同权利义务仍对双方具有约束力。
-/

/- 第一款通知期限。解除或者终止合同按合同通知期限办理，未约定时提前九十日通知。 -/
def meetsNoticeDays (agreed : Option Nat) (advance : Nat) : Prop :=
  agreed.getD 90 ≤ advance

theorem meetsNoticeDays_withoutAgreement (advance : Nat) :
    meetsNoticeDays none advance ↔ 90 ≤ advance := by
  rfl

example : meetsNoticeDays none 90 := by
  unfold meetsNoticeDays
  decide

example : ¬ meetsNoticeDays none 89 := by
  unfold meetsNoticeDays
  decide

/- 原文
第三十条　需要使用专项维修资金的，应当经维修和更新、改造共用部位、共用设施设备最小使用单元三分之二以上且专有部分占建筑物总面积三分之二以上的业主同意。
-/

/- 专项维修资金使用表决。同意业主人数和同意业主专有部分面积均须达到条文规定的三分之二门槛。 -/
def meetsMaintenanceVote (ownerCount consentingOwners totalArea consentingArea : Nat) : Prop :=
  2 * ownerCount ≤ 3 * consentingOwners ∧ 2 * totalArea ≤ 3 * consentingArea

theorem failsMaintenanceVote_of_areaShortfall
    (ownerCount consentingOwners totalArea consentingArea : Nat)
    (shortfall : 3 * consentingArea < 2 * totalArea) :
    ¬ meetsMaintenanceVote ownerCount consentingOwners totalArea consentingArea :=
  fun vote => (Nat.not_le_of_gt shortfall) vote.2

example : meetsMaintenanceVote 9 6 900 600 := by
  unfold meetsMaintenanceVote
  decide

example : ¬ meetsMaintenanceVote 9 6 900 599 := by
  unfold meetsMaintenanceVote
  decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州物业管理办法»
