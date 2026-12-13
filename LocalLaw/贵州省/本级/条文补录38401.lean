import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第二十六条（节选）　在边远贫困地区任教满15年，在其他地区任教满20年的教师，其子女报考本省师范院校或者师范专业的，适当照顾录取；
教师子女师范院校或专业照顾录取
-/
-- 教师子女师范院校或专业照顾录取。原文列举的边远贫困和其他地区分别计算任教年限，仅核本省师范报考。
def normalSchool_94309a0da2f0_26 (remote teacherChild provincialNormalTrack : Bool) (years : Nat) : Bool :=
  teacherChild && provincialNormalTrack && decide ((if remote then 15 else 20) ≤ years)
theorem rule_94309a0da2f0_26 : normalSchool_94309a0da2f0_26 true true true 15 = true ∧ normalSchool_94309a0da2f0_26 true true true 14 = false := by decide
example : normalSchool_94309a0da2f0_26 true true true 15 = true := by decide
example : normalSchool_94309a0da2f0_26 false true true 20 = true := by decide
example : normalSchool_94309a0da2f0_26 true true true 14 = false := by decide
example : normalSchool_94309a0da2f0_26 false true true 19 = false := by decide
example : normalSchool_94309a0da2f0_26 true false true 15 = false := by decide

end LocalLaw.Supplement
