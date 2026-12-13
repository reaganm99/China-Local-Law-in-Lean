import Std

/- 《太原市流动人口服务管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-10-10
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
-/

namespace LocalLaw.«山西省».«太原市».«太原市流动人口服务管理条例»

/- 原文
第二十七条　持有居住证的流动人口，在居住地享有以下权益和公共服务：
（一）按照规定参加职业技能培训并享受公共就业服务；
（二）依法参加各项社会保险，享受有关待遇；
（三）依法享受法律服务和法律援助；
（四）实行计划生育的育龄夫妻免费享受国家规定的基本项目计划生育技术服务；
（五）享受基本公共卫生服务和预防接种服务；
（六）在居住地申办机动车驾驶证和办理机动车注册登记手续；
（七）按照国家有关规定办理出入境证件；
（八）参与有关公共决策和社会事务管理；
（九）按规定参加居住地专业技术职务任职资格评定或者考试；
（十）参加科技发明、创新成果申报，按照规定申请科技人才计划资助、科技项目资助或者专利补助基金；
（十一）子女符合义务教育入学条件的，由居住地教育行政部门统筹安排就学；
（十二）符合本市规定条件的，可以申请办理常住户口；
（十三）按照国家有关规定换领、补领居民身份证；
（十四）法律法规规定应当享受的其他权益和公共服务。
-/

/- 第十一项义务教育入学安排。持有居住证的流动人口子女符合义务教育入学条件的，由居住地教育行政部门统筹安排就学 -/
def residenceEducationPlacement
    (migrantResident hasResidencePermit childMeetsEnrollmentRequirements : Bool) : Bool :=
  migrantResident && hasResidencePermit && childMeetsEnrollmentRequirements

theorem certificateAloneInsufficientForPlacement (migrantResident : Bool) :
    residenceEducationPlacement migrantResident true false = false := by
  simp [residenceEducationPlacement]

example : residenceEducationPlacement true true true = true := by decide
example : residenceEducationPlacement true false true = false := by decide

/- 原文
第二十八条　在劳动年龄内有就业能力和就业愿望的流动人口可以到市、县（市、区）人民政府公共就业服务机构进行求职登记，并享受其免费提供的政策咨询、就业信息、职业介绍和职业指导等就业服务。
-/

/- 求职登记和免费公共就业服务。劳动年龄内有就业能力和就业愿望的流动人口可在指定公共就业服务机构登记并享受免费就业服务 -/
def publicEmploymentServiceEligible
    (migrantResident workingAge ableToWork wishesToWork : Bool) : Bool :=
  migrantResident && workingAge && ableToWork && wishesToWork

theorem employmentWillingnessCannotReplaceCapacity :
    publicEmploymentServiceEligible true true false true = false := by decide

example : publicEmploymentServiceEligible true true true true = true := by decide
example : publicEmploymentServiceEligible true false true true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市流动人口服务管理条例»
