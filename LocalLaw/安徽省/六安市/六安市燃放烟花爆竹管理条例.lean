import Std

/- 《六安市燃放烟花爆竹管理条例》
六安市人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-02-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
-/

namespace LocalLaw.«安徽省».«六安市».«六安市燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强燃放烟花爆竹管理，保障公共安全和人身、财产安全，改善环境质量，倡导文明的社会风尚，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。列示条文直接指定的目标，不把立法依据作为目的 -/
def listedFireworkPurpose (purpose : String) : Bool := ["加强管理","公共安全","人身安全","财产安全","改善环境质量","倡导文明社会风尚"].contains purpose
theorem listedFireworkPurposeRule : listedFireworkPurpose "改善环境质量" = true ∧ listedFireworkPurpose "国务院条例" = false := by decide
example : listedFireworkPurpose "人身安全" = true := by decide
example : listedFireworkPurpose "销售许可" = false := by decide

/- 原文
第五条　国家机关、社会团体、企事业单位和其他组织是本单位燃放烟花爆竹管理的责任主体，应当做好本单位燃放烟花爆竹管理工作。
居（村）民委员会、业主委员会应当协助做好燃放烟花爆竹管理工作，发现和劝阻违法燃放行为，并可以组织管理或者服务区域的居民、村民以及机关单位制定燃放烟花爆竹管理公约。
物业服务企业、宾馆、酒店等单位对服务区域或者责任区域内违法燃放烟花爆竹的行为，应当及时予以劝阻，劝阻无效的，向公安机关举报。
无民事行为能力人、限制民事行为能力人的监护人应当加强对被监护人燃放烟花爆竹的教育和监管。
-/

/- 第三款举报。服务或责任区域内违法燃放且劝阻无效的，列明单位向公安机关举报 -/
def venueReports (inArea illegal failed : Bool) : Bool := inArea && illegal && failed
theorem venueReportsRule : venueReports true true true = true ∧ venueReports true true false = false := by decide
example : venueReports true true true = true := by decide
example : venueReports false true true = false := by decide

/- 原文
第六条　市人民政府应当确定并公布市中心城区范围内禁止燃放烟花爆竹的区域。
除前款确定的区域外，金安区、裕安区人民政府可以根据实际，确定并公布禁止或者限制燃放烟花爆竹的区域。
霍邱县、金寨县、霍山县、舒城县、叶集区人民政府应当根据实际，确定并公布禁止或者限制燃放烟花爆竹的区域。
市、县（区）人民政府应当在其公布的禁止或者限制燃放烟花爆竹的区域，设置明显的禁止或者限制燃放警示标识。
-/

/- 第四款警示标识。市、县（区）政府在其公布的禁限区域设置明显标识 -/
def governmentSigns (published prohibited restricted : Bool) : Bool := published && (prohibited || restricted)
theorem governmentSignsRule : governmentSigns true true false = true ∧ governmentSigns true false true = true := by decide
example : governmentSigns true false true = true := by decide
example : governmentSigns false true true = false := by decide

/- 原文
第七条　下列地点禁止燃放烟花爆竹：
（一）国家机关、社会团体、科研单位等；
（二）文物保护单位；
（三）博物馆、档案馆、图书馆、体育馆、影剧院等；
（四）车站、码头、机场等交通枢纽以及轨道交通、铁路线路安全保护区；
（五）易燃易爆物品生产、储存、经营单位安全范围内；
（六）输变电设施安全保护区；
（七）医疗机构、幼儿园、学校、养老机构、社会救助站点、商场、娱乐场所等人员密集场所；
（八）重要军事设施安全保护区内；
（九）山林、公园、绿地、苗圃等重点防火区；
（十）殡仪馆、经营性墓地、公益性墓地、陵园等场所的非指定燃放区域；
（十一）县级以上人民政府规定禁止燃放烟花爆竹的其他地点。
禁止燃放烟花爆竹的地点，其所有权人、使用权人或者管理单位应当设置禁止燃放警示标识，做好安全提示和防范工作。
-/

/- 第二款警示标识。禁放地点的所有权人、使用权人或管理单位设置警示标识 -/
def siteSigns (prohibited owner user manager : Bool) : Bool := prohibited && (owner || user || manager)
theorem siteSignsRule : siteSigns true false false true = true ∧ siteSigns false false false true = false := by decide
example : siteSigns true false true false = true := by decide
example : siteSigns true false false false = false := by decide

/- 原文
第八条　在禁止燃放烟花爆竹的区域和地点，不得燃放烟花爆竹。
在限制燃放烟花爆竹的区域，县（区）人民政府应当确定并公布可以燃放规定等级烟花爆竹的时间。
重大节日、庆典活动需要燃放烟花爆竹的，由公布禁止或者限制燃放区域的人民政府依法决定并公告。
-/

