import Std

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定»

/- 原文
第十四条　鼓励建立退役军人创业孵化基地、创业园区，为退役军人提供经营场地、投资融资等方面的优惠服务。对符合国家和自治区规定的退役军人创业孵化基地、创业园区，可以给予奖补资金。
鼓励金融机构提供符合退役军人创业需求的金融产品和服务，扩大退役军人信贷服务覆盖面。
支持、鼓励符合条件的退役军人创办的中小企业申请高新技术企业、专精特新中小企业认定和参与科技型中小企业评价。
-/

/- 创业载体奖补。退役军人创业孵化基地或创业园区同时符合国家和自治区规定的，可以给予奖补资金。 -/
def eligibleForIncubatorAward (incubator park national regional : Bool) : Bool :=
  (incubator || park) && national && regional

theorem eligibleParkRequiresBothStandards (national regional : Bool) :
    eligibleForIncubatorAward false true national regional = (national && regional) := by
  rfl

example : eligibleForIncubatorAward true false true true = true := by decide
example : eligibleForIncubatorAward false true true false = false := by decide
example : eligibleForIncubatorAward false false true true = false := by decide

/- 原文
第十八条　退役军人申请保障性住房，对符合条件的应当优先予以安排。
享受国家定期抚恤补助的退役军人承租公共租赁住房、保障性租赁住房，应当根据家庭困难程度适当给予租金减免。
-/

/- 保障性租赁住房租金减免。享受国家定期抚恤补助的退役军人承租公共租赁住房或保障性租赁住房时，应按家庭困难程度适当减免租金。 -/
def rentReductionRuleApplies (veteran regularPension publicRental affordableRental : Bool) : Bool :=
  veteran && regularPension && (publicRental || affordableRental)

theorem publicAndAffordableRentHaveSameConditions (veteran regularPension : Bool) :
    rentReductionRuleApplies veteran regularPension true false =
    rentReductionRuleApplies veteran regularPension false true := by
  rfl

example : rentReductionRuleApplies true true true false = true := by decide
example : rentReductionRuleApplies true true false true = true := by decide
example : rentReductionRuleApplies true false true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定»
