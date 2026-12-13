import Std

/- 《长春汽车经济技术开发区条例》
长春市人民代表大会常务委员会 · 索引公布日 2014-04-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
-/

namespace LocalLaw.«吉林省».«长春市».«长春汽车经济技术开发区条例»

/- 原文
第四条　汽开区的管辖区域为东起普阳街、长沈铁路，南接公主岭市范家屯镇，西至西新开河，北到景阳大路、支农路、长春西湖。
-/

/- 汽开区管辖区域的四至。按方位列出原文的地理标志 -/
inductive BoundaryDirection where
  | east | south | west | north

def boundaryLandmarks : BoundaryDirection → List String
  | .east => ["普阳街", "长沈铁路"]
  | .south => ["公主岭市范家屯镇"]
  | .west => ["西新开河"]
  | .north => ["景阳大路", "支农路", "长春西湖"]

theorem northBoundaryIncludesWestLake :
    (boundaryLandmarks .north).contains "长春西湖" = true := by decide

example : (boundaryLandmarks .east).contains "长沈铁路" = true := by decide
example : (boundaryLandmarks .west).contains "长春西湖" = false := by decide

end LocalLaw.«吉林省».«长春市».«长春汽车经济技术开发区条例»
