import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《秦皇岛市海岸线保护条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ae5ef6390e
市海洋渔业主管部门应当会同有关部门，组织编制全市海水浴场、海上垂钓以及其他海洋休闲娱乐区等公众近海亲海场所建设标准，规范海岸线利用秩序。

行为要求。主体为市海洋渔业主管部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081819150458d019169ae5ef6390e

def checkRule
    («主体为市海洋渔业主管部门» : Bool)
    («已确认适用» : Bool)
    («行为_会同有关部门，组织编制全市海水浴场、海上垂钓以及其他海洋休闲娱乐区等公众近海亲海场所建设标准，规范海岸线利用秩序» : Option Bool) : Option Bool :=
  if «主体为市海洋渔业主管部门» && «已确认适用» then
    «行为_会同有关部门，组织编制全市海水浴场、海上垂钓以及其他海洋休闲娱乐区等公众近海亲海场所建设标准，规范海岸线利用秩序»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081819150458d019169ae5ef6390e
