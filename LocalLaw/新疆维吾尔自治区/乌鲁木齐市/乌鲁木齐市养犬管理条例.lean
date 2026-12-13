import Std

/- 《乌鲁木齐市养犬管理条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2019-10-11，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市养犬管理条例»

/- 原文
第九条　饲养犬只依法实行狂犬病强制免疫。养犬人应当到农业农村主管部门许可的动物诊疗机构接受狂犬病免疫接种和药物驱虫，办理狂犬病等免疫证明，植入电子标识。
动物诊疗机构具有配合农业农村主管部门开展狂犬病、犬驱虫的免疫防疫工作的责任。
-/

/- 免疫证明和机构资质。养犬人须办理规定免疫证明并选择农业农村主管部门许可的动物诊疗机构 -/
def dogImmunityAdministration (licensedClinic hasCertificate : Bool) : Bool :=
  licensedClinic && hasCertificate

theorem license_alone_insufficient :
    dogImmunityAdministration true false = false := rfl

example : dogImmunityAdministration true true = true := rfl
example : dogImmunityAdministration false true = false := rfl

/- 原文
第二十六条　在饲养过程中犬只死亡的，养犬人应当按照动物防疫相关规定，将犬只尸体送至指定的场所。
犬只在动物诊疗机构死亡的，动物诊疗机构应当按照动物防疫相关规定，将犬只尸体送至指定的场所。
禁止养犬人、动物诊疗机构自行处理犬只尸体。
-/

/- 死亡地点和归责。饲养期间由养犬人负责，在动物诊疗机构死亡则由该机构负责。两者均不得自行处理 -/
inductive DogDeathPlace where
  | duringKeeping | atClinic

inductive DogDeathResponsible where
  | keeper | clinic
  deriving DecidableEq

def dogDeathResponsibility : DogDeathPlace → DogDeathResponsible
  | .duringKeeping => .keeper
  | .atClinic => .clinic

def mayHandleIndependently (_responsible : DogDeathResponsible) : Bool := false

theorem clinic_death_assigns_clinic :
    dogDeathResponsibility .atClinic = .clinic := rfl

example : dogDeathResponsibility .duringKeeping = .keeper := rfl
example : dogDeathResponsibility .duringKeeping ≠ .clinic := by decide
example : mayHandleIndependently .clinic = false := rfl

/- 原文
第二十九条　犬只收容场所对收容的伤、病犬只进行诊疗，无人认领的犬只经农业农村主管部门检验无传染病和寄生虫病的，可以由符合规定的单位或个人领养。
被领养的犬只应当按照规定接受狂犬病免疫接种、植入电子标识，办理养犬登记。
-/

/- 收容犬领养的资格和登记。无人认领、主管部门检验合格且申请主体符合规定时可领养，领养后应登记 -/
def shelterAdoptionAllowed
    (unclaimed departmentClearance qualifiedAdopter : Bool) : Bool :=
  unclaimed && departmentClearance && qualifiedAdopter

def adoptionRegistrationRequired (adopted : Bool) : Prop :=
  adopted = true

theorem claimed_dog_ineligible (clearance qualified : Bool) :
    shelterAdoptionAllowed false clearance qualified = false := rfl

example : shelterAdoptionAllowed true true true = true := rfl
example : shelterAdoptionAllowed true true false = false := rfl
example : adoptionRegistrationRequired true := rfl

/- 原文
第四十条　违反本条例第三十一条第二款规定，销售未取得检疫证明犬只的，由动物卫生监督机构责令改正，每销售一只未取得检疫证明的犬只，处五百元罚款。
-/

/- 销售无检疫证明犬只的行政处理。动物卫生监督机构责令改正并按每只五百元计罚 -/
def uncertifiedDogSaleResponse (soldWithoutCertificate : Nat) : Bool × Nat :=
  (0 < soldWithoutCertificate, soldWithoutCertificate * 500)

theorem uncertified_sale_penalty_increment (sold : Nat) :
    (uncertifiedDogSaleResponse (sold + 1)).2 =
      (uncertifiedDogSaleResponse sold).2 + 500 := by
  simp [uncertifiedDogSaleResponse, Nat.add_mul]

example : uncertifiedDogSaleResponse 2 = (true, 1000) := by decide
example : uncertifiedDogSaleResponse 0 = (false, 0) := by decide

/- 原文
第四十四条　军用、警用犬只以及动物园、科研机构等特定用途犬只的管理，按照国家相关规定执行。
-/

/- 特定用途犬只的规范转致。确认属于特定用途犬只的，管理依国家相关规定执行 -/
def nationalSpecialPurposeDogRulesApply (designatedSpecialPurpose : Bool) : Prop :=
  designatedSpecialPurpose = true

theorem ordinary_dog_outside_referral :
    ¬ nationalSpecialPurposeDogRulesApply false := by
  unfold nationalSpecialPurposeDogRulesApply
  decide

example : nationalSpecialPurposeDogRulesApply true := rfl
example : ¬ nationalSpecialPurposeDogRulesApply false := by
  unfold nationalSpecialPurposeDogRulesApply
  decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市养犬管理条例»
