import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第四十五条（节选）　申请人申请办理行政许可事项时,除可以使用居民身份证、户口簿、社会信用代码证等法定证件外,还可以使用一体化政务服务平台生物识别技术形成的认证结果。
行政许可申请身份凭证
-/
-- 仅判定申请许可时可采用的两种凭证途径，认证结果须来自一体化政务平台。
def appliesTo_cf896130120c_45 (licenseApplication statutoryCredential platformBiometricResult : Bool) : Bool :=
  licenseApplication && (statutoryCredential || platformBiometricResult)
theorem rule_cf896130120c_45 : appliesTo_cf896130120c_45 true false true = true ∧ appliesTo_cf896130120c_45 false false true = false := by decide
example : appliesTo_cf896130120c_45 true false true = true := by decide
example : appliesTo_cf896130120c_45 true true false = true := by decide
example : appliesTo_cf896130120c_45 false false true = false := by decide
example : appliesTo_cf896130120c_45 true false false = false := by decide

end LocalLaw.Supplement
