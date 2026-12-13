import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十一条（节选）　以家庭承包方式取得的土地承包经营权，由发包方持土地承包经营合同等材料申请首次登记。
土地承包经营权首次登记申请
-/
-- 核对申请人是发包方、权利取得方式、登记类型和合同等材料，其他审查条件另计。
def firstRegistration_4b6702646b86_51 (familyContract grantor initial contractAndMaterials : Bool) : Bool :=
  familyContract && grantor && initial && contractAndMaterials
theorem rule_4b6702646b86_51 : firstRegistration_4b6702646b86_51 true true true true = true ∧ firstRegistration_4b6702646b86_51 true false true true = false := by decide
example : firstRegistration_4b6702646b86_51 true true true true = true := by decide
example : firstRegistration_4b6702646b86_51 true false true true = false := by decide
example : firstRegistration_4b6702646b86_51 true true false true = false := by decide
example : firstRegistration_4b6702646b86_51 true true true false = false := by decide

end LocalLaw.Supplement
