import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第六十四条（节选）　本条例下列用语的含义：地震监测台网，是由若干地震监测台站组成的用于地震信息检测、传输和处理的地震观测网络。
地震监测台网的定义
-/
-- 地震监测台网的定义。限地震台站组成的观测网络，核对地震信息检测传输和处理三项功能。
def quakeNetwork_6f8d478bc6cb_64 (multipleStations observationNetwork detects transmits processes : Bool)  : Bool :=
  multipleStations && observationNetwork && detects && transmits && processes
theorem rule_6f8d478bc6cb_64 : quakeNetwork_6f8d478bc6cb_64 true true true true true = true ∧ quakeNetwork_6f8d478bc6cb_64 false true true true true = false := by decide
example : quakeNetwork_6f8d478bc6cb_64 true true true true true = true := by decide
example : quakeNetwork_6f8d478bc6cb_64 false true true true true = false := by decide
example : quakeNetwork_6f8d478bc6cb_64 true true true false true = false := by decide
example : quakeNetwork_6f8d478bc6cb_64 true true true true false = false := by decide

end LocalLaw.Supplement
