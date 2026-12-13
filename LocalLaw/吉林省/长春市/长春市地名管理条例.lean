import Std

/- 《长春市地名管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-06-03，施行日 2021-06-03
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
-/

namespace LocalLaw.«吉林省».«长春市».«长春市地名管理条例»

/- 原文
第八条　具有历史文化价值和纪念意义的在用地名不得更名，非在用地名可以按照地域就近原则，在地名命名时优先采用。
-/

/- 在用禁止与非在用优先。在用且具有历史文化价值和纪念意义的地名禁止更名。非在用地名可就近优先采用。 -/
def historicNameRenameBar8 (inUse historicalCulturalValue commemorativeSignificance : Bool) : Bool := inUse && historicalCulturalValue && commemorativeSignificance
theorem historicNameRenameBar8Positive : historicNameRenameBar8 true true true = true := rfl
example : historicNameRenameBar8 true true true = true := rfl
example : historicNameRenameBar8 false true true = false := rfl
def unusedNamePriority8 (inUse nearby historicalCulturalValue commemorativeSignificance : Bool) : Bool :=
  !inUse && nearby && historicalCulturalValue && commemorativeSignificance
example : unusedNamePriority8 false true true true = true := rfl
example : unusedNamePriority8 false false true true = false := rfl

/- 原文
第九条　地名应当保持稳定，除依照法律、法规规定应当更名外，其他需要更改的地名，应当随着社会发展，逐步进行调整。
-/

/- 全文。除依法应更名外，其他需要更改的地名随社会发展逐步调整。 -/
def gradualRenaming9 (requiresChange legallyMandated tracksSocialDevelopment gradual : Bool) : Bool := requiresChange && (legallyMandated || (tracksSocialDevelopment && gradual))
theorem gradualRenaming9Positive : gradualRenaming9 true false true true = true := rfl
example : gradualRenaming9 true false true true = true := rfl
example : gradualRenaming9 true false true false = false := rfl

/- 原文
第十六条　门牌号的编排采用距离编码办法，以距离起点的米数确定门牌号。
街两侧建筑物的门牌号，东侧为双号，西侧为单号；路两侧建筑物的门牌号，南侧为双号，北侧为单号。
-/

/- 距离和单双号。门牌依据距起点米数编码，街东偶西奇、路南偶北奇。 -/
inductive AddressSide16 where
  | eastStreet | westStreet | southRoad | northRoad

def addressNumberConforms16 (side : AddressSide16) (distanceMeters encodedNumber : Nat) : Bool :=
  decide (distanceMeters = encodedNumber) &&
    (match side with
     | .eastStreet | .southRoad => decide (encodedNumber % 2 = 0)
     | .westStreet | .northRoad => decide (encodedNumber % 2 = 1))

theorem eastStreetEven16 : addressNumberConforms16 .eastStreet 10 10 = true := by decide
example : addressNumberConforms16 .northRoad 11 11 = true := by decide
example : addressNumberConforms16 .eastStreet 11 11 = false := by decide
example : addressNumberConforms16 .southRoad 10 12 = false := by decide

/- 原文
第十九条　地名标志是由政府确认标示地名的牌、碑、匾等法定标志物，是公益性的公共基础设施。
-/

/- 全文。地名标志须经政府确认、标示地名并为公益性公共基础设施。 -/
def officialPlaceSign19 (governmentApproved namesPlace legalMarker publicInfrastructure : Bool) : Bool := governmentApproved && namesPlace && legalMarker && publicInfrastructure
theorem officialPlaceSign19Positive : officialPlaceSign19 true true true true = true := rfl
example : officialPlaceSign19 true true true true = true := rfl
example : officialPlaceSign19 false true true true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市地名管理条例»
