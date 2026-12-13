import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第四十六条（节选）　学会、协会、基金会等社会团体不核定人员编制和确定机构规格，但国家和本省有特别规定的除外。
社会团体编制与机构规格例外
-/
-- 只判一般分支的两项要求。国家和本省有无特别规定先行核实。
def staffingDefault_9e3bf129cc3b_46 (socialBody specialRule quotaAssigned rankAssigned : Bool) : Bool :=
  socialBody && !specialRule && !quotaAssigned && !rankAssigned
theorem rule_9e3bf129cc3b_46 : staffingDefault_9e3bf129cc3b_46 true false false false = true ∧ staffingDefault_9e3bf129cc3b_46 true true false false = false := by decide
example : staffingDefault_9e3bf129cc3b_46 true false false false = true := by decide
example : staffingDefault_9e3bf129cc3b_46 true true false false = false := by decide
example : staffingDefault_9e3bf129cc3b_46 true false true false = false := by decide
example : staffingDefault_9e3bf129cc3b_46 true false false true = false := by decide

end LocalLaw.Supplement
