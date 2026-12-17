import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《中山市慈善万人行促进条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f91e366203aa
以中山市慈善万人行名义举行的活动及其相关促进工作，适用本条例。

慈善万人行适用范围。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.Vff80818187c296200187f91e366203aa

def checkRule
    («以中山市慈善万人行名义举行的活动» : Bool)
    («相关促进工作» : Bool) : Bool :=
  «以中山市慈善万人行名义举行的活动» || «相关促进工作»

theorem checks :
    checkRule false false = false ∧
    checkRule true false = true ∧
    checkRule false true = true := by decide

end LocalLaw.Excerpts.Vff80818187c296200187f91e366203aa
