import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《黔南布依族苗族自治州500米口径球面射电望远镜电磁波宁静区环境保护条例》 · 原文第 84 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13cf58665771
原第八条中的"县级人民政府"统一修改为："电磁波宁静区所在地县级人民政府"。

第八条用语替换的匹配条件。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016d13cf58665771

def checkRule
    («原第八条» : Bool)
    («原表述为县级人民政府» : Bool) : Bool :=
  «原第八条» && «原表述为县级人民政府»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016d13cf58665771
