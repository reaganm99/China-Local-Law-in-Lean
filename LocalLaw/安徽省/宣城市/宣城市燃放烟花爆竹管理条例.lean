import Std

/- 《宣城市燃放烟花爆竹管理条例》
宣城市人民代表大会常务委员会 · 索引公布日 2022-01-05，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强燃放烟花爆竹管理，保障公共安全和人身、财产安全，减少环境污染，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。所选目的同时包括保障安全与减少环境污染。 -/
def purpose (protectSafety reducePollution : Bool) : Bool := protectSafety && reducePollution
theorem purpose_rule (protectSafety reducePollution : Bool) : purpose protectSafety reducePollution = true ↔ protectSafety = true ∧ reducePollution = true := by simp [purpose]
example : purpose true true = true := by decide
example : purpose true false = false := by decide

/- 原文
第三条　市、县（市、区）城市建成区内禁止燃放烟花爆竹，具体范围由市、县（市、区）人民政府划定并公告。
市、县（市、区）人民政府根据需要，可以划定其他禁止燃放烟花爆竹的区域并公告。
-/

/- 其他禁放区域划定程序。市县政府划定的其他禁放区域应当公告。 -/
def designatedAndAnnounced (designated announced : Bool) : Bool := designated && announced
theorem designatedAndAnnounced_rule (designated announced : Bool) : designatedAndAnnounced designated announced = true ↔ designated = true ∧ announced = true := by simp [designatedAndAnnounced]
example : designatedAndAnnounced true true = true := by decide
example : designatedAndAnnounced true false = false := by decide

/- 原文
第四条　在禁止燃放区域外，下列地点禁止燃放烟花爆竹：
（一）文物保护单位；
（二）车站、码头、机场等交通枢纽及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存、经营单位；
（四）输变电设施安全保护区内；
（五）托育机构、幼儿园、学校及其他教育机构、医疗机构、养老机构；
（六）殡仪馆、经营性公墓、公益性公墓；
（七）文化馆、博物馆、图书馆、体育馆等公共文体活动场所；
（八）风景名胜区、山林等重点防火区；
（九）军事设施安全保护区；
（十）法律、法规以及县级以上人民政府规定的禁止燃放烟花爆竹的其他地点。
禁止燃放烟花爆竹的地点，其所有权人、使用权人或者管理单位应当设置禁止燃放警示标识，做好安全提示和防范工作。
-/

/- 警示标识设置责任。禁止地点的所有权人、使用权人或管理单位须设置警示标识。 -/
def mustPostWarning (prohibitedLocation responsibleParty : Bool) : Bool := prohibitedLocation && responsibleParty
theorem mustPostWarning_rule (prohibitedLocation responsibleParty : Bool) : mustPostWarning prohibitedLocation responsibleParty = true ↔ prohibitedLocation = true ∧ responsibleParty = true := by simp [mustPostWarning]
example : mustPostWarning true true = true := by decide
example : mustPostWarning true false = false := by decide

/- 原文
第五条　在禁止燃放烟花爆竹的区域和地点，不得销售烟花爆竹。
-/

/- 销售限制。在禁止区域或者禁止地点不得销售。 -/
def saleProhibited (area location : Bool) : Bool := area || location
theorem saleProhibited_rule (area location : Bool) : saleProhibited area location = true ↔ area = true ∨ location = true := by simp [saleProhibited]
example : saleProhibited false true = true := by decide
example : saleProhibited false false = false := by decide

/- 原文
第六条　重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹。
市人民政府应当通过新闻媒体等及时向社会发布重污染天气预警信息和禁止燃放烟花爆竹公告。
-/

/- 市政府公告内容。重污染天气公告义务包括发布预警信息和禁放公告。 -/
def bothNoticesPublished (warningPublished banPublished : Bool) : Bool := warningPublished && banPublished
theorem bothNoticesPublished_rule (warningPublished banPublished : Bool) : bothNoticesPublished warningPublished banPublished = true ↔ warningPublished = true ∧ banPublished = true := by simp [bothNoticesPublished]
example : bothNoticesPublished true true = true := by decide
example : bothNoticesPublished true false = false := by decide

/- 原文
第八条　在禁止燃放烟花爆竹的区域、地点外，不得采取危害公共安全和人身、财产安全的方式燃放烟花爆竹；倡导少放或者不放烟花爆竹。
-/

/- 禁止地点外的安全约束。处于禁止区域和地点外且行为危害安全时适用本条禁止。 -/
def outsideSafetyProhibition (outsideProhibitedSites endangersSafety : Bool) : Bool := outsideProhibitedSites && endangersSafety
theorem outsideSafetyProhibition_rule (outsideProhibitedSites endangersSafety : Bool) : outsideSafetyProhibition outsideProhibitedSites endangersSafety = true ↔ outsideProhibitedSites = true ∧ endangersSafety = true := by simp [outsideSafetyProhibition]
example : outsideSafetyProhibition true true = true := by decide
example : outsideSafetyProhibition true false = false := by decide

