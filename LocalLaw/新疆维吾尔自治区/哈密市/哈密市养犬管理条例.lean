import Std

/- 《哈密市养犬管理条例》
哈密市人民代表大会常务委员会 · 索引公布日 2019-10-11，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市养犬管理条例»

/- 原文
第十三条　机关、团体、企事业单位的办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园、住宅楼地下室公共区域以及住宅小区共用区域禁止养犬。
-/

/- 禁养场所列举。机关等单位办公场所、医院诊疗区及条文列举的教育、住宿和共有区域禁止养犬。 -/
inductive DogKeepingSite where
  | office | clinicalArea | teachingArea | studentDormitory | collectiveDormitory
  | kindergarten | sharedResidentialBasement | sharedResidentialArea | other

def dogKeepingProhibitedHere : DogKeepingSite → Bool
  | .other => false
  | _ => true

theorem sharedResidentialAreaListed :
    dogKeepingProhibitedHere .sharedResidentialArea = true := by decide

example : dogKeepingProhibitedHere .studentDormitory = true := by decide
example : dogKeepingProhibitedHere .other = false := by decide

/- 原文
第十四条　饲养犬只实行狂犬病强制免疫制度。
养犬人应当定期携带犬只到农业农村部门所属的动物疫病预防控制机构或者其依法确定的动物诊疗机构进行狂犬病免疫接种和药物驱虫，取得犬只免疫证明。
初生幼犬三月龄时进行狂犬病初次免疫，十二月龄时进行第二次免疫，以后每年免疫一次；其他疫病的免疫按照有关规定处理。
犬类免疫证明应当有犬只的照片，并载明犬只品种、体高、体长、体重、毛色和免疫情况。
-/

/- 证明文件记载项目。犬只免疫证明须含犬只照片，并载明品种、体高、体长、体重、毛色及免疫情况。 -/
def certificateComplete
    (photo breed height length weight coat immunizationRecord : Bool) : Bool :=
  photo && breed && height && length && weight && coat && immunizationRecord

theorem certificateRequiresPhoto (breed height length weight coat record : Bool) :
    certificateComplete false breed height length weight coat record = false := by
  rfl

example : certificateComplete true true true true true true true = true := by decide
example : certificateComplete true true true true false true true = false := by decide

/- 原文
第二十六条　养犬人应当依法养犬、文明养犬，尊重社会公德，遵守公共秩序，不得损害他人的合法权益，不得破坏环境卫生和公共设施。
-/

/- 养犬人的公共卫生及设施义务。养犬人不得破坏环境卫生或公共设施。 -/
def preservesEnvironmentAndFacilities (harmsSanitation damagesFacilities : Bool) : Bool :=
  !harmsSanitation && !damagesFacilities

theorem facilityDamageViolatesDuty (harmsSanitation : Bool) :
    preservesEnvironmentAndFacilities harmsSanitation true = false := by
  cases harmsSanitation <;> decide

example : preservesEnvironmentAndFacilities false false = true := by decide
example : preservesEnvironmentAndFacilities true false = false := by decide

/- 原文
第三十七条　发生狂犬病疫情的，区（县）人民政府应当根据疫情划定疫点、疫区，并依法采取紧急防治措施，养犬人应当予以配合。
-/

/- 区县人民政府疫情划定职责。发生条文所定疫情时，区县人民政府根据疫情划定疫点、疫区。 -/
def designationDutyMet (specifiedOutbreak siteDesignated areaDesignated : Bool) : Bool :=
  !specifiedOutbreak || (siteDesignated && areaDesignated)

theorem bothDesignationsRequired : designationDutyMet true true false = false := by decide

example : designationDutyMet true true true = true := by decide
example : designationDutyMet true false true = false := by decide

/- 原文
第四十六条　违反本条例第二十八条规定的，由公安机关责令改正，拒不改正，被投诉三次以上的，对个人处五百元罚款，对单位处二千元罚款；情节严重，构成治安管理处罚行为的，依法给予治安管理处罚。
-/

/- 违反第二十八条的普通罚款档。违反第二十八条、拒不改正且投诉达三次时，对个人罚五百元，对单位罚二千元。 -/
def ordinaryFine (violatesArt28 refusesCorrection organization : Bool) (complaints : Nat) : Nat :=
  if violatesArt28 && refusesCorrection && decide (3 ≤ complaints) then
    if organization then 2000 else 500
  else 0

theorem threeComplaintsReachOrganizationThreshold :
    ordinaryFine true true true 3 = 2000 := by decide

example : ordinaryFine true true false 3 = 500 := by decide
example : ordinaryFine true true false 2 = 0 := by decide
example : ordinaryFine true false true 3 = 0 := by decide

/- 原文
第五十条　对流浪猫的捕捉、收容、防疫、处置等参照本条例执行。
-/

/- 流浪猫的参照执行。流浪猫的捕捉、收容和处置等事项参照本条例。 -/
inductive CatProcedure where
  | capture | shelter | disposition | other

def listedProcedureUsesOrdinance (strayCat : Bool) : CatProcedure → Bool
  | .capture | .shelter | .disposition => strayCat
  | .other => false

theorem strayCatShelteringCovered : listedProcedureUsesOrdinance true .shelter = true := by decide

example : listedProcedureUsesOrdinance true .capture = true := by decide
example : listedProcedureUsesOrdinance false .disposition = false := by decide

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市养犬管理条例»
