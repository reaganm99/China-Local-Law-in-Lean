import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十二条（节选）　在海南自由贸易港内注册的国际海运及其辅助性企业向境外支付运费及相关费用，符合规定的免于办理税务备案。
区域协作及地方政策中明确对应的对象与事项
-/
-- 仅核海南自由贸易港内注册企业向境外支付且符合规定时免税务备案的费用类型。第一项取「国际海运及其辅助性企业」这类主体或条件，第二项取「运费」这类对应事项。
def listedPair_b4a055744cc3_42 (scope item : String) : Bool :=
  (["国际海运及其辅助性企业"] : List String).contains scope && (["运费", "相关费用"] : List String).contains item
theorem rule_b4a055744cc3_42 (s i : String) :
    listedPair_b4a055744cc3_42 s i = true ↔ s ∈ (["国际海运及其辅助性企业"] : List String) ∧ i ∈ (["运费", "相关费用"] : List String) := by
  simp only [listedPair_b4a055744cc3_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b4a055744cc3_42 "国际海运及其辅助性企业" "运费" = true := by decide
example : listedPair_b4a055744cc3_42 "国际海运及其辅助性企业" "相关费用" = true := by decide
example : listedPair_b4a055744cc3_42 "国际海运及其辅助性企业" "未列事项" = false := by decide
example : listedPair_b4a055744cc3_42 "未列对象" "相关费用" = false := by decide

end LocalLaw.Supplement
