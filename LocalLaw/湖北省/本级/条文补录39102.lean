import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十六条（节选）　符合退休条件且连续从事教育教学工作满25年的女教师和满30年的男教师退休后，按100％的比例计发退休金。
连续教育教学年限与退休金比例
-/
-- 连续教育教学年限与退休金比例。须符合退休条件并已退休，按百分比输入。
def retiredTeachers_db3efb96d407_26 (eligibleRetired female : Bool) (continuousYears rate : Nat) : Bool :=
  eligibleRetired && decide ((if female then 25 else 30) ≤ continuousYears) && rate == 100
theorem rule_db3efb96d407_26 : retiredTeachers_db3efb96d407_26 true true 25 100 = true ∧ retiredTeachers_db3efb96d407_26 true true 24 100 = false := by decide
example : retiredTeachers_db3efb96d407_26 true true 25 100 = true := by decide
example : retiredTeachers_db3efb96d407_26 true false 30 100 = true := by decide
example : retiredTeachers_db3efb96d407_26 true true 24 100 = false := by decide
example : retiredTeachers_db3efb96d407_26 true false 29 100 = false := by decide
example : retiredTeachers_db3efb96d407_26 true false 30 99 = false := by decide
example : retiredTeachers_db3efb96d407_26 false true 25 100 = false := by decide

end LocalLaw.Supplement
