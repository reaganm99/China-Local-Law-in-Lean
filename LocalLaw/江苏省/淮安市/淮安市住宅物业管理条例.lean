import Std

/- 《淮安市住宅物业管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2021-12-09
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市住宅物业管理条例»

/- 原文
第十九条　符合下列条件之一的，应当召开首次业主大会或者业主代表大会会议：
（一）住宅物业管理区域内房屋出售并交付使用的建筑面积达到百分之五十以上的；
（二）住宅物业管理区域内业主已入住户数的比例达到百分之五十以上的。
-/

/- 住宅物业管理区域首次业主大会或业主代表大会。房屋出售并交付使用面积比例、业主入住户数比例任一达到百分之五十即触发首次会议义务。 -/
def meetsHalf (part total : Nat) : Bool :=
  decide (0 < total ∧ total ≤ 2 * part)

def requiresFirstMeeting (deliveredArea totalArea occupiedHomes totalHomes : Nat) : Bool :=
  meetsHalf deliveredArea totalArea || meetsHalf occupiedHomes totalHomes

theorem bothBelowHalfDoNotTriggerFirstMeeting (a totalA n totalN : Nat)
    (ha : 2 * a < totalA) (hn : 2 * n < totalN) :
    requiresFirstMeeting a totalA n totalN = false := by
  simp [requiresFirstMeeting, meetsHalf, Nat.not_le_of_lt ha, Nat.not_le_of_lt hn]

example : requiresFirstMeeting 50 100 4 10 = true := by decide
example : requiresFirstMeeting 49 100 5 10 = true := by decide
example : requiresFirstMeeting 49 100 4 10 = false := by decide

/- 原文
第七十条　住宅物业配置电梯的，建设单位应当在交付使用前按照建筑安装总费用百分之一的比例交存资金，专项用于电梯、消防等设施设备的更新和改造。该资金归业主所有，纳入住宅物业管理区域住宅专项维修资金管理。
-/

/- 配置电梯的住宅物业建设单位。建设单位须在交付使用前按建筑安装总费用的百分之一交存专项资金，交存额以建筑安装总费用计量单位的百分之一为单位。 -/
def elevatorDepositSatisfied (hasElevator depositedBeforeDelivery : Bool)
    (installationCost depositedHundredths : Nat) : Prop :=
  hasElevator = true → depositedBeforeDelivery = true ∧ depositedHundredths = installationCost

theorem exactPreDeliveryDepositSatisfiesElevatorRule (cost amount : Nat)
    (h : amount = cost) : elevatorDepositSatisfied true true cost amount := by
  intro _
  exact ⟨rfl, h⟩

example : elevatorDepositSatisfied true true 125 125 := by
  unfold elevatorDepositSatisfied
  decide
example : ¬ elevatorDepositSatisfied true false 125 125 := by
  unfold elevatorDepositSatisfied
  decide
example : ¬ elevatorDepositSatisfied true true 125 124 := by
  unfold elevatorDepositSatisfied
  decide

end LocalLaw.«江苏省».«淮安市».«淮安市住宅物业管理条例»


/- 《淮安市住宅物业管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2021-12-09
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市住宅物业管理条例».Extra13

/- 原文
第十三条　建设单位在办理房屋所有权首次登记时应当将住宅物业管理区域内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业服务用房及其占用范围内的建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载。
-/

/- 首次登记时一并申请共有登记。建设单位首次登记时须对依法属于业主的共有项目及占地使用权一并申请登记 -/
def commonPropertyRegistration (constructionEntity firstTitleRegistration statutorilySharedProperty : Bool) : Bool :=
  constructionEntity && firstTitleRegistration && statutorilySharedProperty

theorem commonPropertyRegistrationBoundary :
    commonPropertyRegistration true true true = true ∧ commonPropertyRegistration true true false = false := by decide

example : commonPropertyRegistration true true true = true := by decide
example : commonPropertyRegistration true true false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市住宅物业管理条例».Extra13
