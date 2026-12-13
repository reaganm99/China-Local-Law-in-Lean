import Std

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
黔西南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2017-10-13，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州古茶树资源保护条例»

/- 原文
第十条　符合下列条件的单位和个人，由县级以上人民政府给予奖励：
（一）对古茶树资源保护做出突出贡献的；
（二）研究和合理开发利用古茶树资源取得显著成绩的；
（三）对破坏古茶树资源的行为依法制止、检举，经查证属实的，或者协助有关部门查处破坏古茶树资源行为有功的。
-/

/- 古茶树资源保护奖励。突出保护贡献、研究和合理开发利用显著成绩、经查证属实的依法制止或检举、协助查处有功均可触发奖励。 -/
def qualifiesForReward
    (outstandingProtection significantResearchAndUse lawfulInterventionOrReport
      verified meritoriousAssistance : Bool) : Bool :=
  outstandingProtection || significantResearchAndUse ||
    (lawfulInterventionOrReport && verified) || meritoriousAssistance

theorem reward_requires_verification_without_other_grounds (reported verified : Bool) :
    qualifiesForReward false false reported verified false = (reported && verified) := by
  cases reported <;> cases verified <;> rfl

example : qualifiesForReward false false true true false = true := rfl
example : qualifiesForReward false false true false false = false := rfl

/- 原文
第十一条　县级人民政府应当在古茶树集中分布区域和濒危古茶树分布点划定保护范围，确定保护对象，设立保护标志。
集体林内古茶树由所在乡（镇）人民政府、街道办事处设立保护标志。
上述土地范围外的古茶树由县级林业主管部门设立保护标志。
-/

/- 保护标志设立。按古茶树是否位于集体林确定设立保护标志的机关，并按集中分布或濒危分布确定县级人民政府的划定职责。 -/
inductive SignAuthority where
  | townshipOrSubdistrict
  | countyForestry

def signAuthority (collectiveForest : Bool) : SignAuthority :=
  if collectiveForest then .townshipOrSubdistrict else .countyForestry

def countyMustDesignate (concentrated endangeredSite : Bool) : Bool :=
  concentrated || endangeredSite

theorem endangered_site_requires_designation (concentrated : Bool) :
    countyMustDesignate concentrated true = true := by
  cases concentrated <;> rfl

example : countyMustDesignate false false = false := rfl
example : countyMustDesignate false true = true := rfl
example : signAuthority true = .townshipOrSubdistrict := rfl
example : signAuthority false = .countyForestry := rfl

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州古茶树资源保护条例»


/- 《黔西南布依族苗族自治州古茶树资源保护条例》
黔西南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2017-10-13，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州古茶树资源保护条例».Extra14

/- 原文
第十四条　鼓励合法利用古茶树种质资源通过驯化、育种，培育新优茶品种。
鼓励、支持、依法利用四球茶、坡柳茶、七舍茶、八步茶等具有显明地方特色的古茶树资源开发高端特色茶产品。
-/

/- 古茶树种质合法利用的支持。依法利用古茶树种质培育新优茶；对所列地方特色古茶树资源开发高端特色茶产品给予鼓励和支持。 -/
def encouragesTeaVarietyDevelopment (ancientTeaGermplasm lawfulUse developsQualityVarieties : Bool) : Bool :=
  ancientTeaGermplasm && lawfulUse && developsQualityVarieties
def localTeaProductSupport (distinctiveRegionalAncientTea lawfulUse developsHighEndSpecialty : Bool) : Bool :=
  distinctiveRegionalAncientTea && lawfulUse && developsHighEndSpecialty
theorem localTeaSupportIff (distinctiveRegionalAncientTea lawfulUse developsHighEndSpecialty : Bool) :
    localTeaProductSupport distinctiveRegionalAncientTea lawfulUse developsHighEndSpecialty = true ↔
    distinctiveRegionalAncientTea = true ∧ lawfulUse = true ∧ developsHighEndSpecialty = true := by
  simp [localTeaProductSupport, Bool.and_eq_true, and_assoc]
example : localTeaProductSupport true true true = true := by decide
example : localTeaProductSupport true false true = false := by decide

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州古茶树资源保护条例».Extra14
