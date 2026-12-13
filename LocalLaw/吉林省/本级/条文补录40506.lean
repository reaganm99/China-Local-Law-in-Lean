import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第十五条（节选）　省、市（州）教育学院以及实行"双语教学"的少数民族学校所在的县（市、区）教师进修学校，应当有少数民族教研机构，加强少数民族教研工作。
少数民族教研机构设置范围
-/
-- 前两类为教育学院，末类是相应学校所在地的县级教师进修学校。
def appliesTo_6fad89b6f5e2_15 (provincialCollege prefectureCollege countyTrainingSchool bilingualMinoritySchoolInCounty : Bool) : Bool :=
  provincialCollege || prefectureCollege || (countyTrainingSchool && bilingualMinoritySchoolInCounty)
theorem rule_6fad89b6f5e2_15 : appliesTo_6fad89b6f5e2_15 false false true true = true ∧ appliesTo_6fad89b6f5e2_15 false false false false = false := by decide
example : appliesTo_6fad89b6f5e2_15 false false true true = true := by decide
example : appliesTo_6fad89b6f5e2_15 false true false false = true := by decide
example : appliesTo_6fad89b6f5e2_15 true false false false = true := by decide
example : appliesTo_6fad89b6f5e2_15 false false false false = false := by decide
example : appliesTo_6fad89b6f5e2_15 false false false true = false := by decide
example : appliesTo_6fad89b6f5e2_15 false false true false = false := by decide

end LocalLaw.Supplement
