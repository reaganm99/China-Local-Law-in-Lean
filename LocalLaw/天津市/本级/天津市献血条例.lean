import Std

/- 《天津市献血条例》
天津市人民代表大会常务委员会 · 索引公布日 1999-01-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
-/

namespace LocalLaw.«天津市».«本级».«天津市献血条例»

/- 原文
第一条　为保证本市医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，促进社会主义物质文明和精神文明建设，根据《中华人民共和国献血法》（以下简称《献血法》）和有关法律、法规的规定，结合本市实际情况，制定本条例。
-/

/- 条例的制定依据与地方实际。以献血法及有关法律法规和本市实际为制定依据，立法目的包括保障临床用血需要与安全 -/
def hasStatedLegislativeBasis (legalBasis : Bool) (localCircumstances : Bool) : Bool :=
  legalBasis && localCircumstances

theorem hasStatedLegislativeBasisRule (legalBasis : Bool) (localCircumstances : Bool) :
    hasStatedLegislativeBasis legalBasis localCircumstances = (legalBasis && localCircumstances) := rfl

example : hasStatedLegislativeBasis true true = true := by decide
example : hasStatedLegislativeBasis true false = false := by decide

/- 原文
第三十四条　血站、医疗机构违反《献血法》和本条例有关规定，依照《献血法》第十九条、第二十条、第二十一条、第二十二条的规定，追究法律责任，并可以收缴依照本条例发给的许可证。
-/

/- 违法机构责任与许可证。血站、医疗机构违反有关规定时依法追责，可收缴本条例颁发的许可证 -/
def mayCollectBloodServiceLicense (bloodStation : Bool) (medicalInstitution : Bool) (violation : Bool) (licenseUnderRegulation : Bool) : Bool :=
  (bloodStation || medicalInstitution) && violation && licenseUnderRegulation

theorem mayCollectBloodServiceLicenseRule (bloodStation : Bool) (medicalInstitution : Bool) (violation : Bool) (licenseUnderRegulation : Bool) :
    mayCollectBloodServiceLicense bloodStation medicalInstitution violation licenseUnderRegulation = ((bloodStation || medicalInstitution) && violation && licenseUnderRegulation) := rfl

example : mayCollectBloodServiceLicense true false true true = true := by decide
example : mayCollectBloodServiceLicense false true true false = false := by decide

/- 原文
第三十五条　卫生行政部门和献血管理机构的工作人员在献血、采血、供血、用血的监督管理工作中玩忽职守，造成严重后果，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
-/

/- 监督管理人员失职责任。监督人员玩忽职守造成严重后果时，依是否构成犯罪分流至刑事责任或行政处分 -/
def hasBloodOversightLiability (eligibleOfficial : Bool) (neglect : Bool) (severeConsequences : Bool) : Bool :=
  eligibleOfficial && neglect && severeConsequences

theorem hasBloodOversightLiabilityRule (eligibleOfficial : Bool) (neglect : Bool) (severeConsequences : Bool) :
    hasBloodOversightLiability eligibleOfficial neglect severeConsequences = (eligibleOfficial && neglect && severeConsequences) := rfl

example : hasBloodOversightLiability true true true = true := by decide
example : hasBloodOversightLiability true true false = false := by decide

def bloodOversightSanction (liable constitutesCrime : Bool) : Option Bool :=
  if liable then some constitutesCrime else none

theorem bloodOversightCriminalPath (constitutesCrime : Bool) :
    bloodOversightSanction true constitutesCrime = some constitutesCrime := rfl

example : bloodOversightSanction true true = some true := by decide
example : bloodOversightSanction true false = some false := by decide
example : bloodOversightSanction false false = none := by decide

/- 原文
第三十八条　本条例所称血站是指血液中心、中心血站、基层血站和中心血库。
-/

/- 血站定义。包括血液中心、中心血站、基层血站和中心血库 -/
def isBloodStation (bloodCenter : Bool) (centralStation : Bool) (communityStation : Bool) (centralBank : Bool) : Bool :=
  bloodCenter || centralStation || communityStation || centralBank

theorem isBloodStationRule (bloodCenter : Bool) (centralStation : Bool) (communityStation : Bool) (centralBank : Bool) :
    isBloodStation bloodCenter centralStation communityStation centralBank = (bloodCenter || centralStation || communityStation || centralBank) := rfl

example : isBloodStation false false false true = true := by decide
example : isBloodStation false false false false = false := by decide

end LocalLaw.«天津市».«本级».«天津市献血条例»


/- 《天津市献血条例》
天津市人民代表大会常务委员会 · 索引公布日 1999-01-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
-/

namespace LocalLaw.«天津市».«本级».«天津市献血条例».Extra28

/- 原文
第二十八条　临床应急用血而血站无法及时提供急救所需血液时，医疗机构可以临时采集血液，但必须依法确保采血、用血安全。
-/

/- 临床应急但血站供给不足时的法定权限。仅当临床应急且血站不能及时供应急所需血液时，医疗机构可依本条采取依法授权措施 -/
def emergencyBloodServicePermission (medicalInstitution clinicalEmergencyNeed bloodBankUnableToSupplyInTime legallyCompliantResponse : Bool) : Bool :=
  medicalInstitution && clinicalEmergencyNeed && bloodBankUnableToSupplyInTime && legallyCompliantResponse

theorem emergencyBloodServicePermissionBoundary :
    emergencyBloodServicePermission true true true true = true ∧ emergencyBloodServicePermission true true true false = false := by decide

example : emergencyBloodServicePermission true true true true = true := by decide
example : emergencyBloodServicePermission true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市献血条例».Extra28
