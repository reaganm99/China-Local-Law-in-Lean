import Std

/- 《天津市拥军优属条例》
天津市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
-/

namespace LocalLaw.«天津市».«本级».«天津市拥军优属条例»

/- 原文
第一条　为了加强拥军优属工作，巩固发展军政军民团结，营造关心国防、热爱军队、尊崇军人的良好社会氛围，支持国防和军队建设，根据《中华人民共和国军人地位和权益保障法》、《中华人民共和国退役军人保障法》、《军人抚恤优待条例》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 条例的制定依据与地方实际。制定依据包括军人地位和权益保障法等法律法规，并结合本市实际 -/
def hasStatedLegislativeBasis (legalBasis : Bool) (localCircumstances : Bool) : Bool :=
  legalBasis && localCircumstances

theorem hasStatedLegislativeBasisRule (legalBasis : Bool) (localCircumstances : Bool) :
    hasStatedLegislativeBasis legalBasis localCircumstances = (legalBasis && localCircumstances) := rfl

example : hasStatedLegislativeBasis true true = true := by decide
example : hasStatedLegislativeBasis true false = false := by decide

/- 原文
第三条　拥军优属工作坚持中国共产党的领导，发挥桥梁纽带作用，服务党和国家工作大局，服务国防和军队建设全局。
-/

/- 拥军优属工作原则。坚持党的领导并发挥桥梁纽带作用，服务党和国家工作大局与国防和军队建设全局 -/
def meetsMilitarySupportPrinciples (partyLeadership : Bool) (liaison : Bool) (servesNationalWork : Bool) (servesDefense : Bool) : Bool :=
  partyLeadership && liaison && servesNationalWork && servesDefense

theorem meetsMilitarySupportPrinciplesRule (partyLeadership : Bool) (liaison : Bool) (servesNationalWork : Bool) (servesDefense : Bool) :
    meetsMilitarySupportPrinciples partyLeadership liaison servesNationalWork servesDefense = (partyLeadership && liaison && servesNationalWork && servesDefense) := rfl

example : meetsMilitarySupportPrinciples true true true true = true := by decide
example : meetsMilitarySupportPrinciples true true true false = false := by decide

/- 原文
第十七条　本市行政区域内的公路、桥梁、隧道、渡口等收费交通站点对军车免收通行费，各类停车场对军车免收停车费。
-/

/- 军车收费豁免。本市收费交通站点通行费和各类停车场停车费对军车免收 -/
def exemptMilitaryVehicleFee (inCity : Bool) (militaryVehicle : Bool) (tollPoint : Bool) (parkingLot : Bool) : Bool :=
  inCity && militaryVehicle && (tollPoint || parkingLot)

theorem exemptMilitaryVehicleFeeRule (inCity : Bool) (militaryVehicle : Bool) (tollPoint : Bool) (parkingLot : Bool) :
    exemptMilitaryVehicleFee inCity militaryVehicle tollPoint parkingLot = (inCity && militaryVehicle && (tollPoint || parkingLot)) := rfl

example : exemptMilitaryVehicleFee true true true false = true := by decide
example : exemptMilitaryVehicleFee true true false true = true := by decide
example : exemptMilitaryVehicleFee true false false true = false := by decide

/- 原文
第二十条　烈士遗属、因公牺牲军人遗属、病故军人遗属、残疾军人等符合条件的抚恤优待对象按照国家和本市有关规定享受抚恤金、补助金等抚恤待遇。
-/

/- 抚恤待遇。抚恤优待对象符合国家和本市规定的条件时享受抚恤待遇 -/
def receivesPensionTreatment (preferredRecipient : Bool) (meetsApplicableConditions : Bool) : Bool :=
  preferredRecipient && meetsApplicableConditions

theorem receivesPensionTreatmentRule (preferredRecipient : Bool) (meetsApplicableConditions : Bool) :
    receivesPensionTreatment preferredRecipient meetsApplicableConditions = (preferredRecipient && meetsApplicableConditions) := rfl

example : receivesPensionTreatment true true = true := by decide
example : receivesPensionTreatment true false = false := by decide

/- 原文
第三十条　军人凭军官证、军士证、义务兵证、学员证等有效证件，残疾军人凭《中华人民共和国残疾军人证》，烈士遗属、因公牺牲军人遗属、病故军人遗属凭优待证，在本市行政区域内乘坐铁路旅客列车、轮船、长途客运班车和民航班机，享受购票、安检、候乘、通行等优先服务，随同出行的家属可以一同享受优先服务；残疾军人享受减收国内运输经营者对外公布票价百分之五十的优待。
军人、残疾军人凭证免费乘坐市内公共汽车、电车、轮渡和轨道交通工具。
-/

