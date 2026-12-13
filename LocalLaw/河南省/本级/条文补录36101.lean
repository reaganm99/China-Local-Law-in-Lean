import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第三十三条（节选）　经营者以排挤竞争对手为目的，低于成本价格销售商品的，监督检查部门应责令其改正。
违法事由与价格例外
-/
-- 只判断所引地方条款责令改正的职责触发条件。
def mustOrderCorrection_3f887d66067d_33 (competentInspector operator purposeOfExclusion belowCostSale : Bool) : Bool :=
  competentInspector && operator && purposeOfExclusion && belowCostSale
theorem rule_3f887d66067d_33 : mustOrderCorrection_3f887d66067d_33 true true true true = true ∧ mustOrderCorrection_3f887d66067d_33 true true true false = false := by decide
example : mustOrderCorrection_3f887d66067d_33 true true true true = true := by decide
example : mustOrderCorrection_3f887d66067d_33 true true true false = false := by decide
example : mustOrderCorrection_3f887d66067d_33 true true false true = false := by decide
example : mustOrderCorrection_3f887d66067d_33 false true true true = false := by decide

end LocalLaw.Supplement
