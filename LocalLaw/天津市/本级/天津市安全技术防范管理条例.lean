import Std

/- 《天津市安全技术防范管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
-/

namespace LocalLaw.«天津市».«本级».«天津市安全技术防范管理条例»

/- 原文
第一条　为了正确运用安全技术，规范安全技术防范手段，维护公共安全，保障国家、集体财产和公民人身、财产安全，根据有关法律、法规规定，结合本市实际情况，制定本条例。
-/

/- 立法目的。条例将维护公共安全和保护公民人身财产安全列为立法目的 -/
def technicalProtectionLegislativePurpose (protectsPublicSafety protectsPersonalSafety protectsProperty: Bool) : Bool :=
  protectsPublicSafety && protectsPersonalSafety && protectsProperty

theorem technicalProtectionLegislativePurposeRequires1 (protectsPublicSafety protectsPersonalSafety protectsProperty: Bool)
    (h : technicalProtectionLegislativePurpose protectsPublicSafety protectsPersonalSafety protectsProperty = true) : (protectsPersonalSafety && protectsProperty) = true := by
  cases protectsPublicSafety <;> cases protectsPersonalSafety <;> cases protectsProperty <;> simp_all [technicalProtectionLegislativePurpose]

example : technicalProtectionLegislativePurpose true true true = true := by decide
example : technicalProtectionLegislativePurpose true true false = false := by decide

/- 原文
第二条　本条例所称安全技术防范是指运用安全技术防范产品（以下简称技防产品）、安全技术防范系统（以下简称技防系统），预防、制止违法犯罪行为和重大治安事故，维护公共安全的活动。
本条例所称技防产品是指列入国家《安全技术防范产品目录》，具有防入侵、防抢劫、防盗窃、防爆炸、防破坏等功能的专用产品。
本条例所称技防系统是指综合运用技防产品和相关科学技术手段、管理活动所组成的安全防范系统。
-/

/- 产品定义中的目录条件。归类为条例所称技防产品须列入国家目录并具备该条所指专门功能 -/
def technicalProtectionProductCatalogue (inNationalProductCatalogue performsStatutoryDedicatedFunction: Bool) : Bool :=
  inNationalProductCatalogue && performsStatutoryDedicatedFunction

theorem technicalProtectionProductCatalogueRequires2 (inNationalProductCatalogue performsStatutoryDedicatedFunction: Bool)
    (h : technicalProtectionProductCatalogue inNationalProductCatalogue performsStatutoryDedicatedFunction = true) : (inNationalProductCatalogue) = true := by
  cases inNationalProductCatalogue <;> cases performsStatutoryDedicatedFunction <;> simp_all [technicalProtectionProductCatalogue]

example : technicalProtectionProductCatalogue true true = true := by decide
example : technicalProtectionProductCatalogue true false = false := by decide

/- 原文
第三条　公安机关主管本市安全技术防范管理工作。
建设、市场监管、进出口商品检验等有关行政主管部门，在各自职责范围内依法做好安全技术防范管理工作。
-/

/- 主管机关分工。公安机关主管，其他所列行政主管部门依法在其职责范围履行管理职责 -/
def technicalProtectionSectorAdministration (publicSecurityLeads sectorAuthority withinSectorMandate: Bool) : Bool :=
  (publicSecurityLeads || (sectorAuthority && withinSectorMandate))

theorem technicalProtectionSectorAdministrationRequires3 (publicSecurityLeads sectorAuthority withinSectorMandate: Bool)
    (h : technicalProtectionSectorAdministration publicSecurityLeads sectorAuthority withinSectorMandate = true) : (publicSecurityLeads || withinSectorMandate) = true := by
  cases publicSecurityLeads <;> cases sectorAuthority <;> cases withinSectorMandate <;> simp_all [technicalProtectionSectorAdministration]

example : technicalProtectionSectorAdministration true true true = true := by decide
example : technicalProtectionSectorAdministration false true false = false := by decide

/- 原文
第四条　治安保卫重点单位对重要部位应当设置必要的技防系统，实施重点保护。治安保卫重点单位由市或者区人民政府按照有关法规的规定确定。
新建成片住宅小区应当按照国家和本市有关安全防范强制性技术标准的要求，设置技防系统。
非治安保卫重点单位的财务室、档案室、配电室、收银台、出入口等重要部位，应当根据实际需要采取安全技术防范措施。
-/

