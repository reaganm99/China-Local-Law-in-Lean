import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《松原市人民代表大会常务委员会关于《松原市爱国卫生条例》第十八条的解释》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef45a89e32daa
《松原市爱国卫生条例》第十八条中关于“禁烟”的表述，是指“禁止吸烟”。

适用禁止吸烟的释义。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081818e750aac018ef45a89e32daa

def checkRule
    («松原市爱国卫生条例第十八条» : Bool)
    («所释用语为禁烟» : Bool) : Bool :=
  «松原市爱国卫生条例第十八条» && «所释用语为禁烟»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818e750aac018ef45a89e32daa
