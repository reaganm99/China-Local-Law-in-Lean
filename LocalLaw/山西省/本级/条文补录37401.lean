import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二条（节选）　民办教育事业属于社会公益性事业，是社会主义教育事业的组成部分。民办学校属于非企业性质的社会组织。
民办教育与学校组织属性
-/
-- 只核对后一句所述民办学校的组织性质，不涉及其他资格。
def privateSchoolForm_047247a013ef_2 (privateSchool socialOrganization enterprise : Bool) : Bool :=
  privateSchool && socialOrganization && !enterprise
theorem rule_047247a013ef_2 : privateSchoolForm_047247a013ef_2 true true false = true ∧ privateSchoolForm_047247a013ef_2 true true true = false := by decide
example : privateSchoolForm_047247a013ef_2 true true false = true := by decide
example : privateSchoolForm_047247a013ef_2 true true true = false := by decide
example : privateSchoolForm_047247a013ef_2 true false false = false := by decide

end LocalLaw.Supplement
