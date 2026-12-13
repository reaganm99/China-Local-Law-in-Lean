import Std

/- 《昆明市养犬管理条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e3d47722de
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市养犬管理条例»

/- 原文
第八条　农业（畜牧）行政管理部门的职责：
（一）设立动物疫病免疫注射站（点），对犬只进行检疫、免疫，并查处违反《中华人民共和国动物防疫法》的行为;
（二）办理《犬只免疫证》；
（三）确定烈性犬的品种，并向社会公布；
（四）配合公安机关做好犬只留检所的管理工作；
（五）建立犬只养殖、免疫及疫病监测预警、预报信息系统。
-/

/- 农业畜牧部门的办证及烈性犬品种管理职责。办理犬只免疫证，确定烈性犬品种并向社会公布。 -/
inductive DogAdministrationTask where
  | issueCertificate | determineBreeds | publishBreeds | payVictimExpenses
def agricultureDepartmentRole (task : DogAdministrationTask) : Bool :=
  match task with
  | .issueCertificate | .determineBreeds | .publishBreeds => true
  | .payVictimExpenses => false
theorem certificateIsDepartmentDuty : agricultureDepartmentRole .issueCertificate = true := rfl
example : agricultureDepartmentRole .publishBreeds = true := rfl
example : agricultureDepartmentRole .payVictimExpenses = false := rfl

/- 原文
第十四条　单位和个人饲养犬只的，应当办理《犬只免疫证》，并按期到农业（畜牧）行政管理部门设立的动物疫病免疫注射站（点），为犬只注射狂犬病等疫病疫苗。
-/

/- 单位及个人饲养犬只的办证义务。饲养犬只的单位和个人应办理犬只免疫证。 -/
inductive DogKeeper where
  | organization | individual
def requiresDogCertificate (keeper : DogKeeper) (keepsDog : Bool) : Bool :=
  match keeper with
  | .organization | .individual => keepsDog
theorem organizationKeepingDogNeedsCertificate : requiresDogCertificate .organization true = true := rfl
example : requiresDogCertificate .individual true = true := rfl
example : requiresDogCertificate .individual false = false := rfl

/- 原文
第二十六条　犬只伤害他人的，养犬人应当立即将伤者送疾病预防控制中心注射人用狂犬病疫苗，及时送医疗机构诊治，并承担相应的医疗费用和法律责任。
养犬人、动物诊疗机构发现犬只患有疑似狂犬病或者人畜共患传染疫病时，应当及时报告农业（畜牧）行政管理部门处置。
-/

/- 犬只伤人时养犬人的费用与责任。犬只伤害他人时，养犬人承担相应医疗费用及法律责任。 -/
def meetsDogInjuryObligations (injuredOther paidExpenses assumedLiability : Bool) : Bool :=
  !injuredOther || (paidExpenses && assumedLiability)
theorem liabilityAloneDoesNotCoverExpenses : meetsDogInjuryObligations true false true = false := rfl
example : meetsDogInjuryObligations true true true = true := rfl
example : meetsDogInjuryObligations true true false = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市养犬管理条例»
