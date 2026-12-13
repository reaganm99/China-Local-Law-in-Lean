import Std

/- 《上海市烟花爆竹安全管理条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285b73ac1ac8
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
-/

namespace LocalLaw.«上海市».«本级».«上海市烟花爆竹安全管理条例»

/- 原文
第八条　烟花爆竹相关行业协会应当加强行业自律管理，组织制定并公布行业自律管理制度，引导烟花爆竹经营者依法经营，宣传禁止燃放烟花爆竹相关规定以及安全燃放知识，开展烟花爆竹安全教育培训。
-/

/- 行政自律部分。协会组织并公布自律制度，引导依法经营并宣传禁放规定。 -/
def associationCompliance8 (industryAssociation publishesSelfDiscipline guidesLawfulBusiness publicizesRestrictions : Bool) : Bool := industryAssociation && publishesSelfDiscipline && guidesLawfulBusiness && publicizesRestrictions
theorem associationCompliance8Positive : associationCompliance8 true true true true = true := rfl
example : associationCompliance8 true true true true = true := rfl
example : associationCompliance8 true false true true = false := rfl

/- 原文
第十一条　违法经营、储存、运输、燃放烟花爆竹的有关信息，纳入本市公共信用信息服务平台。
-/

/- 全文。违法经营储运燃放失信信息纳入市公共信用平台。 -/
def fireworksCreditRecords11 (unlawful business storage transportation discharge cityCreditPlatform : Bool) : Bool := unlawful && (business || storage || transportation || discharge) && cityCreditPlatform
theorem fireworksCreditRecords11Positive : fireworksCreditRecords11 true false true false true true = true := rfl
example : fireworksCreditRecords11 true false true false true true = true := rfl
example : fireworksCreditRecords11 false false true false true true = false := rfl

/- 原文
第十六条　除准许经营烟花爆竹的批发企业、零售经营者和燃放作业单位外，禁止其他单位和个人以经营为目的储存烟花爆竹。
禁止烟花爆竹零售经营者在经营场所以外储存烟花爆竹。
-/

/- 全文。无准许主体不得经营性储存，零售者不得在经营场所之外储存。 -/
def commercialStorageBar16 (businessPurpose authorizedWholesale authorizedRetail dischargeOperator retailSeller outsideBusinessSite : Bool) : Bool := (businessPurpose && !(authorizedWholesale || authorizedRetail || dischargeOperator)) || (retailSeller && outsideBusinessSite)
theorem commercialStorageBar16Positive : commercialStorageBar16 true false false false false false = true := rfl
example : commercialStorageBar16 true false false false false false = true := rfl
example : commercialStorageBar16 true true false false false false = false := rfl

/- 原文
第二十条　禁止在外环线以内区域燃放烟花爆竹。
禁止在外环线以外区域的下列场所燃放烟花爆竹：
（一）国家机关驻地；
（二）文物保护单位；
（三）车站、码头、机场等交通枢纽，轨道交通设施以及铁路线路安全保护区内；
（四）易燃易爆危险物品生产、经营、储存单位；
（五）输变电、燃气、燃油等能源设施安全保护区内；
（六）医疗机构、幼儿园、学校、养老机构；
（七）商场、集贸市场、公共文化设施、宗教活动场所等人员密集场所；
（八）区、县人民政府划定并公布的其他区域、场所。
禁止燃放烟花爆竹的场所应当设置禁放警示标识，并做好安全提示和防范工作。
-/

/- 行政区域与警示标识。外环以内及外环外所列场所禁止燃放，禁放场所须设警示标识并进行安全提示。 -/
def warningSignDuty20 (insideOuterRing outsideOuterRing listedSite signsPosted safetyReminder : Bool) : Bool := (insideOuterRing || (outsideOuterRing && listedSite)) && signsPosted && safetyReminder
theorem warningSignDuty20Positive : warningSignDuty20 false true true true true = true := rfl
example : warningSignDuty20 false true true true true = true := rfl
example : warningSignDuty20 false true false true true = false := rfl

/- 原文
第二十九条　对没收的非法烟花爆竹以及烟花爆竹经营单位弃置的废旧烟花爆竹，由公安部门就地封存并组织销毁、处置。
-/

/- 行政主管主体。没收物和经营单位弃置品由公安机关负责封存及组织处置。 -/
def policeAdministrativeCustody29 (police confiscatedIllegalFireworks abandonedByOperator : Bool) : Bool := police && (confiscatedIllegalFireworks || abandonedByOperator)
theorem policeAdministrativeCustody29Positive : policeAdministrativeCustody29 true false true = true := rfl
example : policeAdministrativeCustody29 true false true = true := rfl
example : policeAdministrativeCustody29 false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市烟花爆竹安全管理条例»
