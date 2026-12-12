import Std

/- 《天津市测绘条例》
天津市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
-/

namespace LocalLaw.«天津市».«天津市测绘条例»

/- 原文
第三十二条　向社会公开主要表现地在本市行政区域范围内的地图，应当报送市规划资源部门审核。景区图、街区图、地铁线路图等内容简单的地图除外。
-/

/- 须报市规划资源部门审核的公开地图及简单地图例外。向社会公开且主要表现地在天津市行政区域范围内的地图须报审，内容简单的地图可适用例外。 -/
def municipalMapReviewRequired (publiclyReleased primarilyInTianjin simpleContent : Bool) : Bool :=
  publiclyReleased && primarilyInTianjin && !simpleContent

theorem simpleMapIsExempt (publiclyReleased primarilyInTianjin : Bool) :
    municipalMapReviewRequired publiclyReleased primarilyInTianjin true = false := by
  simp [municipalMapReviewRequired]

example : municipalMapReviewRequired true true false = true := by decide
example : municipalMapReviewRequired true true true = false := by decide
example : municipalMapReviewRequired true false false = false := by decide

end LocalLaw.«天津市».«天津市测绘条例»