/- 原文
第十一条　村民委员会、居民委员会、业主委员会、物业服务企业应当配合有关部门、乡镇人民政府、街道办事处做好日常宣传、引导和监督工作，及时劝阻、报告违反规定燃放烟花爆竹行为。
鼓励村民委员会、居民委员会、业主委员会依法将燃放烟花爆竹的相关内容纳入村规民约、居民公约、业主管理规约。
-/

/- 社区组织及物业服务企业职责。列举主体应及时劝阻和报告违法燃放。 -/
def communityResponseRequired (coveredBody violationObserved : Bool) : Bool := coveredBody && violationObserved
theorem communityResponseRequired_rule (coveredBody violationObserved : Bool) : communityResponseRequired coveredBody violationObserved = true ↔ coveredBody = true ∧ violationObserved = true := by simp [communityResponseRequired]
example : communityResponseRequired true true = true := by decide
example : communityResponseRequired true false = false := by decide

/- 原文
第十四条　在禁止燃放烟花爆竹的区域内，庆典、婚庆、殡仪等服务经营者和物业服务企业、酒店、宾馆等单位，应当严格遵守禁止燃放烟花爆竹的规定，不得向服务对象提供代为购买、燃放烟花爆竹的服务，告知服务对象禁止燃放烟花爆竹，对违法燃放烟花爆竹的行为予以劝阻，劝阻无效的应当及时向公安机关报告。
-/

/- 向公安机关报告。禁放区内列举服务单位劝阻无效时须及时报告。 -/
def mustReportAfterWarning (coveredProviderInArea warningFailed : Bool) : Bool := coveredProviderInArea && warningFailed
theorem mustReportAfterWarning_rule (coveredProviderInArea warningFailed : Bool) : mustReportAfterWarning coveredProviderInArea warningFailed = true ↔ coveredProviderInArea = true ∧ warningFailed = true := by simp [mustReportAfterWarning]
example : mustReportAfterWarning true true = true := by decide
example : mustReportAfterWarning true false = false := by decide

/- 原文
第十五条　违反本条例规定，在禁止燃放烟花爆竹的区域和地点燃放烟花爆竹，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处二百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
违反本条例规定，在禁止燃放烟花爆竹的区域内，庆典、婚庆、殡仪等服务经营者和物业服务企业、酒店、宾馆等单位对违法燃放烟花爆竹的行为不劝阻或者劝阻无效后不报告的，由公安机关给予二百元以上五百元以下的罚款。
-/

/- 罚款幅度。罚款数额为二百元以上五百元以下。 -/
def fineInRange (yuan : Nat) : Bool := decide (200 ≤ yuan ∧ yuan ≤ 500)
theorem fineInRange_rule (yuan : Nat) : fineInRange yuan = true ↔ 200 ≤ yuan ∧ yuan ≤ 500 := by simp [fineInRange]
example : fineInRange 200 = true := by decide
example : fineInRange 501 = false := by decide

/- 原文
第十六条　在禁止燃放烟花爆竹的区域和地点，施放混合气体礼炮、电子鞭炮、电子礼炮，危害公共安全或者造成环境噪声污染的，依照有关法律、法规予以处罚。
-/

/- 环境噪声污染的处罚转致。本条所列行为在禁止区位造成环境噪声污染时，依有关法律法规处罚。 -/
def noiseSanctionReferral (listedConductInProhibitedSite noisePollution : Bool) : Bool := listedConductInProhibitedSite && noisePollution
theorem noiseSanctionReferral_rule (listedConductInProhibitedSite noisePollution : Bool) : noiseSanctionReferral listedConductInProhibitedSite noisePollution = true ↔ listedConductInProhibitedSite = true ∧ noisePollution = true := by simp [noiseSanctionReferral]
example : noiseSanctionReferral true true = true := by decide
example : noiseSanctionReferral true false = false := by decide

/- 原文
第十七条　负有燃放烟花爆竹管理职责的部门及其工作人员在燃放烟花爆竹管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 处分责任。存在所列管理失职违法情形时，对直接责任人员依法给予处分。 -/
def disciplinaryActionRequired (directlyResponsible coveredMisconduct : Bool) : Bool := directlyResponsible && coveredMisconduct
theorem disciplinaryActionRequired_rule (directlyResponsible coveredMisconduct : Bool) : disciplinaryActionRequired directlyResponsible coveredMisconduct = true ↔ directlyResponsible = true ∧ coveredMisconduct = true := by simp [disciplinaryActionRequired]
example : disciplinaryActionRequired true true = true := by decide
example : disciplinaryActionRequired true false = false := by decide

/- 原文
第十九条　本条例自2022年5月1日起施行。
PAGE
— 6 —
-/

/- 施行日。所查日期须在原文施行日或之后。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (date : Nat) : Bool := decide (20220501 ≤ date)
theorem effectiveFrom_rule (date : Nat) : effectiveFrom date = true ↔ 20220501 ≤ date := by simp [effectiveFrom]
example : effectiveFrom 20220501 = true := by decide
example : effectiveFrom 20220430 = false := by decide

end LocalLaw.«安徽省».«宣城市».«宣城市燃放烟花爆竹管理条例»
