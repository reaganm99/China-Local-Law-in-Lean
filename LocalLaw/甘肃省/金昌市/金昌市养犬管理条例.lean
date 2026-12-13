import Std

/- 《金昌市养犬管理条例》
金昌市人民代表大会常务委员会 · 索引公布日 2024-10-28，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市养犬管理条例»

/- 原文
第三条　本市养犬管理按照严格管理区和一般管理区实行分区管理。
金川区城市规划区（包括金昌经济技术开发区）、永昌县城市规划区、河西堡镇城镇规划区为严格管理区，其他区域为一般管理区。
-/

/- 养犬严格管理区划分。金川区城市规划区及金昌经济技术开发区、永昌县城市规划区、河西堡镇城镇规划区适用严格管理。 -/
def isStrictDogManagementArea (jinchuanUrban developmentZone yongchangUrban hexibaoUrban : Bool) : Bool :=
  jinchuanUrban || developmentZone || yongchangUrban || hexibaoUrban

theorem isStrictDogManagementArea_rule (jinchuanUrban developmentZone yongchangUrban hexibaoUrban : Bool) : isStrictDogManagementArea jinchuanUrban developmentZone yongchangUrban hexibaoUrban = (jinchuanUrban || developmentZone || yongchangUrban || hexibaoUrban) := by rfl

example : isStrictDogManagementArea false true false false = true := by decide
example : isStrictDogManagementArea false false false false = false := by decide

/- 原文
第四条　严格管理区实行犬只免疫、登记制度，一般管理区实行免疫制度。
-/

/- 犬只登记制度的地区适用。严格管理区实行犬只登记制度。 -/
inductive DogManagementDistrict where
  | strict
  | general

def dogRegistrationApplies : DogManagementDistrict → Bool
  | .strict => true
  | .general => false

theorem dogRegistrationApplies_rule :
    dogRegistrationApplies .strict = true ∧ dogRegistrationApplies .general = false :=
  ⟨rfl, rfl⟩

example : dogRegistrationApplies .strict = true := by decide
example : dogRegistrationApplies .general = false := by decide

/- 原文
第十一条　卫生健康部门负责狂犬病等疾病的预防宣传教育，人患狂犬病等疫情的监测，人用狂犬病等疫苗的供应、运输、保存、使用和狂犬病患者的诊治工作。
-/

/- 卫生健康部门宣传教育职责。卫生健康部门负责该条规定的疾病预防宣传教育。 -/
def hasDogDiseaseEducationDuty (healthDepartment preventionEducation : Bool) : Bool :=
  healthDepartment && preventionEducation

theorem hasDogDiseaseEducationDuty_rule (healthDepartment preventionEducation : Bool) : hasDogDiseaseEducationDuty healthDepartment preventionEducation = (healthDepartment && preventionEducation) := by rfl

example : hasDogDiseaseEducationDuty true true = true := by decide
example : hasDogDiseaseEducationDuty false true = false := by decide

/- 原文
第十六条　犬只饲养人、管理人应当在犬只出生满三个月或者免疫间隔期满时，携带犬只到农业农村部门指定地点接受狂犬病等免疫接种，取得《动物免疫证》。
-/

/- 动物免疫证的行政办理时点。犬只达到三个月或免疫间隔期届满时，饲养人、管理人应按条文要求取得动物免疫证。 -/
def animalCertificateProcedureDue (ageMonths : Nat) (intervalExpired : Bool) : Bool :=
  decide (3 ≤ ageMonths) || intervalExpired

theorem animalCertificateProcedureDue_rule (ageMonths : Nat) (intervalExpired : Bool) : animalCertificateProcedureDue ageMonths intervalExpired = (decide (3 ≤ ageMonths) || intervalExpired) := by rfl

example : animalCertificateProcedureDue 3 false = true := by decide
example : animalCertificateProcedureDue 2 false = false := by decide

/- 原文
第三十条　犬只死亡的，犬只饲养人、管理人或者犬只诊疗机构应当将犬只尸体送往犬只收容留检场所，由犬只收容留检场所对犬只尸体进行无害化处理。
-/

