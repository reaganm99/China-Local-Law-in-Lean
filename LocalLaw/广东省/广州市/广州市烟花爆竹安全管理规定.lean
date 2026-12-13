import Std

/- 《广州市烟花爆竹安全管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2020-11-04，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
-/

namespace LocalLaw.«广东省».«广州市».«广州市烟花爆竹安全管理规定»

/- 原文
第四条　镇人民政府、街道办事处应当将烟花爆竹安全管理纳入社会治安综合治理工作，加强组织协调和指导监督。
各机关、团体、企事业单位应当根据社会治安综合治理的任务、要求，协助做好烟花爆竹的安全管理工作。
-/

/- 综合治理行政职责。镇政府、街道办将管理纳入综合治理，加强组织协调和指导监督，各相关单位按综合治理任务和要求协助。 -/
def localGovernanceDutiesRule (includedInGovernance organizationAndCoordination guidanceAndSupervision assistanceByRelevantUnits : Bool) : Bool := includedInGovernance && organizationAndCoordination && guidanceAndSupervision && assistanceByRelevantUnits

theorem localGovernanceDuties (includedInGovernance organizationAndCoordination guidanceAndSupervision assistanceByRelevantUnits : Bool) : localGovernanceDutiesRule includedInGovernance organizationAndCoordination guidanceAndSupervision assistanceByRelevantUnits = true ↔ includedInGovernance = true ∧ organizationAndCoordination = true ∧ guidanceAndSupervision = true ∧ assistanceByRelevantUnits = true := by
  simp [localGovernanceDutiesRule, Bool.and_eq_true, and_assoc]

example : localGovernanceDutiesRule true true true true = true := by decide
example : localGovernanceDutiesRule true true true false = false := by decide

/- 原文
第五条　各级人民政府及其派出机构，基层群众性自治组织、社会团体、企事业单位和其他组织，应当在本地区、本单位定期组织开展烟花爆竹安全管理的宣传，并在重大节日期间加大宣传力度。
广播、电视、报刊、互联网等媒体应当开展烟花爆竹安全管理的宣传教育工作。
学校、幼儿园和未成年人的监护人应当对未成年人进行安全燃放烟花爆竹的教育。
-/

/- 宣传教育职责分工。有关组织在本地区、本单位定期宣传并在重大节日加大力度，媒体开展宣传教育，学校、幼儿园及监护人教育未成年人。 -/
def publicEducationDutiesRule (routineOutreach increasedFestivalOutreach mediaEducation minorEducation : Bool) : Bool := routineOutreach && increasedFestivalOutreach && mediaEducation && minorEducation

theorem publicEducationDuties (routineOutreach increasedFestivalOutreach mediaEducation minorEducation : Bool) : publicEducationDutiesRule routineOutreach increasedFestivalOutreach mediaEducation minorEducation = true ↔ routineOutreach = true ∧ increasedFestivalOutreach = true ∧ mediaEducation = true ∧ minorEducation = true := by
  simp [publicEducationDutiesRule, Bool.and_eq_true, and_assoc]

example : publicEducationDutiesRule true true true true = true := by decide
example : publicEducationDutiesRule true true true false = false := by decide

/- 原文
第七条　本市下列区域内禁止燃放烟花爆竹：
（一）越秀区、海珠区、荔湾区、天河区、白云区、黄埔区范围内；
（二）白云国际机场周边下列村（社区）：新雅街广塘村、团结村，花山镇东湖村、小布村、平东村、平山圩、洛场村，花东镇天和村、九湖村、凤冈村、三凤村、九一村、推广社区、象山村、南溪村、山下村、永光村、大塘村、七庄村、石角村、李溪村等。
其他区域限制或者禁止燃放烟花爆竹时间、地点和种类的范围，由所在区人民政府确定并向社会公告。
-/

/- 其他区域公告职责。所在区人民政府确定其他区域限制或禁止范围并向社会公告。 -/
def districtPublicNoticeRule (districtGovernment scopeDetermined publiclyAnnounced : Bool) : Bool := districtGovernment && scopeDetermined && publiclyAnnounced

theorem districtPublicNotice (districtGovernment scopeDetermined publiclyAnnounced : Bool) : districtPublicNoticeRule districtGovernment scopeDetermined publiclyAnnounced = true ↔ districtGovernment = true ∧ scopeDetermined = true ∧ publiclyAnnounced = true := by
  simp [districtPublicNoticeRule, Bool.and_eq_true, and_assoc]

example : districtPublicNoticeRule true true true = true := by decide
example : districtPublicNoticeRule true true false = false := by decide

