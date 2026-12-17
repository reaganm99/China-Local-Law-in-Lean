import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《甘肃省城乡规划条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3464fbd4310a
在本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，适用本条例。

适用范围。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.Vff8081817c26c71c017c3464fbd4310a

def checkRule
    («本省行政区域内制定和实施城乡规划» : Bool)
    («规划区内进行建设活动» : Bool) : Bool :=
  «本省行政区域内制定和实施城乡规划» || «规划区内进行建设活动»

theorem checks :
    checkRule false false = false ∧
    checkRule true false = true ∧
    checkRule false true = true := by decide

end LocalLaw.Excerpts.Vff8081817c26c71c017c3464fbd4310a

/- 《甘肃省矿产资源管理条例》 · 原文第 237 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e6cbc1d9d
任何企业和个人不得销售无统一发票的矿产品。

禁止。主体为任何企业和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161285e6cbc1d9d

def checkRule
    («主体为任何企业和个人» : Bool)
    («已确认适用» : Bool)
    («行为_销售无统一发票的矿产品» : Option Bool) : Option Bool :=
  if «主体为任何企业和个人» && «已确认适用» then
    «行为_销售无统一发票的矿产品».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161285e6cbc1d9d
