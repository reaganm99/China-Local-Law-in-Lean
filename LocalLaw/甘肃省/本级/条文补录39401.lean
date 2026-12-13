import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第八条（节选）　取得教师资格的人员首次任教时，要有一年的试用期。
初次任教的试用期限
-/
-- 初次任教的试用期限。仅限已取得教师资格且首次任教，按整月核对一年。
def teacherProbation_3ffcf0a7a46a_8 (qualified firstTeaching : Bool) (months : Nat) : Bool :=
  qualified && firstTeaching && months == 12
theorem rule_3ffcf0a7a46a_8 : teacherProbation_3ffcf0a7a46a_8 true true 12 = true ∧ teacherProbation_3ffcf0a7a46a_8 true true 11 = false := by decide
example : teacherProbation_3ffcf0a7a46a_8 true true 12 = true := by decide
example : teacherProbation_3ffcf0a7a46a_8 true true 11 = false := by decide
example : teacherProbation_3ffcf0a7a46a_8 true true 13 = false := by decide
example : teacherProbation_3ffcf0a7a46a_8 true false 12 = false := by decide

end LocalLaw.Supplement
