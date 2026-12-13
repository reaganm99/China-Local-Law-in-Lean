import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二条（节选）　民办教育事业属于公益性事业，是社会主义教育事业的组成部分。民办学校与公办学校具有同等的法律地位。
两类学校的法律地位
-/
-- 核对学校类别及法律地位编码是否相同，不推定补助金额等具体待遇。
def schoolStatus_72f84cd5052d_2 (privateSchool publicPeer : Bool) (privateStatus publicStatus : Nat) : Bool :=
  privateSchool && publicPeer && privateStatus == publicStatus
theorem rule_72f84cd5052d_2 : schoolStatus_72f84cd5052d_2 true true 3 3 = true ∧ schoolStatus_72f84cd5052d_2 false true 3 3 = false := by decide
example : schoolStatus_72f84cd5052d_2 true true 3 3 = true := by decide
example : schoolStatus_72f84cd5052d_2 false true 3 3 = false := by decide
example : schoolStatus_72f84cd5052d_2 true true 3 2 = false := by decide

end LocalLaw.Supplement