/- 原文
第八条　在本规定第七条规定的区域范围以外，禁止任何单位和个人在下列地点及其周边区域燃放烟花爆竹：
（一）国家机关办公场所；
（二）博物馆、展览馆、档案馆、图书馆，文物保护单位、文物保护点、历史文化街区、历史建筑保护范围；
（三）易燃易爆物品生产、经营、储存单位和其他重点消防单位；
（四）输变电设施安全保护区内；
（五）医疗机构、幼儿园、中小学校、青少年宫、养老机构、商场、市场等；
（六）山林、苗圃等重点防火区，饮用水水源一级保护区；
（七）车站、码头、机场等交通枢纽，轨道交通以及铁路线路安全保护区，以及过街天桥、立交桥、隧道、机动车停车场等场所；
（八）其他具有火灾、爆炸危险的场所和消防安全重点单位。
前款规定禁止燃放烟花爆竹的地点及其周边具体范围，由有关单位按规定设置明显的禁止燃放烟花爆竹警示标志，并负责维护。
-/

/- 警示标志管理职责。有关单位按规定设置明显警示标志并负责维护。 -/
def warningSignDutiesRule (responsibleUnit conspicuousSignsPosted signsMaintained : Bool) : Bool := responsibleUnit && conspicuousSignsPosted && signsMaintained

theorem warningSignDuties (responsibleUnit conspicuousSignsPosted signsMaintained : Bool) : warningSignDutiesRule responsibleUnit conspicuousSignsPosted signsMaintained = true ↔ responsibleUnit = true ∧ conspicuousSignsPosted = true ∧ signsMaintained = true := by
  simp [warningSignDutiesRule, Bool.and_eq_true, and_assoc]

example : warningSignDutiesRule true true true = true := by decide
example : warningSignDutiesRule true true false = false := by decide

/- 原文
第九条　在本规定第七条规定的区域范围内，因重大的节日、庆祝、庆典以及其他重要活动，确需燃放烟花爆竹的，由主办单位向市公安机关申请，经市公安机关审查批准和发出通告后，在指定的时间、地点燃放。
-/

/- 重大活动审查与通告。在该条适用的重大活动情形下，由主办单位向市公安机关申请，市公安机关审查批准并发出通告。 -/
def eventAdministrativeProcedureRule (organizerApplication municipalPoliceReviewAndApproval municipalPoliceNotice : Bool) : Bool := organizerApplication && municipalPoliceReviewAndApproval && municipalPoliceNotice

theorem eventAdministrativeProcedure (organizerApplication municipalPoliceReviewAndApproval municipalPoliceNotice : Bool) : eventAdministrativeProcedureRule organizerApplication municipalPoliceReviewAndApproval municipalPoliceNotice = true ↔ organizerApplication = true ∧ municipalPoliceReviewAndApproval = true ∧ municipalPoliceNotice = true := by
  simp [eventAdministrativeProcedureRule, Bool.and_eq_true, and_assoc]

example : eventAdministrativeProcedureRule true true true = true := by decide
example : eventAdministrativeProcedureRule true true false = false := by decide

/- 原文
第十二条　本市行政区域内禁止生产烟花爆竹。
在本规定第七条、第八条规定的区域范围内，禁止销售烟花爆竹。
在本规定第七条、第八条规定的区域范围以外，从事烟花爆竹经营的，应当依法取得应急管理部门核发的烟花爆竹经营许可证。
-/

/- 经营许可机关。对于条文规定的须领证情形，经营许可证由应急管理部门依法核发。 -/
def businessLicenseAuthorityRule (licenseRequired issuedByEmergencyManagement lawfullyIssued : Bool) : Bool := licenseRequired && issuedByEmergencyManagement && lawfullyIssued

theorem businessLicenseAuthority (licenseRequired issuedByEmergencyManagement lawfullyIssued : Bool) : businessLicenseAuthorityRule licenseRequired issuedByEmergencyManagement lawfullyIssued = true ↔ licenseRequired = true ∧ issuedByEmergencyManagement = true ∧ lawfullyIssued = true := by
  simp [businessLicenseAuthorityRule, Bool.and_eq_true, and_assoc]

example : businessLicenseAuthorityRule true true true = true := by decide
example : businessLicenseAuthorityRule true true false = false := by decide

/- 原文
第十七条　违反本规定第六条、第七条、第八条、第九条、第十条、第十一条的规定，在禁止燃放烟花爆竹的时间、地点、区域燃放烟花爆竹的，或者不遵守安全燃放要求的，由公安机关依照《烟花爆竹安全管理条例》的有关规定处罚。
-/

