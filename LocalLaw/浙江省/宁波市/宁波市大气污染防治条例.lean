import Std

/- 《宁波市大气污染防治条例》
宁波市人民代表大会 · 索引公布日 2016-06-08
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市大气污染防治条例»

/- 原文
第三十三条　本市优先发展轨道交通、公共汽车等公共交通，鼓励公民绿色出行,每年开展城市无车日活动。
国家机关、事业单位、国有企业和城市公共交通、环境卫生等行业应当推广使用新能源或者清洁能源机动车。鼓励其他单位和个人使用新能源或者清洁能源机动车。
本市每年新增或者更新的城市公共汽车中新能源或者清洁能源汽车的比例应当达到百分之五十以上，并逐步提高。
-/

/- 第三款固定比例下限。以本市当年新增或者更新的城市公共汽车数为分母，新能源或者清洁能源汽车数按车辆去重合计 -/
def meetsMinimumBusShare (total qualifying : Nat) : Prop :=
  0 < total ∧ qualifying ≤ total ∧ total ≤ 2 * qualifying

theorem minimumShareAtHalf (half : Nat) (positive : 0 < half) :
    meetsMinimumBusShare (2 * half) half := by
  unfold meetsMinimumBusShare
  omega

example : meetsMinimumBusShare 10 5 := by
  unfold meetsMinimumBusShare
  decide

example : ¬ meetsMinimumBusShare 11 5 := by
  unfold meetsMinimumBusShare
  decide

/- 原文
第三十九条　环境保护、公安、交通运输、海事、海洋渔业等部门，应当加强对机动车、船舶污染物排放的监督检查，发现在用机动车、船舶污染物排放超过规定标准的，应当责令限期维修，经复检达标后方可使用。
-/

/- 在用车船超标后的恢复使用条件。对检查发现排放超标的在用机动车或船舶，模型只判断本条所设复检条件 -/
def resumptionBarredByArticle39 (inUseVehicleOrVessel excessFound reinspectionPassed : Bool) : Bool :=
  inUseVehicleOrVessel && excessFound && !reinspectionPassed

theorem failedReinspectionBarsResumption :
    resumptionBarredByArticle39 true true false = true := by
  rfl

example : resumptionBarredByArticle39 true true true = false := by
  rfl

example : resumptionBarredByArticle39 true false false = false := by
  rfl

end LocalLaw.«浙江省».«宁波市».«宁波市大气污染防治条例»
