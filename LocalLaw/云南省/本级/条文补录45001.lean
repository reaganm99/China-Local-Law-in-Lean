import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第二十六条（节选）　本条例具体应用的问题由省军事设施保护委员会负责解释。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅核对法定解释机关。第一项取「本条例具体应用的问题」这类主体或条件，第二项取「省军事设施保护委员会」这类对应事项。
def listedPair_e58606bd90ad_26 (scope item : String) : Bool :=
  (["本条例具体应用的问题"] : List String).contains scope && (["省军事设施保护委员会"] : List String).contains item
theorem rule_e58606bd90ad_26 (s i : String) :
    listedPair_e58606bd90ad_26 s i = true ↔ s ∈ (["本条例具体应用的问题"] : List String) ∧ i ∈ (["省军事设施保护委员会"] : List String) := by
  simp only [listedPair_e58606bd90ad_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e58606bd90ad_26 "本条例具体应用的问题" "省军事设施保护委员会" = true := by decide
example : listedPair_e58606bd90ad_26 "本条例具体应用的问题" "省军事设施保护委员会" = true := by decide
example : listedPair_e58606bd90ad_26 "本条例具体应用的问题" "未列事项" = false := by decide
example : listedPair_e58606bd90ad_26 "未列对象" "省军事设施保护委员会" = false := by decide

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第八条（节选）　地方气象事业建设的主要任务是：（一）为地方经济建设和防灾减灾服务的大气探测、气象通信、信息、气象灾害的监测和预警系统及其基础设施建设；（二）与农业综合开发有关的气候资源开发利用、生态环境保护等应用气候工作；
地方民生与行业管理的明确范围及对应职责
-/
-- 仅译第二项与农业综合开发有关的应用气候工作。第一项取「地方气象事业建设」这类主体或条件，第二项取「气候资源开发利用」这类对应事项。
def listedPair_c062fce615cc_8 (scope item : String) : Bool :=
  (["地方气象事业建设"] : List String).contains scope && (["气候资源开发利用", "生态环境保护"] : List String).contains item
theorem rule_c062fce615cc_8 (s i : String) :
    listedPair_c062fce615cc_8 s i = true ↔ s ∈ (["地方气象事业建设"] : List String) ∧ i ∈ (["气候资源开发利用", "生态环境保护"] : List String) := by
  simp only [listedPair_c062fce615cc_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c062fce615cc_8 "地方气象事业建设" "气候资源开发利用" = true := by decide
example : listedPair_c062fce615cc_8 "地方气象事业建设" "生态环境保护" = true := by decide
example : listedPair_c062fce615cc_8 "地方气象事业建设" "未列事项" = false := by decide
example : listedPair_c062fce615cc_8 "未列对象" "生态环境保护" = false := by decide

end LocalLaw.Supplement