/- 重点单位的行政认定。治安保卫重点单位由市或区政府依照有关法规确定 -/
def technicalProtectionKeyUnitDesignation (cityGovernment districtGovernment followsApplicableRegulations: Bool) : Bool :=
  (cityGovernment || districtGovernment) && followsApplicableRegulations

theorem technicalProtectionKeyUnitDesignationRequires4 (cityGovernment districtGovernment followsApplicableRegulations: Bool)
    (h : technicalProtectionKeyUnitDesignation cityGovernment districtGovernment followsApplicableRegulations = true) : (followsApplicableRegulations) = true := by
  cases cityGovernment <;> cases districtGovernment <;> cases followsApplicableRegulations <;> simp_all [technicalProtectionKeyUnitDesignation]

example : technicalProtectionKeyUnitDesignation true true true = true := by decide
example : technicalProtectionKeyUnitDesignation true true false = false := by decide

/- 原文
第九条　安全技术防范产品质量监督抽查由市场监管部门组织实施或者会同公安机关组织实施。
日常监督检查由市场监管部门和公安机关在各自职责范围内依法组织实施，并避免重复检查。
-/

/- 产品质量监督抽查机关。由市场监管部门单独组织或会同公安机关组织抽查 -/
def technicalProtectionProductSpotChecks (marketAuthorityOrganises policeParticipates policeSharesOrganisation: Bool) : Bool :=
  marketAuthorityOrganises && (!policeParticipates || policeSharesOrganisation)

theorem technicalProtectionProductSpotChecksRequires9 (marketAuthorityOrganises policeParticipates policeSharesOrganisation: Bool)
    (h : technicalProtectionProductSpotChecks marketAuthorityOrganises policeParticipates policeSharesOrganisation = true) : (marketAuthorityOrganises) = true := by
  cases marketAuthorityOrganises <;> cases policeParticipates <;> cases policeSharesOrganisation <;> simp_all [technicalProtectionProductSpotChecks]

example : technicalProtectionProductSpotChecks true true true = true := by decide
example : technicalProtectionProductSpotChecks true true false = false := by decide

/- 原文
第十三条　生产、销售、设计、安装、维修单位及其人员对使用单位已投入使用的技防产品、技防系统的安全技术特性，应当采取措施保守秘密。
-/

/- 使用单位的保密权利。条例所列单位和人员对使用单位已投入使用的产品、系统技术特性承担保密义务 -/
def technicalProtectionConfidentialityDuty (coveredProvider alreadyInUse concernsTechnicalCharacteristics: Bool) : Bool :=
  coveredProvider && alreadyInUse && concernsTechnicalCharacteristics

theorem technicalProtectionConfidentialityDutyRequires13 (coveredProvider alreadyInUse concernsTechnicalCharacteristics: Bool)
    (h : technicalProtectionConfidentialityDuty coveredProvider alreadyInUse concernsTechnicalCharacteristics = true) : (alreadyInUse) = true := by
  cases coveredProvider <;> cases alreadyInUse <;> cases concernsTechnicalCharacteristics <;> simp_all [technicalProtectionConfidentialityDuty]

example : technicalProtectionConfidentialityDuty true true true = true := by decide
example : technicalProtectionConfidentialityDuty true true false = false := by decide

/- 原文
第二十条　违反本条例规定，单位和个人利用技防产品或者技防系统侵犯他人隐私以及其他合法权益的，由公安机关责令停止违法行为，拒不停止的，由公安机关强制拆除；违反治安管理规定的，依法给予处罚。
-/

/- 侵权停止与强制拆除。公安机关责令停止侵权行为，拒不停止才进入本条强制拆除情形 -/
def technicalProtectionPrivacyRemedy (rightsInfringement policeOrderedStop refusedToStop: Bool) : Bool :=
  rightsInfringement && policeOrderedStop && refusedToStop

theorem technicalProtectionPrivacyRemedyRequires20 (rightsInfringement policeOrderedStop refusedToStop: Bool)
    (h : technicalProtectionPrivacyRemedy rightsInfringement policeOrderedStop refusedToStop = true) : (policeOrderedStop && refusedToStop) = true := by
  cases rightsInfringement <;> cases policeOrderedStop <;> cases refusedToStop <;> simp_all [technicalProtectionPrivacyRemedy]

example : technicalProtectionPrivacyRemedy true true true = true := by decide
example : technicalProtectionPrivacyRemedy true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市安全技术防范管理条例»
