import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《本溪市人参产业发展条例》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282978956c50
在本市行政区域内从事人参种植、加工、经营、检验、鉴定、品牌建设以及人参文化及其开发利用等人参产业相关活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282978956c50

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事人参种植、加工、经营、检验、鉴定、品牌建设以及人参文化及其开发利用等人参产业相关活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_从事人参种植、加工、经营、检验、鉴定、品牌建设以及人参文化及其开发利用等人参产业相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282978956c50

/- 《本溪市住房公积金管理条例》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747c19165d0b85
本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808174686e4f01747c19165d0b85

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_住房公积金的缴存、提取、使用、管理和监督» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_住房公积金的缴存、提取、使用、管理和监督»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808174686e4f01747c19165d0b85

/- 《本溪市旅游促进条例》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c1826392
本市行政区域内旅游业的促进和发展，规划编制和资源保护开发，旅游经营和旅游市场监督管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612821c1826392

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_旅游业的促进和发展，规划编制和资源保护开发，旅游经营和旅游市场监督管理等活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_旅游业的促进和发展，规划编制和资源保护开发，旅游经营和旅游市场监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612821c1826392
