import Std

/- 《台州市物业管理条例》
台州市人民代表大会常务委员会 · 索引公布日 2026-04-10，施行日 2026-04-10
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
-/

namespace LocalLaw.«浙江省».«台州市».«台州市物业管理条例»

/- 原文
第十八条　业主投票权数，可以按照下列方法认定：
（一）业主人数，按照专有部分的数量计算，一个专有部分按一人计算。但建设单位尚未出售和虽已出售但尚未交付的部分，以及同一业主拥有一个以上专有部分的，按一人计算；业主总人数按照前述的统计总和计算。
（二）专有部分面积按照不动产登记簿记载的面积计算；尚未进行登记的，暂按测绘机构的实测面积计算；尚未进行实测的，暂按房屋买卖合同记载的面积计算；建筑物总面积按照前述的统计总和计算。
-/

/- 第二项专有部分面积的认定顺序。依次优先采用登记簿记载面积、实测面积及房屋买卖合同记载面积 -/
def areaForVote (registered surveyed contract : Option Nat) : Option Nat :=
  registered.orElse (fun _ => surveyed.orElse (fun _ => contract))

theorem surveyTakesPrecedenceOverContract (measured : Nat) (contract : Option Nat) :
    areaForVote none (some measured) contract = some measured := by rfl

example : areaForVote (some 90) (some 89) (some 88) = some 90 := by decide
example : areaForVote none none (some 88) = some 88 := by decide
example : areaForVote none none none = none := by decide

/- 原文
第四十五条　经业主大会决定，物业管理区域内依法划定的公共停车泊位可以向业主和非业主使用人之外的单位和个人开放，并收取临时停车费。临时停车费扣除合理成本后，主要用于补充专项维修资金，也可以按照业主大会的决定使用。
-/

/- 向业主和非业主使用人之外开放公共停车泊位。对外有偿临时开放限于管理区域内依法划定的公共停车泊位，并须经业主大会决定 -/
def externalPaidParkingPermitted
    (lawfulPublicSpaceInArea ownersAssemblyDecision : Bool) : Bool :=
  lawfulPublicSpaceInArea && ownersAssemblyDecision

theorem noExternalParkingWithoutOwnersDecision (lawfulPublicSpaceInArea : Bool) :
    externalPaidParkingPermitted lawfulPublicSpaceInArea false = false := by
  cases lawfulPublicSpaceInArea <;> decide

example : externalPaidParkingPermitted true true = true := by decide
example : externalPaidParkingPermitted false true = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市物业管理条例»
