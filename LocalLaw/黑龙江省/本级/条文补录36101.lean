import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十七条（节选）　经营者不得以排挤竞争对手或者独占市场为目的，在依法降价处理鲜活商品、季节性商品、积压商品或者因清偿债务、转产、拆迁、歇业等原因降价销售商品外，以低于成本的价格倾销。
违法事由与价格例外
-/
-- 两类降价例外均按原文和具体事实先行核实，只判断本项禁止条件。
def belowCost_edfff2d48ad5_17 (operator exclusion monopoly lawfulClearance listedOtherReason belowCostDumping : Bool) : Bool :=
  operator && (exclusion || monopoly) && !lawfulClearance && !listedOtherReason && belowCostDumping
theorem rule_edfff2d48ad5_17 : belowCost_edfff2d48ad5_17 true true false false false true = true ∧ belowCost_edfff2d48ad5_17 true true false true false true = false := by decide
example : belowCost_edfff2d48ad5_17 true true false false false true = true := by decide
example : belowCost_edfff2d48ad5_17 true true false true false true = false := by decide
example : belowCost_edfff2d48ad5_17 true false true false true true = false := by decide
example : belowCost_edfff2d48ad5_17 true false false false false true = false := by decide
example : belowCost_edfff2d48ad5_17 true true false false false false = false := by decide

end LocalLaw.Supplement
