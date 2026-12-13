import Std

/- 《大连高新技术产业园区条例》
大连市人民代表大会常务委员会 · 索引公布日 2010-10-25，施行日 2010-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
-/

namespace LocalLaw.«辽宁省».«大连市».«大连高新技术产业园区条例»

/- 原文
第七条　高新区管委会可以根据实际工作需要，按照科学、精简、高效的原则，在核定的编制数额内设立职能机构。
市人民政府有关主管部门可以将其有关经济管理权限和其他相关行政管理职能依法委托高新区管委会行使。
-/

/- 高新区管委会职能机构设置。设立职能机构需符合实际工作需要及科学、精简、高效原则，且不得超出核定编制数额。 -/
def institutionSetup (needed scientific streamlined efficient : Bool)
    (proposed approved : Nat) : Bool :=
  needed && scientific && streamlined && efficient && decide (proposed ≤ approved)

theorem institution_denied_over_quota (needed scientific streamlined efficient : Bool)
    (proposed approved : Nat) (over : approved < proposed) :
    institutionSetup needed scientific streamlined efficient proposed approved = false := by
  simp [institutionSetup, Nat.not_le.mpr over]

example : institutionSetup true true true true 5 5 = true := by decide
example : institutionSetup true true true true 6 5 = false := by decide
example : institutionSetup true true false true 4 5 = false := by decide

/- 原文
第九条　高新区改革、建设和发展的重大决策事项，涉及区内市场主体和群众切身利益的，决策机关应当依法举行听证。
-/

/- 高新区重大决策听证。改革、建设和发展的重大决策事项涉及区内市场主体和群众切身利益时，决策机关应依法举行听证。 -/
def hearingRequired (coveredSubject major directlyAffectsLocalInterests : Bool) : Bool :=
  coveredSubject && major && directlyAffectsLocalInterests

theorem hearing_required_for_major_decision (coveredSubject major affected : Bool)
    (inScope : coveredSubject = true) (isMajor : major = true) (direct : affected = true) :
    hearingRequired coveredSubject major affected = true := by
  simp [hearingRequired, inScope, isMajor, direct]

example : hearingRequired true true true = true := by decide
example : hearingRequired true true false = false := by decide
example : hearingRequired true false true = false := by decide

/- 原文
第十三条　任何单位和个人可以依法在高新区投资、兴办企业或者设立机构。
单位和个人在高新区兴办属于国家重点支持高新技术领域的企业经依法认定，享受高新技术企业有关优惠政策。
-/

/- 高新技术企业优惠政策适用。单位和个人在高新区兴办属于国家重点支持领域的高新技术企业，经依法认定后享受有关优惠。 -/
def taxOrOtherHighTechBenefit (inZone supportedField lawfullyRecognized : Bool) : Bool :=
  inZone && supportedField && lawfullyRecognized

theorem benefit_requires_recognition (inZone supportedField : Bool) :
    taxOrOtherHighTechBenefit inZone supportedField false = false := by
  simp [taxOrOtherHighTechBenefit]

example : taxOrOtherHighTechBenefit true true true = true := by decide
example : taxOrOtherHighTechBenefit true true false = false := by decide
example : taxOrOtherHighTechBenefit true false true = false := by decide

/- 原文
第十四条　鼓励科技人员以知识产权、科技成果等无形资产入股的方式创办企业。
以知识产权和其他可以用货币估价并可以依法转让的科技成果作价出资的，其占企业注册资本的比例，可以由出资各方依法协商约定，但是以国有资产出资的，应当符合有关国有资产的管理规定。
投资人可以用能够以货币估价并可依法转让的债权作价出资。
-/

/- 科技成果和债权作价出资。符合货币估价和依法转让条件的科技成果出资，其注册资本比例可依法协商约定。涉及国有资产时另须符合国有资产管理规定。可货币估价且可依法转让的债权可作价出资。 -/
def technologyCapitalShareAgreement (valuable transferable lawfulAgreement
    stateOwned assetRulesComplied : Bool) : Bool :=
  valuable && transferable && lawfulAgreement && (!stateOwned || assetRulesComplied)

def claimCapitalContribution (valuable transferable : Bool) : Bool :=
  valuable && transferable

theorem state_asset_contribution_needs_compliance (valuable transferable lawfulAgreement : Bool) :
    technologyCapitalShareAgreement valuable transferable lawfulAgreement true false = false := by
  simp [technologyCapitalShareAgreement]

example : technologyCapitalShareAgreement true true true false false = true := by decide
example : technologyCapitalShareAgreement true true true true false = false := by decide
example : claimCapitalContribution true true = true := by decide
example : claimCapitalContribution true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连高新技术产业园区条例»


/- 《大连高新技术产业园区条例》
大连市人民代表大会常务委员会 · 索引公布日 2010-10-25，施行日 2010-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
-/

namespace LocalLaw.«辽宁省».«大连市».«大连高新技术产业园区条例».Extra20

/- 原文
第二十条　高新区为在区内从事各种咨询、科研与技术合作、投资创业和其他专业服务的各类人才的工作、生活提供便利条件，并对软件高级人才给予重点扶持。
-/

/- 高新区人才工作生活便利。园区便利从事列举咨询科研技术合作投资创业等服务人才，并对高级软件人才重点扶持 -/
def highTechZoneTalentServices (withinHighTechZone professionalTalent consulting researchCooperation investmentStartup professionalServices : Bool) : Bool :=
  withinHighTechZone && professionalTalent && (consulting || researchCooperation || investmentStartup || professionalServices)

theorem highTechZoneTalentServicesBoundary :
    highTechZoneTalentServices true true true true true true = true ∧ highTechZoneTalentServices true false true true true true = false := by decide

example : highTechZoneTalentServices true true true true true true = true := by decide
example : highTechZoneTalentServices true false true true true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连高新技术产业园区条例».Extra20
