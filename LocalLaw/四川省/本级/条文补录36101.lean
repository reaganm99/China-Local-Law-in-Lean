import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第十六条（节选）　所收集的个人图像、身份识别信息只能用于维护公共安全的目的；取得个人授权的除外。
地方事项的权利保障与职责
-/
-- 只核所列信息使用超出目的且未授权的情形，授权的内容和有效性另行核实。
def purposeLimit_183c35c39f87_16 (coveredData authorized publicSafetyPurpose : Bool) : Bool :=
  coveredData && !authorized && !publicSafetyPurpose
theorem rule_183c35c39f87_16 : purposeLimit_183c35c39f87_16 true false false = true ∧ purposeLimit_183c35c39f87_16 true false true = false := by decide
example : purposeLimit_183c35c39f87_16 true false false = true := by decide
example : purposeLimit_183c35c39f87_16 true false true = false := by decide
example : purposeLimit_183c35c39f87_16 true true false = false := by decide
example : purposeLimit_183c35c39f87_16 false false false = false := by decide

end LocalLaw.Supplement
