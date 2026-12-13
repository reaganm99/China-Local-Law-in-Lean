import Std

/- 《内蒙古自治区反家庭暴力条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区反家庭暴力条例»

/- 原文
第十条　旗县级以上人民政府公安、民政、司法行政、教育、农牧、人力资源和社会保障、卫生健康等有关部门和人民法院、人民检察院、妇女联合会应当开展预防和制止家庭暴力业务培训和统计工作，将有关情况和统计数据定期报送同级人民政府负责妇女儿童工作的机构，并将此项工作纳入考核范围。
-/

/- 旗县级以上人民政府有关部门的反家暴工作。有关部门应开展业务培训和统计，向同级政府负责妇女儿童工作的机构定期报送有关情况和数据，并纳入考核。 -/
def departmentWorkComplete (training statistics regularReportToPeerGovernmentCommission assessment : Bool) : Bool :=
  training && statistics && regularReportToPeerGovernmentCommission && assessment

theorem regular_reporting_required (training statistics assessment : Bool) :
    departmentWorkComplete training statistics false assessment = false := by
  cases training <;> cases statistics <;> cases assessment <;> decide

example : departmentWorkComplete true true true true = true := by decide
example : departmentWorkComplete true true false true = false := by decide

/- 原文
第十四条　公安机关、司法行政部门、人民法院、人民检察院应当结合本部门工作职责，加强家庭暴力典型案例的收集、整理和发布工作，通过以案说法、社区普法、针对重点对象进行法治教育等多种形式，开展反家庭暴力宣传教育活动。
人民法院、人民检察院可以根据反家庭暴力工作实际情况向当事人所在单位或者住所地居民委员会、嘎查村民委员会提出预防家庭暴力的司法建议、检察建议，并采取适当方式有效督促建议事项得以落实。
-/

/- 公安机关和司法行政部门的案例及普法职责。结合部门职责，加强典型案例收集、整理和发布，并开展反家庭暴力宣传教育。 -/
def preventionWorkComplete (collectedCases organizedCases publishedCases publicEducation : Bool) : Bool :=
  collectedCases && organizedCases && publishedCases && publicEducation

theorem public_education_required (collectedCases organizedCases publishedCases : Bool) :
    preventionWorkComplete collectedCases organizedCases publishedCases false = false := by
  cases collectedCases <;> cases organizedCases <;> cases publishedCases <;> decide

example : preventionWorkComplete true true true true = true := by decide
example : preventionWorkComplete true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区反家庭暴力条例»
