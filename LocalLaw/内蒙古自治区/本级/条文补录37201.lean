import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第七十四条（节选）　民办教育事业属于公益性事业，是社会主义教育事业的组成部分。民办学校与公办学校具有同等的法律地位。
两类学校的法律地位
-/
-- 核对学校类别及法律地位编码是否相同，不推定补助金额等具体待遇。
def schoolStatus_b3f9693070ff_74 (privateSchool publicPeer : Bool) (privateStatus publicStatus : Nat) : Bool :=
  privateSchool && publicPeer && privateStatus == publicStatus
theorem rule_b3f9693070ff_74 : schoolStatus_b3f9693070ff_74 true true 3 3 = true ∧ schoolStatus_b3f9693070ff_74 false true 3 3 = false := by decide
example : schoolStatus_b3f9693070ff_74 true true 3 3 = true := by decide
example : schoolStatus_b3f9693070ff_74 false true 3 3 = false := by decide
example : schoolStatus_b3f9693070ff_74 true true 3 2 = false := by decide

end LocalLaw.Supplement
