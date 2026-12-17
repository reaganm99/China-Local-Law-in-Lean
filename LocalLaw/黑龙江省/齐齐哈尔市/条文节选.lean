import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《齐齐哈尔市城市房屋安全管理条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123f2952ce
本条例适用于本市行政区域内城镇国有土地上已经合法建成并且交付使用房屋（以下简称房屋）的安全管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128123f2952ce

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_城镇国有土地上已经合法建成并且交付使用房屋（以下简称房屋）的安全管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_城镇国有土地上已经合法建成并且交付使用房屋（以下简称房屋）的安全管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128123f2952ce

/- 《齐齐哈尔市防震减灾条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818e3ac59a9
在本市行政区域内从事地震监测预报、地震灾害预防、地震应急救援等防震减灾活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612818e3ac59a9

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事地震监测预报、地震灾害预防、地震应急救援等防震减灾活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_从事地震监测预报、地震灾害预防、地震应急救援等防震减灾活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612818e3ac59a9
