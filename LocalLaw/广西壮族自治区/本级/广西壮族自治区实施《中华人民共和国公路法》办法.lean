import Std

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国公路法》办法»

/- 原文
第二十四条　货运车辆进入收费公路，应当按照核定吨位或者计重的方式收取车辆通行费。收取车辆通行费的车辆分类标准，按照国家和自治区规定执行。车辆行驶证上标注的吨位与国家公告的车辆吨位标准不一致的，按照国家公告的车辆吨位标准计量收费。
任何单位和个人不得拒缴、逃缴收费公路车辆通行费。
-/

/- 收费公路货运车辆的吨位不一致规则。行驶证标注吨位与国家公告的车辆吨位标准不一致时，按照国家公告的吨位标准计量收费。 -/
def specialTollTonnage (licensed announced : Nat) : Option Nat :=
  if licensed = announced then none else some announced

theorem differentTonnageUsesAnnouncedStandard (licensed announced : Nat)
    (h : licensed ≠ announced) : specialTollTonnage licensed announced = some announced := by
  simp [specialTollTonnage, h]

example : specialTollTonnage 8 10 = some 10 := by decide
example : specialTollTonnage 10 8 = some 8 := by decide
example : specialTollTonnage 10 10 = none := by decide

/- 原文
第二十九条　进入高速公路以及其他封闭式收费公路的车辆，应当凭通行卡（券）入出。有下列情形之一的，由收费单位按照自治区人民政府交通运输主管部门和价格主管部门的有关规定计费：
（一）无通行卡（券）的；
（二）持无效通行卡（券）的；
（三）逆向行驶或者U型行驶的；
（四）出入口车牌号与车辆不一致的。
-/

/- 高速公路和其他封闭式收费公路通行的特别计费情形。无卡券、卡券无效、逆向或U型行驶、出入口车牌号与车辆不一致，任一情形均触发收费单位按有关规定计费。 -/
inductive PassageCard where
  | absent | invalid | valid

def specialPassageToll (card : PassageCard) (reverse uTurn plateMismatch : Bool) : Bool :=
  let cardProblem := match card with
    | .absent | .invalid => true
    | .valid => false
  cardProblem || reverse || uTurn || plateMismatch

theorem uTurnTriggersSpecialToll (reverse plateMismatch : Bool) :
    specialPassageToll .valid reverse true plateMismatch = true := by
  cases reverse <;> rfl

example : specialPassageToll .invalid false false false = true := rfl
example : specialPassageToll .valid false false true = true := rfl
example : specialPassageToll .valid false false false = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国公路法》办法»
