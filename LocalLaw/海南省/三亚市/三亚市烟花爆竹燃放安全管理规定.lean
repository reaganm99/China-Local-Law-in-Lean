import Std

/- 《三亚市烟花爆竹燃放安全管理规定》
三亚市人民代表大会常务委员会 · 索引公布日 2018-09-27，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市烟花爆竹燃放安全管理规定»

/- 原文
第一条　为了加强烟花爆竹燃放安全管理，防止环境污染，保障公共安全和人身、财产安全，根据《烟花爆竹安全管理条例》和有关法律、法规的规定，结合本市实际，制定本规定。
-/

/- 立法目的中的环境目标。立法目的包括防止环境污染 -/
def pollutionAndManagementAims (pollution management : Bool) : Bool :=
  pollution && management

theorem pollutionAndManagementAims_of_conditions (p m : Bool) (hp : p = true) (hm : m = true) :
    pollutionAndManagementAims p m = true := by
  simp [pollutionAndManagementAims, hp, hm]

example : pollutionAndManagementAims true true = true := by decide
example : pollutionAndManagementAims true false = false := by decide

/- 原文
第二条　本规定适用于本市行政区域内的烟花爆竹燃放安全管理工作，法律、法规另有规定的，从其规定。
-/

/- 地域及特别规定。本市行政区域内的相关管理适用本规定，法律法规另有规定时从其规定 -/
def localManagementRuleApplies (withinCity concernsManagement otherProvision : Bool) : Bool :=
  withinCity && concernsManagement && !otherProvision

theorem localManagementRuleApplies_of_conditions (withinCity concernsManagement otherProvision : Bool)
    (hCity : withinCity = true) (hManagement : concernsManagement = true)
    (hProvision : otherProvision = false) :
    localManagementRuleApplies withinCity concernsManagement otherProvision = true := by
  simp [localManagementRuleApplies, hCity, hManagement, hProvision]

example : localManagementRuleApplies true true false = true := by decide
example : localManagementRuleApplies true true true = false := by decide

/- 原文
第四条　在本市主城区范围内，禁止燃放烟花爆竹。
对本市主城区范围的界定、调整以及需要对燃放烟花爆竹的区域和时间作临时特别规定的，由市人民政府决定并向社会公告。
-/

/- 临时规定的决定与公告。市人民政府决定临时特别规定并向社会公告 -/
def temporaryRuleProcedure (cityDecision publicAnnouncement : Bool) : Bool :=
  cityDecision && publicAnnouncement

theorem temporaryRuleProcedure_of_conditions (d a : Bool) (hd : d = true) (ha : a = true) :
    temporaryRuleProcedure d a = true := by
  simp [temporaryRuleProcedure, hd, ha]

example : temporaryRuleProcedure true true = true := by decide
example : temporaryRuleProcedure true false = false := by decide

/- 原文
第五条　禁止在本规定第四条规定区域以外的下列区域或场所燃放烟花爆竹：
（一）国家机关办公场所；
（二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区；
（三）文物保护单位、重要军事设施所在地；
（四）易燃易爆物品生产、储存单位；
（五）医疗机构、养老机构；
（六）幼儿园、学校、科研机构；
（七）公园、商场、文化娱乐场所、集贸市场及其他人员密集场所；
（八）输变电设施安全保护区内；
（九）山林等重点防火区；
（十）市人民政府规定禁止燃放烟花爆竹的其他区域。
禁止燃放烟花爆竹的区域或场所应当设置禁放警示标识，并做好安全提示和防范工作。
-/

/- 禁放标识。禁放区域或场所应设置禁放警示标识 -/
def missingProhibitionSign (prohibitedSite signPosted : Bool) : Bool :=
  prohibitedSite && !signPosted

theorem missingProhibitionSign_of_conditions (p s : Bool) (hp : p = true) (hs : s = false) :
    missingProhibitionSign p s = true := by
  simp [missingProhibitionSign, hp, hs]

example : missingProhibitionSign true false = true := by decide
example : missingProhibitionSign false false = false := by decide

/- 原文
第六条　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按规定向公安机关提出申请，经公安机关许可后，可在指定时间、指定地点燃放。
-/

/- 大型活动审批。主办单位按规定申请，公安机关许可后可按指定时间和地点燃放 -/
def eventApprovalConditions (applied approved specifiedTime specifiedPlace : Bool) : Bool :=
  applied && approved && specifiedTime && specifiedPlace

