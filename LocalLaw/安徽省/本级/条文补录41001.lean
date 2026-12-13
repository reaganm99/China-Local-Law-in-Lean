import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第八条（节选）　取得教师资格的人员首次任教，应有1年试用期。
首次任教试用期
-/
-- 首次任教试用期。限已取得教师资格的首次任教人员，以整月表示一年。
def firstAppointment_1c27c6e89571_8 (teacherQualified firstTeaching : Bool) (months : Nat) : Bool :=
  teacherQualified && firstTeaching && months == 12
theorem rule_1c27c6e89571_8 : firstAppointment_1c27c6e89571_8 true true 12 = true ∧ firstAppointment_1c27c6e89571_8 true true 11 = false := by decide
example : firstAppointment_1c27c6e89571_8 true true 12 = true := by decide
example : firstAppointment_1c27c6e89571_8 true true 11 = false := by decide
example : firstAppointment_1c27c6e89571_8 true true 13 = false := by decide
example : firstAppointment_1c27c6e89571_8 false true 12 = false := by decide
example : firstAppointment_1c27c6e89571_8 true false 12 = false := by decide

end LocalLaw.Supplement
