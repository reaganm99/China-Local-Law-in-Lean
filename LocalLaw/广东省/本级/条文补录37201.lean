import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第九条（节选）　民办学校的教师、受教育者与公办学校的教师、受教育者具有同等的法律地位。
民办学校教师与学生的法律地位
-/
-- 分别在民办学校和公办学校内选取同类人员比较法律地位。
def schoolMember_3af66db4b8d8_9 (privateAndPublic : Bool) (role peerRole : String) (status peerStatus : Nat) : Bool :=
  privateAndPublic && (role == "教师" || role == "受教育者") && role == peerRole && status == peerStatus
theorem rule_3af66db4b8d8_9 : schoolMember_3af66db4b8d8_9 true "教师" "教师" 2 2 = true ∧ schoolMember_3af66db4b8d8_9 true "教师" "受教育者" 2 2 = false := by decide
example : schoolMember_3af66db4b8d8_9 true "教师" "教师" 2 2 = true := by decide
example : schoolMember_3af66db4b8d8_9 true "受教育者" "受教育者" 4 4 = true := by decide
example : schoolMember_3af66db4b8d8_9 true "教师" "受教育者" 2 2 = false := by decide
example : schoolMember_3af66db4b8d8_9 true "教师" "教师" 2 3 = false := by decide

end LocalLaw.Supplement