/- 第二款公布时间。县（区）政府确定并公布限放区内规定等级烟花爆竹的可燃放时间 -/
def restrictedScheduleComplete (restricted determined published : Bool) : Bool := !restricted || (determined && published)
theorem restrictedScheduleCompleteRule : restrictedScheduleComplete true true false = false ∧ restrictedScheduleComplete true true true = true := by decide
example : restrictedScheduleComplete true true true = true := by decide
example : restrictedScheduleComplete true false true = false := by decide

/- 原文
第九条　重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹。
市、县（区）人民政府应当通过新闻媒体及时发布重污染天气预警信息，做好禁止燃放烟花爆竹的提示工作。
-/

/- 第二款预警信息发布。市、县（区）政府通过新闻媒体及时发布预警并作禁放提示 -/
def warningCommunicationComplete (throughMedia timely includesNotice : Bool) : Bool := throughMedia && timely && includesNotice
theorem warningCommunicationCompleteRule : warningCommunicationComplete true true false = false ∧ warningCommunicationComplete true true true = true := by decide
example : warningCommunicationComplete true true true = true := by decide
example : warningCommunicationComplete false true true = false := by decide

/- 原文
第十一条　在禁止燃放烟花爆竹的区域和地点，不得设置烟花爆竹销售网点。
-/

/- 销售网点选址。禁放区域或禁放地点触发网点设置禁令 -/
def bannedSalesSite (inBannedArea atBannedSite : Bool) : Bool := inBannedArea || atBannedSite
theorem bannedSalesSiteRule : bannedSalesSite true false = true ∧ bannedSalesSite false true = true := by decide
example : bannedSalesSite false true = true := by decide
example : bannedSalesSite false false = false := by decide

/- 原文
第十二条　禁止在烟花爆竹经营许可证载明的储存（零售）场所以外储存烟花爆竹。
烟花爆竹零售经营者存放的烟花爆竹品种和数量不得超过零售许可证载明的范围和限量。
-/

/- 零售许可证约束。按许可证记载的地点、品种与数量判断是否满足本条约束 -/
def retailerWithinLicense (listedSite listedTypes : Bool) (quantity limit : Nat) : Bool := listedSite && listedTypes && decide (quantity ≤ limit)
theorem retailerWithinLicenseRule : retailerWithinLicense true true 3 3 = true ∧ retailerWithinLicense true true 4 3 = false := by decide
example : retailerWithinLicense true true 3 3 = true := by decide
example : retailerWithinLicense false true 3 3 = false := by decide

/- 原文
第十三条　各级人民政府和有关部门，居（村）民委员会、社会团体、企事业单位和其他组织等应当开展燃放烟花爆竹管理的宣传教育活动。
广播、电视、报刊、网络媒体等应当做好燃放烟花爆竹管理的公益宣传。
-/

/- 宣传教育与公益宣传。区分组织开展管理宣传教育与媒体公益宣传两项要求 -/
def outreachComplete (education publicServiceMedia : Bool) : Bool := education && publicServiceMedia
theorem outreachCompleteRule : outreachComplete true false = false ∧ outreachComplete true true = true := by decide
example : outreachComplete true true = true := by decide
example : outreachComplete false true = false := by decide

/- 原文
第二十条　在禁止燃放烟花爆竹的区域、地点、时间内，施放电子礼炮等烟花爆竹替代物品，造成环境噪声污染的，依照有关法律、法规的规定处罚。
-/

/- 转致适用。在禁放区域、地点或时间施放替代物品并造成环境噪声污染的，按相关法律法规处理 -/
def noiseReferral (bannedArea bannedLocation bannedTime substituteItem pollution : Bool) : Bool := (bannedArea || bannedLocation || bannedTime) && substituteItem && pollution
theorem noiseReferralRule : noiseReferral false false true true true = true ∧ noiseReferral false false true true false = false := by decide
example : noiseReferral false true false true true = true := by decide
example : noiseReferral false false false true true = false := by decide

/- 原文
第二十一条　本条例自2019年2月1日起施行。
PAGE
— 2 —
-/

/- 施行日。按正文规定的日期 20190201 起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireworksInForce (dateCode : Nat) : Bool := decide (20190201 ≤ dateCode)
theorem fireworksInForceBoundary : fireworksInForce 20190131 = false ∧ fireworksInForce 20190201 = true := by decide
example : fireworksInForce 20190201 = true := by decide
example : fireworksInForce 20190131 = false := by decide

end LocalLaw.«安徽省».«六安市».«六安市燃放烟花爆竹管理条例»
