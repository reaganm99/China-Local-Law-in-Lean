import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十五条（节选）　自贸试验区加强与香港特别行政区、澳门特别行政区在经贸、文化、科技、金融、医疗、物流等领域合作，与台湾地区开展先进制造业和现代服务业的合作，加强人文交流。
地方服务对象、资金分配和明列政策事项
-/
-- 核对与自贸试验区合作的领域，不混入另列的对台合作事项。第一项取「香港特别行政区」这类主体或条件，第二项取「经贸」这类对应事项。
def listedPair_ad3144615eaa_55 (scope item : String) : Bool :=
  (["香港特别行政区", "澳门特别行政区"] : List String).contains scope && (["经贸", "文化", "科技", "金融", "医疗", "物流"] : List String).contains item
theorem rule_ad3144615eaa_55 (s i : String) :
    listedPair_ad3144615eaa_55 s i = true ↔ s ∈ (["香港特别行政区", "澳门特别行政区"] : List String) ∧ i ∈ (["经贸", "文化", "科技", "金融", "医疗", "物流"] : List String) := by
  simp only [listedPair_ad3144615eaa_55, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad3144615eaa_55 "香港特别行政区" "经贸" = true := by decide
example : listedPair_ad3144615eaa_55 "澳门特别行政区" "物流" = true := by decide
example : listedPair_ad3144615eaa_55 "香港特别行政区" "未列事项" = false := by decide
example : listedPair_ad3144615eaa_55 "未列对象" "物流" = false := by decide

end LocalLaw.Supplement