/- 处罚机关及依据。第十七条所列违规由公安机关依据该条指向的行政法规有关规定处罚。 -/
def dischargePenaltyAuthorityRule (coveredViolation policeAuthority referencedRegulation : Bool) : Bool := coveredViolation && policeAuthority && referencedRegulation

theorem dischargePenaltyAuthority (coveredViolation policeAuthority referencedRegulation : Bool) : dischargePenaltyAuthorityRule coveredViolation policeAuthority referencedRegulation = true ↔ coveredViolation = true ∧ policeAuthority = true ∧ referencedRegulation = true := by
  simp [dischargePenaltyAuthorityRule, Bool.and_eq_true, and_assoc]

example : dischargePenaltyAuthorityRule true true true = true := by decide
example : dischargePenaltyAuthorityRule true true false = false := by decide

/- 原文
第十八条　违反本规定第十二条的规定，未经许可生产、经营烟花爆竹的，由应急管理部门依照《烟花爆竹安全管理条例》的有关规定处罚。
-/

/- 处罚机关及依据。第十八条所列违规由应急管理部门依据该条指向的行政法规有关规定处罚。 -/
def businessPenaltyAuthorityRule (coveredViolation emergencyManagementAuthority referencedRegulation : Bool) : Bool := coveredViolation && emergencyManagementAuthority && referencedRegulation

theorem businessPenaltyAuthority (coveredViolation emergencyManagementAuthority referencedRegulation : Bool) : businessPenaltyAuthorityRule coveredViolation emergencyManagementAuthority referencedRegulation = true ↔ coveredViolation = true ∧ emergencyManagementAuthority = true ∧ referencedRegulation = true := by
  simp [businessPenaltyAuthorityRule, Bool.and_eq_true, and_assoc]

example : businessPenaltyAuthorityRule true true true = true := by decide
example : businessPenaltyAuthorityRule true true false = false := by decide

/- 原文
第十九条　违反本规定十三条、第十六条的规定，非法运输、携带烟花爆竹搭乘公共交通工具，携带烟花爆竹进入酒店、旅馆、商场等人员密集场所，快递、邮寄烟花爆竹，或者在托运、快递、邮寄的行李、包裹、邮件中夹带烟花爆竹的，由公安机关依照《烟花爆竹安全管理条例》的有关规定处罚。
-/

/- 处罚机关及依据。第十九条所列违规由公安机关依据该条指向的行政法规有关规定处罚。 -/
def transportPenaltyAuthorityRule (coveredViolation policeAuthority referencedRegulation : Bool) : Bool := coveredViolation && policeAuthority && referencedRegulation

theorem transportPenaltyAuthority (coveredViolation policeAuthority referencedRegulation : Bool) : transportPenaltyAuthorityRule coveredViolation policeAuthority referencedRegulation = true ↔ coveredViolation = true ∧ policeAuthority = true ∧ referencedRegulation = true := by
  simp [transportPenaltyAuthorityRule, Bool.and_eq_true, and_assoc]

example : transportPenaltyAuthorityRule true true true = true := by decide
example : transportPenaltyAuthorityRule true true false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市烟花爆竹安全管理规定»


/- 《广州市烟花爆竹安全管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2020-11-04，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
-/

namespace LocalLaw.«广东省».«广州市».«广州市烟花爆竹安全管理规定».Extra16

/- 原文
第十六条　禁止携带烟花爆竹乘坐车、船、飞机等公共交通工具。禁止携带烟花爆竹进入酒店、旅馆、商场等人员密集场所。
禁止快递、邮寄烟花爆竹，禁止在托运、快递、邮寄的行李、包裹、邮件中夹带烟花爆竹。
-/

/- 行政禁令。禁止携带烟花爆竹上公交通或进入密集场所，禁止寄递或在托运寄递物中夹带。 -/
def fireworkDeliveryAndCarriageBan16 (fireworks publicTransit crowdedVenue courier mail concealedInConsignment : Bool) : Bool := fireworks && (publicTransit || crowdedVenue || courier || mail || concealedInConsignment)
theorem fireworkDeliveryAndCarriageBan16Positive : fireworkDeliveryAndCarriageBan16 true false false true false false = true := rfl
example : fireworkDeliveryAndCarriageBan16 true false false true false false = true := rfl
example : fireworkDeliveryAndCarriageBan16 false false false true false false = false := rfl

end LocalLaw.«广东省».«广州市».«广州市烟花爆竹安全管理规定».Extra16
