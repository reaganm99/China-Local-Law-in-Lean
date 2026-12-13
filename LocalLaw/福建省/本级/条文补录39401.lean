import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第十四条（节选）　1987年1月《中华人民共和国土地管理法》施行前重复批准使用的土地，可在批准范围内按目前实际用地情况确定使用权。
重复批准使用土地的确权参考
-/
-- 重复批准使用土地的确权参考。适用原文一九八七年土地管理法施行前情形，依据实际用地情况可在批准范围内确定。
def repeatApproval_e799d3fb3980_14 (beforeLaw repeatedApproval withinRange actualUse : Bool)  : Bool :=
  beforeLaw && repeatedApproval && withinRange && actualUse
theorem rule_e799d3fb3980_14 : repeatApproval_e799d3fb3980_14 true true true true = true ∧ repeatApproval_e799d3fb3980_14 true true false true = false := by decide
example : repeatApproval_e799d3fb3980_14 true true true true = true := by decide
example : repeatApproval_e799d3fb3980_14 true true false true = false := by decide
example : repeatApproval_e799d3fb3980_14 false true true true = false := by decide
example : repeatApproval_e799d3fb3980_14 true true true false = false := by decide

end LocalLaw.Supplement
