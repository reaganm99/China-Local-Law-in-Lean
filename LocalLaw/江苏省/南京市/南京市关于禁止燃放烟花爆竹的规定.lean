import Std

/- 《南京市关于禁止燃放烟花爆竹的规定》
南京市人民代表大会常务委员会 · 索引公布日 2014-08-01，施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
-/

namespace LocalLaw.«江苏省».«南京市».«南京市关于禁止燃放烟花爆竹的规定»

/- 原文
第四条　本规定由市、区人民政府组织实施。
各级公安机关是禁止燃放烟花爆竹工作的主管机关，负责本规定在辖区内的实施。
安全生产监督、工商、环境保护、交通运输、质量技术监督、城市管理、供销、教育、宣传等部门，按照各自职责，做好禁止燃放烟花爆竹相关工作。
-/

/- 组织实施与部门协作。市、区人民政府组织实施，所列部门依职责协作。 -/
def organizedAndCoordinated (cityOrganized districtOrganized departmentWork : Bool) : Bool :=
  cityOrganized && districtOrganized && departmentWork

theorem coordinationRequiresDepartmentWork :
    organizedAndCoordinated true true false = false := rfl

example : organizedAndCoordinated true true true = true := rfl
example : organizedAndCoordinated true false true = false := rfl

/- 原文
第五条　各级人民政府，各单位，新闻、宣传机构，应当在公民中开展禁止燃放烟花爆竹的宣传教育。
学校教师和家长有义务对青少年进行禁止燃放烟花爆竹的教育。
-/

/- 宣传教育职责。各级政府、单位及新闻宣传机构面向公民开展宣传教育，教师和家长还分别负有青少年教育义务。 -/
def educationDutiesMet (governmentEducation unitEducation mediaEducation
    teacherEducation parentEducation : Bool) : Bool :=
  governmentEducation && unitEducation && mediaEducation && teacherEducation && parentEducation

theorem teacherEducationDoesNotReplaceParentEducation :
    educationDutiesMet true true true true false = false := rfl

example : educationDutiesMet true true true true true = true := rfl
example : educationDutiesMet true true false true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市关于禁止燃放烟花爆竹的规定»


/- 《南京市关于禁止燃放烟花爆竹的规定》
南京市人民代表大会常务委员会 · 索引公布日 2014-08-01，施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
-/

namespace LocalLaw.«江苏省».«南京市».«南京市关于禁止燃放烟花爆竹的规定».Extra2

/- 原文
第二条　本规定所称烟花爆竹，是指能产生烟光、声响的各种烟花、鞭炮及礼花弹等。
-/

/- 列举品类具有产生烟光或声响能力时，属于定义所指范围。。列举品类具有产生烟光或声响能力时，属于定义所指范围。 -/
def listedFireworks (listedKind smokeAndLight sound : Bool) : Bool :=
  listedKind && (smokeAndLight || sound)
theorem listedFireworksQualify (smokeAndLight sound : Bool) :
    listedFireworks true smokeAndLight sound = (smokeAndLight || sound) := rfl
example : listedFireworks true false true = true := by decide
example : listedFireworks true false false = false := by decide

/- 原文
第六条　任何单位或者个人，不得非法生产、储存、销售烟花爆竹。
-/

/- 禁止单位或个人非法生产、储存或销售烟花爆竹。。禁止单位或个人非法生产、储存或销售烟花爆竹。 -/
def prohibitedActivity (fireworks unlawful production storage sale : Bool) : Bool := fireworks && unlawful && (production || storage || sale)
theorem prohibitedActivity_criteria (fireworks unlawful production storage sale : Bool) : prohibitedActivity fireworks unlawful production storage sale = (fireworks && unlawful && (production || storage || sale)) := rfl
example : prohibitedActivity true true false true false = true := by decide
example : prohibitedActivity true false true false false = false := by decide

/- 原文
第八条　禁止携带烟花爆竹进入旅馆、饭店等公共场所和乘坐公共交通工具。
禁止在托运、寄存和邮寄的行李、包裹、邮件中夹带烟花爆竹。
-/

/- 禁止携带烟花爆竹进入公共场所或乘坐公共交通，也禁止在托运、寄存或邮寄物品中夹带。。禁止携带烟花爆竹进入公共场所或乘坐公共交通，也禁止在托运、寄存或邮寄物品中夹带。 -/
def prohibitedCarriage (carrying publicPlace transit enclosed consigned deposited mailed : Bool) : Bool := (carrying && (publicPlace || transit)) || (enclosed && (consigned || deposited || mailed))
theorem prohibitedCarriage_criteria (carrying publicPlace transit enclosed consigned deposited mailed : Bool) : prohibitedCarriage carrying publicPlace transit enclosed consigned deposited mailed = ((carrying && (publicPlace || transit)) || (enclosed && (consigned || deposited || mailed))) := rfl
example : prohibitedCarriage false false false true false false true = true := by decide
example : prohibitedCarriage true false false false false false false = false := by decide

/- 原文
第十条　违反本规定，在禁止燃放烟花爆竹地区燃放烟花爆竹的，非法生产、运输、销售或者携带烟花爆竹的，依据国务院《烟花爆竹安全管理条例》予以处罚。
-/

/- 禁放区燃放或非法生产、运输、销售、携带烟花爆竹，按所援引的国务院条例处罚。。禁放区燃放或非法生产、运输、销售、携带烟花爆竹，按所援引的国务院条例处罚。 -/
def penaltyReference (fireworks restrictedArea settingOff unlawful production transport sale carriage : Bool) : Bool := fireworks && ((restrictedArea && settingOff) || (unlawful && (production || transport || sale || carriage)))
theorem penaltyReference_criteria (fireworks restrictedArea settingOff unlawful production transport sale carriage : Bool) : penaltyReference fireworks restrictedArea settingOff unlawful production transport sale carriage = (fireworks && ((restrictedArea && settingOff) || (unlawful && (production || transport || sale || carriage)))) := rfl
example : penaltyReference true false false true false true false false = true := by decide
example : penaltyReference true false true false false false false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市关于禁止燃放烟花爆竹的规定».Extra2
