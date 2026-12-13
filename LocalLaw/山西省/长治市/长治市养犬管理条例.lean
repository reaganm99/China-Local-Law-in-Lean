import Std

/- 《长治市养犬管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2019-01-31，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
-/

namespace LocalLaw.«山西省».«长治市».«长治市养犬管理条例»

/- 原文
第三十六条　违反本条例第九条、第十八条第二款规定，在集体公寓、集体宿舍养犬，占用楼道、通道、走廊等公共区域养犬或者在重点管理区域内个人饲养犬只超出限养数量的，由公安机关予以警告，并责令改正；拒不改正的，没收犬只。
-/

/- 违反列举养犬限制的处罚。集体公寓或宿舍养犬、占用公共区域养犬，或者重点管理区域内个人养犬超出限养数量的，由公安机关警告并责令改正；拒不改正则没收犬只。 -/
def article36Violation (collectiveHousing commonArea keyArea individual overLimit : Bool) : Bool :=
  collectiveHousing || commonArea || (keyArea && individual && overLimit)

def article36Confiscation
    (collectiveHousing commonArea keyArea individual overLimit refusedCorrection : Bool) : Bool :=
  article36Violation collectiveHousing commonArea keyArea individual overLimit && refusedCorrection

theorem overLimitRefusalConfiscation (collectiveHousing commonArea : Bool) :
    article36Confiscation collectiveHousing commonArea true true true true = true := by
  simp [article36Confiscation, article36Violation]

example : article36Confiscation true false false false false true = true := rfl
example : article36Confiscation false false false true true true = false := rfl
example : article36Confiscation false true false false false false = false := rfl

/- 原文
第四十七条　违反本条例第三十二条规定，在从事犬只寄养、美容等经营性活动中，犬只扰民的，由公安机关责令改正；拒不改正的，处五百元以上一千元以下罚款。
违反本条例第三十二条规定，在从事犬只寄养、美容等经营性活动中，乱倒垃圾、污水、粪便等废弃物，破坏环境卫生的，由城市管理执法部门责令改正，并处五百元以上一千元以下罚款。
-/

/- 经营性活动中的两类罚款。寄养、美容等经营性活动中犬只扰民经公安责令改正后拒不改正的，以及乱倒废弃物破坏环境卫生的，均适用五百至一千元罚款幅度；后者由城管责令改正并处罚。 -/
def policeFineTrigger (commercial disturbing refusedCorrection : Bool) : Bool :=
  commercial && disturbing && refusedCorrection

def sanitationFineTrigger (commercial dumpedWaste damagedSanitation : Bool) : Bool :=
  commercial && dumpedWaste && damagedSanitation

def article47FineInRange (trigger : Bool) (yuan : Nat) : Bool :=
  trigger && decide (500 ≤ yuan ∧ yuan ≤ 1000)

theorem sanitationFineEndpoints (commercial dumpedWaste damagedSanitation : Bool)
    (hCommercial : commercial = true) (hDumped : dumpedWaste = true)
    (hDamaged : damagedSanitation = true) :
    article47FineInRange (sanitationFineTrigger commercial dumpedWaste damagedSanitation) 500 = true ∧
    article47FineInRange (sanitationFineTrigger commercial dumpedWaste damagedSanitation) 1000 = true := by
  subst commercial
  subst dumpedWaste
  subst damagedSanitation
  decide

example : article47FineInRange (policeFineTrigger true true true) 750 = true := rfl
example : article47FineInRange (policeFineTrigger true true false) 750 = false := rfl
example : article47FineInRange (sanitationFineTrigger true true true) 1001 = false := rfl

end LocalLaw.«山西省».«长治市».«长治市养犬管理条例»


/- 《长治市养犬管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2019-01-31，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
-/

namespace LocalLaw.«山西省».«长治市».«长治市养犬管理条例».Extra22

