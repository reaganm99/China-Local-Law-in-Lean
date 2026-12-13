import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十条（节选）　确需使用的，应当报省保密部门审核同意，
地方事项的权利保障与职责
-/
-- 只核确有需要分支中的报审机关及审核同意，其他条件不在本项内。
def priorReview_7de1530649c5_20 (necessityEstablished submittedToProvince approval : Bool) : Bool :=
  necessityEstablished && submittedToProvince && approval
theorem rule_7de1530649c5_20 : priorReview_7de1530649c5_20 true true true = true ∧ priorReview_7de1530649c5_20 true false true = false := by decide
example : priorReview_7de1530649c5_20 true true true = true := by decide
example : priorReview_7de1530649c5_20 true false true = false := by decide
example : priorReview_7de1530649c5_20 true true false = false := by decide

end LocalLaw.Supplement
