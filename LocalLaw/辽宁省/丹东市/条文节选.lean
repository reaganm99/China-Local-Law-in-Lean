import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《丹东市地热水资源保护管理条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759769139861a6
新开发地热水资源的单位和个人要科学论证、按量定需，保持采补平衡。

工作要求。主体为新开发地热水资源的单位和个人。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd401759769139861a6

def checkRule
    («主体为新开发地热水资源的单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_科学论证、按量定需，保持采补平衡» : Option Bool) : Option Bool :=
  if «主体为新开发地热水资源的单位和个人» && «已确认适用» then
    «行为_科学论证、按量定需，保持采补平衡»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808175265dd401759769139861a6

/- 《丹东市城市市容和环境卫生管理条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff80818185c8ff270185c90053a70025
本条例适用于本市城市建成区和其他实行城市化管理的区域。

地域范围。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.Vff80818185c8ff270185c90053a70025

def checkRule
    («本市城市建成区» : Bool)
    («其他实行城市化管理的区域» : Bool) : Bool :=
  «本市城市建成区» || «其他实行城市化管理的区域»

theorem checks :
    checkRule false false = false ∧
    checkRule true false = true ∧
    checkRule false true = true := by decide

end LocalLaw.Excerpts.Vff80818185c8ff270185c90053a70025
