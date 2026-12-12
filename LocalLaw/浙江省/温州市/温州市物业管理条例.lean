import Std

/- 《温州市物业管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2026-04-08，施行日 2026-04-08
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
-/

namespace LocalLaw.«浙江省».«温州市».«温州市物业管理条例»

/- 原文
第十二条　业主人数按照建筑物专有部分的数量计算，一个专有部分按一人计算。建设单位尚未出售和虽已出售但尚未交付的部分，按一人计算；同一业主拥有一个以上专有部分的，按一人计算。
专有部分面积，以不动产登记簿记载为准；尚未进行不动产登记的，按测绘机构的实测面积计算；尚未进行实测的，按商品房买卖合同或者房屋征收补偿协议记载的面积计算。
-/

/- 第二款专有部分面积。依次采用登记簿面积、实测面积、合同或补偿协议记载面积 -/
def exclusiveArea (registered measured contractual : Option Nat) : Option Nat :=
  registered.orElse (fun _ => measured.orElse (fun _ => contractual))

theorem registeredAreaTakesPrecedence (area : Nat) (measured contractual : Option Nat) :
    exclusiveArea (some area) measured contractual = some area := rfl

example : exclusiveArea none (some 85) (some 90) = some 85 := rfl
example : exclusiveArea none none (some 90) ≠ some 85 := by decide

/- 原文
第二十四条　业主大会可以决定设立业主委员会候补成员，候补成员人数不得超过业主委员会成员总人数的二分之一。候补成员职务终止规则与业主委员会成员相同。候补成员可以列席业主委员会会议，但是没有表决权。
业主委员会任期内成员空缺的，由候补成员按照得票多少依次递补，并由业主委员会予以公示。
-/

/- 第一款候补成员名额。候补成员人数不得超过业主委员会成员总人数的一半 -/
def alternateCountWithinLimit (members alternates : Nat) : Prop :=
  2 * alternates ≤ members

theorem oddCommitteeRejectsRoundedUpAlternates (half : Nat) :
    ¬ alternateCountWithinLimit (2 * half + 1) (half + 1) := by
  unfold alternateCountWithinLimit
  omega

example : alternateCountWithinLimit 7 3 := by
  unfold alternateCountWithinLimit
  decide
example : ¬ alternateCountWithinLimit 7 4 := by
  unfold alternateCountWithinLimit
  decide

end LocalLaw.«浙江省».«温州市».«温州市物业管理条例»
