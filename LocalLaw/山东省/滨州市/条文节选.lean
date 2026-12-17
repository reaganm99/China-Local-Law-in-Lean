import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《滨州市住宅物业管理条例》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186350e2b541b95
第二条本市行政区域内住宅物业（以下简称物业）区域内的物业服务管理及监督管理活动，适用本条例。

适用范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff808181862ee02d0186350e2b541b95

def checkRule
    («本市行政区域内的住宅物业区域内» : Bool)
    («属物业服务管理或监督管理活动» : Bool) : Bool :=
  «本市行政区域内的住宅物业区域内» && «属物业服务管理或监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181862ee02d0186350e2b541b95

/- 《滨州市城市节约用水条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a116c44a4ea4
本市行政区域内城市节约用水及其监督管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181869cd8610186a116c44a4ea4

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_城市节约用水及其监督管理活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_城市节约用水及其监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181869cd8610186a116c44a4ea4