theorem eventApprovalConditions_of_conditions (t p : Bool) (ht : t = true) (hp : p = true) :
    eventApprovalConditions true true t p = true := by
  simp [eventApprovalConditions, ht, hp]

example : eventApprovalConditions true true true true = true := by decide
example : eventApprovalConditions true true false true = false := by decide

/- 原文
第七条　在禁止燃放烟花爆竹的区域或场所内，不得销售烟花爆竹。
-/

/- 禁放场所销售。禁放区域或场所内禁止销售烟花爆竹 -/
def saleFallsUnderProhibition (prohibitedSite fireworkSale : Bool) : Bool :=
  prohibitedSite && fireworkSale

theorem saleFallsUnderProhibition_of_conditions (s f : Bool) (hs : s = true) (hf : f = true) :
    saleFallsUnderProhibition s f = true := by
  simp [saleFallsUnderProhibition, hs, hf]

example : saleFallsUnderProhibition true true = true := by decide
example : saleFallsUnderProhibition false true = false := by decide

/- 原文
第八条　燃放烟花爆竹时，应当按照燃放说明安全地燃放，不得有下列行为：
（一）向行人、车辆、航空器、建筑物、公共绿地和人群密集场所抛掷点燃的烟花爆竹；
（二）在居民住宅楼的阳台、窗台、室内、楼道、屋顶燃放或者抛掷烟花爆竹;
（三）妨碍行人、车辆、航空器安全通行；
（四）对准或者指向易燃易爆的物品燃放；
（五）其他危害公共安全和人身、财产安全的行为。
限制民事行为能力人和无民事行为能力人燃放烟花爆竹，应当由监护人或者其他完全民事行为能力人陪同。
-/

/- 陪同义务。无或限制民事行为能力的燃放者应由监护人或其他完全民事行为能力人陪同 -/
def requiredEscortMissing (requiresEscort guardianPresent otherFullyCapableEscort : Bool) : Bool :=
  requiresEscort && !(guardianPresent || otherFullyCapableEscort)

theorem requiredEscortMissing_of_conditions (r g c : Bool) (hr : r = true) (hg : g = false) (hc : c = false) :
    requiredEscortMissing r g c = true := by
  simp [requiredEscortMissing, hr, hg, hc]

example : requiredEscortMissing true false false = true := by decide
example : requiredEscortMissing true false true = false := by decide

/- 原文
第九条　婚丧嫁娶事务应当移风易俗，可以使用电子炮等烟花爆竹替代品。
在本市禁止燃放烟花爆竹区域承办婚庆服务的酒店、宾馆等经营者，应当向举办婚礼的公民提前告知禁止燃放烟花爆竹的规定，并对燃放烟花爆竹的行为予以劝阻。
-/

/- 婚庆经营者提前告知。禁放区域内承办婚庆服务的经营者应提前告知禁放规定 -/
def weddingAdvanceNoticeMissing (prohibitedArea weddingService advanceNotice : Bool) : Bool :=
  prohibitedArea && weddingService && !advanceNotice

theorem weddingAdvanceNoticeMissing_of_conditions (n : Bool) (hn : n = false) :
    weddingAdvanceNoticeMissing true true n = true := by
  simp [weddingAdvanceNoticeMissing, hn]

example : weddingAdvanceNoticeMissing true true false = true := by decide
example : weddingAdvanceNoticeMissing true true true = false := by decide

/- 原文
第十四条　违法生产、经营、储存、运输烟花爆竹的，由安全生产监督管理、工商行政管理、公安、交通、质量技术监督等主管部门按照有关法律、法规的规定处罚。
-/

/- 违法行为的处罚依据。对条文所列违法行为，由主管部门依法处罚 -/
def enforcementPrerequisites (coveredViolation competentAuthority statutoryBasis : Bool) : Bool :=
  coveredViolation && competentAuthority && statutoryBasis

theorem enforcementPrerequisites_of_conditions (c b : Bool) (hc : c = true) (hb : b = true) :
    enforcementPrerequisites true c b = true := by
  simp [enforcementPrerequisites, hc, hb]

example : enforcementPrerequisites true true true = true := by decide
example : enforcementPrerequisites true false true = false := by decide

end LocalLaw.«海南省».«三亚市».«三亚市烟花爆竹燃放安全管理规定»