/- 原文
第二十二条　犬只死亡的，养犬人应当按照动物防疫相关规定，将犬只尸体送至指定的无害化处理场所处理，不得随意处置。
-/

/- 犬只死亡后的养犬人义务。按动物防疫规定送指定无害化处理场所处理，禁止随意处置 -/
def art22Satisfied (dogDied followedApplicableRules sentToDesignatedFacility
    disposedArbitrarily : Bool) : Bool :=
  !dogDied ||
    (followedApplicableRules && sentToDesignatedFacility && !disposedArbitrarily)

theorem arbitraryDisposalFailsDeathDuty :
    art22Satisfied true true true true = false := rfl

example : art22Satisfied true true true false = true := rfl
example : art22Satisfied true true false false = false := rfl

/- 原文
第三十五条　违反本条例第八条规定，在重点管理区域内饲养禁养犬或者繁殖、经营禁养犬的，由公安机关予以没收。
-/

/- 违反第八条的没收。重点管理区域内饲养、繁殖或者经营禁养犬的，由公安机关没收 -/
inductive DogActivity where
  | keeping | breeding | trade | other
  deriving DecidableEq

inductive Art35Disposition where
  | confiscationByPublicSecurity | outsideArt35
  deriving DecidableEq

def art35Disposition (keyArea prohibitedDog : Bool) (activity : DogActivity) :
    Art35Disposition :=
  if keyArea && prohibitedDog && activity != .other then
    .confiscationByPublicSecurity
  else
    .outsideArt35

theorem tradeInKeyAreaTriggersConfiscation :
    art35Disposition true true .trade = .confiscationByPublicSecurity := rfl

example : art35Disposition true true .breeding = .confiscationByPublicSecurity := rfl
example : art35Disposition false true .keeping = .outsideArt35 := rfl

/- 原文
第四十六条　违反本条例第三十一条第二款规定，销售未取得检疫证明的犬只的，由动物卫生监督机构责令改正，处同类检疫合格犬只货值金额百分之十以上百分之五十以下罚款。
-/

/- 无检疫证明销售的责令改正和罚款。动物卫生监督机构责令改正，罚款金额为同类检疫合格犬只货值的百分之十至百分之五十，含两端 -/
def art46CorrectionByAnimalHealthAgency (sold hasCertificate : Bool) : Bool :=
  sold && !hasCertificate

def art46FineInRange (sold hasCertificate : Bool) (comparableValue fine : Nat) : Bool :=
  art46CorrectionByAnimalHealthAgency sold hasCertificate &&
    decide (10 * comparableValue ≤ 100 * fine ∧ 100 * fine ≤ 50 * comparableValue)

theorem upperFineBoundaryAndCorrection :
    art46CorrectionByAnimalHealthAgency true false = true ∧
    art46FineInRange true false 100 50 = true := by decide

example : art46FineInRange true false 100 10 = true := rfl
example : art46FineInRange true false 100 51 = false := rfl
example : art46FineInRange true true 100 25 = false := rfl

/- 原文
第五十一条　军用、警用犬只以及动物园、科研机构等单位特定用途犬只的管理，按照国家有关规定执行。
-/

/- 特定用途犬只管理的规范转介。军用、警用及动物园、科研机构等单位特定用途犬只依国家有关规定管理 -/
inductive DogUse where
  | military | police | zooSpecialUse | researchInstitutionSpecialUse
  | otherInstitutionSpecialUse | ordinary
  deriving DecidableEq

def art51RefersToNationalRules (use : DogUse) : Bool :=
  use != .ordinary

theorem researchInstitutionSpecialUseReferred :
    art51RefersToNationalRules .researchInstitutionSpecialUse = true := rfl

example : art51RefersToNationalRules .zooSpecialUse = true := rfl
example : art51RefersToNationalRules .ordinary = false := rfl

end LocalLaw.«山西省».«长治市».«长治市养犬管理条例».Extra22