/- 乘车优待与票价。本市规定运输方式下凭对应有效证件享受优待，随行家属共享优先服务；残疾军人享受国内运输公布票价五折，军人和残疾军人凭证免费乘坐所列本市公交 -/
def getsTravelPriority (inCity : Bool) (listedPassengerMode : Bool) (eligibleCredential : Bool) : Bool :=
  inCity && listedPassengerMode && eligibleCredential

theorem getsTravelPriorityRule (inCity : Bool) (listedPassengerMode : Bool) (eligibleCredential : Bool) :
    getsTravelPriority inCity listedPassengerMode eligibleCredential = (inCity && listedPassengerMode && eligibleCredential) := rfl

example : getsTravelPriority true true true = true := by decide
example : getsTravelPriority true true false = false := by decide

def getsAccompanyingFamilyPriority (principalHasPriority accompanyingFamily : Bool) : Bool :=
  principalHasPriority && accompanyingFamily

theorem accompanyingFamilyPriorityRule (principalHasPriority accompanyingFamily : Bool) :
    getsAccompanyingFamilyPriority principalHasPriority accompanyingFamily =
      (principalHasPriority && accompanyingFamily) := rfl

def getsHalfFare (domesticPublishedFare disabledServiceMember eligibleCredential : Bool) : Bool :=
  domesticPublishedFare && disabledServiceMember && eligibleCredential

theorem halfFareRule (domesticPublishedFare disabledServiceMember eligibleCredential : Bool) :
    getsHalfFare domesticPublishedFare disabledServiceMember eligibleCredential =
      (domesticPublishedFare && disabledServiceMember && eligibleCredential) := rfl

def getsFreeLocalTransit (listedLocalTransit eligibleCredential serviceMember disabledServiceMember : Bool) : Bool :=
  listedLocalTransit && eligibleCredential && (serviceMember || disabledServiceMember)

theorem freeLocalTransitRule (listedLocalTransit eligibleCredential serviceMember disabledServiceMember : Bool) :
    getsFreeLocalTransit listedLocalTransit eligibleCredential serviceMember disabledServiceMember =
      (listedLocalTransit && eligibleCredential && (serviceMember || disabledServiceMember)) := rfl

example : getsAccompanyingFamilyPriority true true = true := by decide
example : getsAccompanyingFamilyPriority true false = false := by decide
example : getsHalfFare true true true = true := by decide
example : getsHalfFare true false true = false := by decide
example : getsFreeLocalTransit true true false true = true := by decide
example : getsFreeLocalTransit true false true false = false := by decide

/- 原文
第三十五条　本条例所称抚恤优待对象是指军人、服现役和退出现役的残疾军人、烈士遗属、因公牺牲军人遗属、病故军人遗属、军人家属、退役军人。
-/

/- 抚恤优待对象。对象包括军人、现役或退役残疾军人、三类遗属、军人家属和退役军人 -/
def isPreferredRecipient (serviceMember : Bool) (activeDisabled : Bool) (retiredDisabled : Bool) (martyrFamily : Bool) (dutyDeathFamily : Bool) (illnessDeathFamily : Bool) (militaryFamily : Bool) (veteran : Bool) : Bool :=
  serviceMember || activeDisabled || retiredDisabled || martyrFamily || dutyDeathFamily || illnessDeathFamily || militaryFamily || veteran

theorem isPreferredRecipientRule (serviceMember : Bool) (activeDisabled : Bool) (retiredDisabled : Bool) (martyrFamily : Bool) (dutyDeathFamily : Bool) (illnessDeathFamily : Bool) (militaryFamily : Bool) (veteran : Bool) :
    isPreferredRecipient serviceMember activeDisabled retiredDisabled martyrFamily dutyDeathFamily illnessDeathFamily militaryFamily veteran = (serviceMember || activeDisabled || retiredDisabled || martyrFamily || dutyDeathFamily || illnessDeathFamily || militaryFamily || veteran) := rfl

example : isPreferredRecipient false false false false false false false true = true := by decide
example : isPreferredRecipient false false false false false false false false = false := by decide

end LocalLaw.«天津市».«本级».«天津市拥军优属条例»
