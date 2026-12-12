import Std

/- 《浙江省中医药条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
-/

namespace LocalLaw.«浙江省».«本级».«浙江省中医药条例»

/- 原文
第九条　省、设区的市、县（市）人民政府应当至少举办一所具有中医药特色的综合性中医医院。区人民政府举办综合性中医医院由设区的市人民政府根据医疗服务需求统筹安排。经省中医药主管部门确认，已经举办民族医医院的县可以不再举办综合性中医医院。
省、设区的市人民政府举办的综合性中医医院应当达到三级甲等医院建设标准，县（市、区）人民政府举办的综合性中医医院应当达到二级甲等医院以上建设标准。
-/

/- 第一款的县级举办义务及例外。县在已举办民族医医院且经省中医药主管部门确认时可以免于另办综合性中医医院 -/
def countyHospitalMinimum (ethnicHospital provincialConfirmation : Bool) : Nat :=
  if ethnicHospital && provincialConfirmation then 0 else 1

theorem county_requires_confirmation (ethnicHospital : Bool) :
    countyHospitalMinimum ethnicHospital false = 1 := by
  cases ethnicHospital <;> rfl

example : countyHospitalMinimum true true = 0 := rfl
example : countyHospitalMinimum false true = 1 := rfl

/- 原文
第二十五条　县级以上人民政府应当结合本地实际，利用中医药资源优势，推动中医药与养生保健、养老服务、文化、旅游、体育等产业的融合发展，创建国家级中医药健康旅游示范基地或者省级中医药文化养生旅游示范基地；有条件的地方还应当建设中医药特色小镇和特色街区。
-/

/- 县级以上人民政府的示范基地和特色设施建设。两类示范基地至少创建其一，有条件的地方还须同时建设特色小镇和特色街区 -/
def developmentMeasuresMet (nationalBase provincialBase hasConditions
    specialtyTown specialtyDistrict : Bool) : Bool :=
  (nationalBase || provincialBase) &&
    (!hasConditions || (specialtyTown && specialtyDistrict))

theorem conditional_district_required (nationalBase provincialBase specialtyTown : Bool) :
    developmentMeasuresMet nationalBase provincialBase true specialtyTown false = false := by
  cases specialtyTown <;> simp [developmentMeasuresMet]

example : developmentMeasuresMet false true true true true = true := rfl
example : developmentMeasuresMet false false false true true = false := rfl
example : developmentMeasuresMet true false false false false = true := rfl

end LocalLaw.«浙江省».«本级».«浙江省中医药条例»
