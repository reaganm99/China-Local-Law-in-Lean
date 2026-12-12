import Std

/- 《南京市玄武湖景区保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2010-06-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
-/

namespace LocalLaw.«江苏省».«南京市».«南京市玄武湖景区保护条例»

/- 原文
第二十二条　玄武湖常规水位应当保持在黄海标高十点二米、正负五厘米范围内。水位不足或者超出范围时，玄武湖管理机构应当告知城市排水行政主管部门，城市排水行政主管部门应当及时引水、排水。
-/

/- 玄武湖常规水位。以厘米表示黄海标高，常规水位须在1015至1025厘米之间，含端点。超出范围时启动告知及相应引水或排水。 -/
def normalWaterLevel (centimeters : Int) : Bool :=
  decide (1015 ≤ centimeters ∧ centimeters ≤ 1025)

theorem normalWaterLevelIncludesEndpoints :
    normalWaterLevel 1015 = true ∧ normalWaterLevel 1025 = true := by
  decide

example : normalWaterLevel 1020 = true := by decide
example : normalWaterLevel 1014 = false := by decide
example : normalWaterLevel 1026 = false := by decide

/- 原文
第三十一条　在景区开展大型游乐、体育活动，拍摄商业性影视作品等，应当在指定的时间、区域内进行。
-/

/- 景区大型游乐、体育活动和商业性影视拍摄等活动。适用活动同时满足指定时间和指定区域要求。 -/
def meetsActivityTimingAndArea (designatedTime designatedArea : Bool) : Bool :=
  designatedTime && designatedArea

theorem designatedTimeStillRequiresDesignatedArea (area : Bool) :
    meetsActivityTimingAndArea true area = area := by
  cases area <;> decide

example : meetsActivityTimingAndArea true true = true := by decide
example : meetsActivityTimingAndArea false true = false := by decide
example : meetsActivityTimingAndArea true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市玄武湖景区保护条例»
