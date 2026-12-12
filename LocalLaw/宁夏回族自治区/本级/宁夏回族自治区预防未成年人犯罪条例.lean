import Std

/- 《宁夏回族自治区预防未成年人犯罪条例》
宁夏回族自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612873359b312c
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区预防未成年人犯罪条例»

/- 原文
第十一条　各级教育行政部门、学校应当将法制教育、素质教育与安全文明校园创建活动结合起来，将学校法制教育、心理健康教育、预防未成年人犯罪工作纳入教学评估内容，定期进行考核。
教育行政部门应当将预防未成年人犯罪的法律知识纳入教师继续教育内容，教师接受法制教育每学期不少于八课时。
教育行政部门应当将未成年学生法制教育纳入教育教学计划，学生接受法制教育每学期不少于八课时。
-/

/- 每学期法制教育课时。教师和未成年学生接受法制教育每学期各不少于八课时。 -/
def legalEducationHours (teacherHours studentHours : Nat) : Prop :=
  8 ≤ teacherHours ∧ 8 ≤ studentHours

theorem legalEducationNeedsBothThresholds (teacherHours studentHours : Nat) :
    legalEducationHours teacherHours studentHours →
      8 ≤ min teacherHours studentHours := by
  intro hours
  unfold legalEducationHours at hours
  omega

example : legalEducationHours 8 8 := by unfold legalEducationHours; decide
example : ¬ legalEducationHours 12 7 := by unfold legalEducationHours; decide

/- 原文
第二十条　乡镇人民政府、街道办事处应当组织、指导本辖区内的居民委员会、村民委员会、具有教育功能的单位在寒暑假期间开展有益于未成年人身心健康的活动。
各级人民政府民政部门、乡镇人民政府、街道办事处、居民委员会、村民委员会应当为贫困、单亲或者失去父母、父母外出务工等家庭中的未成年人提供必要的帮助和教育资助。
-/

/- 未成年人教育资助。本模型列举贫困、单亲、失去父母及父母外出务工四类，需要提供必要的帮助和教育资助。 -/
def listedEducationAid (minor poor singleParent lostParents parentsWorkAway : Bool) : Bool :=
  minor && (poor || singleParent || lostParents || parentsWorkAway)

theorem educationAidNeedsMinor (poor singleParent lostParents parentsWorkAway : Bool) :
    listedEducationAid false poor singleParent lostParents parentsWorkAway = false := by
  rfl

example : listedEducationAid true false true false false = true := by decide
example : listedEducationAid false true false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区预防未成年人犯罪条例»
