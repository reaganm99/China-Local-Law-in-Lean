import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《双鸭山市中心城区山体绿线保护管理条例》 · 原文第 75 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101637161a5172fa7
本条例自2018年7月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5b96214c50101637161a5172fa7

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180701)

theorem checks :
    checkRule 20180630 = false ∧
    checkRule 20180701 = true ∧
    checkRule 20180702 = true := by decide

end LocalLaw.Excerpts.V2c90e5b96214c50101637161a5172fa7