/- 犬只死亡后的送交责任。犬只死亡时，饲养人、管理人或者犬只诊疗机构承担送交指定收容留检场所的责任。 -/
def dogRemainsTransferDue (died keeper manager veterinaryClinic : Bool) : Bool :=
  died && (keeper || manager || veterinaryClinic)

theorem dogRemainsTransferDue_rule (died keeper manager veterinaryClinic : Bool) : dogRemainsTransferDue died keeper manager veterinaryClinic = (died && (keeper || manager || veterinaryClinic)) := by rfl

example : dogRemainsTransferDue true false false true = true := by decide
example : dogRemainsTransferDue false true false false = false := by decide

/- 原文
第三十一条　从事犬只经营活动的，应当具备国家规定的动物防疫条件和经营条件，依法办理相关许可、登记、证明，并接受市场监管和农业农村部门的监督检查。
从事犬只诊疗活动的，还应当依法取得农业农村部门发放的动物诊疗许可证，诊疗人员应当具有相应的兽医执业资格。
犬只救助机构不得从事犬只繁殖、经营活动。
-/

/- 救助机构繁殖和经营限制。犬只救助机构不得从事犬只繁殖或经营。 -/
def rescueActivityForbidden (rescueOrganization breeding commercialOperation : Bool) : Bool :=
  rescueOrganization && (breeding || commercialOperation)

theorem rescueActivityForbidden_rule (rescueOrganization breeding commercialOperation : Bool) : rescueActivityForbidden rescueOrganization breeding commercialOperation = (rescueOrganization && (breeding || commercialOperation)) := by rfl

example : rescueActivityForbidden true false true = true := by decide
example : rescueActivityForbidden true false false = false := by decide

/- 原文
第三十五条　进入市场交易犬龄三个月以上的犬只，应当具备有效的犬只免疫、检疫证明。
未按照规定对适龄犬只进行狂犬病免疫的，禁止销售。
-/

/- 进入市场交易的犬只证明要求。进入市场交易且犬龄满三个月的犬只应具备有效的犬只免疫、检疫证明。 -/
def marketDogCertificatesRequired (inMarketTrade : Bool) (ageMonths : Nat) : Bool :=
  inMarketTrade && decide (3 ≤ ageMonths)

theorem marketDogCertificatesRequired_rule (inMarketTrade : Bool) (ageMonths : Nat) : marketDogCertificatesRequired inMarketTrade ageMonths = (inMarketTrade && decide (3 ≤ ageMonths)) := by rfl

example : marketDogCertificatesRequired true 3 = true := by decide
example : marketDogCertificatesRequired true 2 = false := by decide

/- 原文
第三十六条　犬只交易市场应当实行定期消毒制度。
-/

/- 犬只交易市场制度要求。犬只交易市场应当实行定期消毒制度。 -/
def marketDisinfectionRuleViolated (dogMarket periodicDisinfectionSystem : Bool) : Bool :=
  dogMarket && !periodicDisinfectionSystem

theorem marketDisinfectionRuleViolated_rule (dogMarket periodicDisinfectionSystem : Bool) : marketDisinfectionRuleViolated dogMarket periodicDisinfectionSystem = (dogMarket && !periodicDisinfectionSystem) := by rfl

example : marketDisinfectionRuleViolated true false = true := by decide
example : marketDisinfectionRuleViolated true true = false := by decide

/- 原文
第四十条　本条例中的犬只饲养人、管理人是指饲养、管理犬只的单位或者个人。
-/

/- 饲养人及管理人的定义。饲养或管理犬只的单位或者个人属于本条例规定的主体。 -/
def isDogKeeperOrManager (organization individual keepsDog managesDog : Bool) : Bool :=
  (organization || individual) && (keepsDog || managesDog)

theorem isDogKeeperOrManager_rule (organization individual keepsDog managesDog : Bool) : isDogKeeperOrManager organization individual keepsDog managesDog = ((organization || individual) && (keepsDog || managesDog)) := by rfl

example : isDogKeeperOrManager true false false true = true := by decide
example : isDogKeeperOrManager false true false false = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市养犬管理条例»
