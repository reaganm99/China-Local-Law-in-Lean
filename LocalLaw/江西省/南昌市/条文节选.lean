import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《南昌市公益林保护条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beacd5d01
本市行政区域内公益林的规划、营造、抚育、保护和管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161281beacd5d01

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_公益林的规划、营造、抚育、保护和管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_公益林的规划、营造、抚育、保护和管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161281beacd5d01

/- 《南昌市城市湖泊保护条例》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a1d7036ef
本条例适用于本市城市规划区内面积在2公顷以上自然或者人工形成的湖泊的保护。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161287a1d7036ef

def checkRule
    («属于本市城市规划区内所指地域» : Bool)
    («属于所列对象或事项_面积在2公顷以上自然或者人工形成的湖泊的保护» : Bool) : Bool :=
  «属于本市城市规划区内所指地域» && «属于所列对象或事项_面积在2公顷以上自然或者人工形成的湖泊的保护»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161287a1d7036ef

/- 《南昌市防雷减灾条例》 · 原文第 117 行起
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452ca76a310bc
气象主管机构应当加强对防雷装置使用单位维护人员的技术培训和指导。

行为要求。主体为气象主管机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081736bb19d017452ca76a310bc

def checkRule
    («主体为气象主管机构» : Bool)
    («已确认适用» : Bool)
    («行为_加强对防雷装置使用单位维护人员的技术培训和指导» : Option Bool) : Option Bool :=
  if «主体为气象主管机构» && «已确认适用» then
    «行为_加强对防雷装置使用单位维护人员的技术培训和指导»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081736bb19d017452ca76a310bc
