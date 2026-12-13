import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十九条（节选）　选民的年龄计算，以当地选举日为截止日。出生日期以居民身份证记载的时间为准；未办理居民身份证的，以户口簿记载的时间为准。
选民年龄截止和出生日期依据
-/
-- 选民年龄截止和出生日期依据。各日期按同一日序编码，无身份证时只取户口簿。
def electionDate_e172c3ca7463_29 (hasId : Bool) (pollDay ageCutoff idBirth householdBirth chosenBirth : Nat) : Bool :=
  pollDay == ageCutoff && chosenBirth == (if hasId then idBirth else householdBirth)
theorem rule_e172c3ca7463_29 : electionDate_e172c3ca7463_29 true 12 12 3 5 3 = true ∧ electionDate_e172c3ca7463_29 true 12 12 3 5 5 = false := by decide
example : electionDate_e172c3ca7463_29 true 12 12 3 5 3 = true := by decide
example : electionDate_e172c3ca7463_29 false 12 12 3 5 5 = true := by decide
example : electionDate_e172c3ca7463_29 true 12 12 3 5 5 = false := by decide
example : electionDate_e172c3ca7463_29 false 12 11 3 5 5 = false := by decide

end LocalLaw.Supplement
