import Std

/- 《上海市不动产登记若干规定》
上海市人民代表大会 · 索引公布日 2020-11-27，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
-/

namespace LocalLaw.«上海市».«本级».«上海市不动产登记若干规定»

/- 原文
第四条　不动产登记包括不动产首次登记、变更登记、转移登记、注销登记、更正登记、异议登记、预告登记、查封登记等。
-/

/- 列举登记类型。首次、变更、转移、注销、更正、异议、预告、查封登记均属于列举的不动产登记类型。 -/
def isEnumeratedRegistration4 (initial modification transfer cancellation correction objection advance seizure : Bool) : Bool :=
  initial || modification || transfer || cancellation || correction || objection || advance || seizure

theorem isEnumeratedRegistration4Positive : isEnumeratedRegistration4 false false false false false false false true = true := rfl
example : isEnumeratedRegistration4 false false false false false false false true = true := rfl
example : isEnumeratedRegistration4 false false false false false false false false = false := rfl

/- 原文
第二十条　因风貌保护、建筑保护等需要，在国有建设用地划拨决定书或者出让合同中明确应当予以保留的房屋，当事人可以在申请建设用地使用权首次登记时一并申请房屋所有权首次登记，也可以与该国有建设用地上其他新建房屋一并申请房屋所有权首次登记，并在不动产登记簿中注明相关事实。
-/

/- 全文。因保护需要，划拨决定书或出让合同明确保留的房屋可随用地首次登记或其他新建房屋首次登记一并申请，登记簿须注明相关事实。 -/
def canFileTogether20 (protectedNeed reservedByAllocation reservedByContract initialLandRegistration initialNewHouseRegistration : Bool) : Bool :=
  protectedNeed && (reservedByAllocation || reservedByContract) && (initialLandRegistration || initialNewHouseRegistration)

theorem canFileTogether20Positive : canFileTogether20 true false true true false = true := rfl
example : canFileTogether20 true false true true false = true := rfl
example : canFileTogether20 true false true false false = false := rfl
def mustRecordPreservation20 (coveredRegistration : Bool) (factNoted : Bool) : Bool :=
  !coveredRegistration || factNoted
example : mustRecordPreservation20 true true = true := rfl
example : mustRecordPreservation20 true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市不动产登记若干规定»
