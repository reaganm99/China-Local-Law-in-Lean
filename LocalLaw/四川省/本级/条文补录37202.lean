import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第四条（节选）　民办学校与公办学校具有同等的法律地位。
两类学校的法律地位
-/
-- 核对学校类别及法律地位编码是否相同，不推定补助金额等具体待遇。
def schoolStatus_2d6dc5288e99_4 (privateSchool publicPeer : Bool) (privateStatus publicStatus : Nat) : Bool :=
  privateSchool && publicPeer && privateStatus == publicStatus
theorem rule_2d6dc5288e99_4 : schoolStatus_2d6dc5288e99_4 true true 3 3 = true ∧ schoolStatus_2d6dc5288e99_4 false true 3 3 = false := by decide
example : schoolStatus_2d6dc5288e99_4 true true 3 3 = true := by decide
example : schoolStatus_2d6dc5288e99_4 false true 3 3 = false := by decide
example : schoolStatus_2d6dc5288e99_4 true true 3 2 = false := by decide

end LocalLaw.Supplement
