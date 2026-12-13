import Std

/- 《崇左市烟花爆竹燃放管理条例》
崇左市人民代表大会常务委员会 · 索引公布日 2021-04-18，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市烟花爆竹燃放管理条例»

/- 原文
第三条　烟花爆竹燃放管理应当坚持教育引导、严格管控、综合治理的原则。
-/

/- 治理原则。并行体现教育、管控与综合治理。 -/
def principles (education control integrated : Bool) : Bool := education && control && integrated
theorem principlesRule (e i : Bool) : principles e false i = false := by simp [principles]
example : principles true true true = true := by decide
example : principles true false true = false := by decide

/- 原文
第五条　公安机关负责烟花爆竹燃放的公共安全管理工作，组织查处非法燃放烟花爆竹行为。
应急管理、教育、民政、生态环境、住房城乡建设、交通运输、市场监督管理、城乡综合执法管理、气象等部门，应当按照各自职责做好烟花爆竹燃放的监督管理工作。
-/

/- 公安职责。公安承担公共安全管理及组织查处职责。 -/
def policeRemit (police safety enforcement : Bool) : Bool := police && (safety || enforcement)
theorem policeRemitRule (s e : Bool) : policeRemit false s e = false := by simp [policeRemit]
example : policeRemit true false true = true := by decide
example : policeRemit false true true = false := by decide

/- 原文
第六条　村（居）民委员会、物业服务人应当协助乡镇人民政府、街道办事处做好本管理服务区域范围内的烟花爆竹燃放管理工作。
鼓励村（居）民委员会和业主委员会将燃放烟花爆竹的相关内容纳入村规民约、居民公约、业主规约。
-/

/- 属地协助。村居委会或物业服务人在本管理服务区域内协助乡镇或街道。 -/
def localAssistance (committee property inArea : Bool) : Bool := (committee || property) && inArea
theorem localAssistanceRule (c p : Bool) : localAssistance c p false = false := by simp [localAssistance]
example : localAssistance false true true = true := by decide
example : localAssistance true false false = false := by decide

/- 原文
第七条　市、县级人民政府及其有关部门，乡（镇）人民政府、街道办事处，应当组织开展烟花爆竹燃放管理的宣传教育。
广播、电视、报刊、互联网等媒体应当做好依法燃放烟花爆竹的宣传工作。
中小学校应当加强对学生烟花爆竹燃放安全知识的教育。
-/

/- 宣传教育。政府及部门组织宣传教育，媒体宣传，中小学校教育学生。 -/
def educationDuties (gov media school organized publicized taught : Bool) : Bool := (!gov || organized) && (!media || publicized) && (!school || taught)
theorem educationDutiesRule (o p : Bool) : educationDuties false false true o p false = false := by simp [educationDuties]
example : educationDuties true true true true true true = true := by decide
example : educationDuties true true true true true false = false := by decide

/- 原文
第八条　市、县级人民政府应当根据实际情况划定禁止燃放烟花爆竹的区域，并向社会公布。
在禁止燃放烟花爆竹的区域内，任何单位和个人不得销售、燃放烟花爆竹。
-/

/- 划区及公布。市县级政府划定并公布禁放区域。 -/
def publishedZone (cityCounty designated published : Bool) : Bool := cityCounty && designated && published
theorem publishedZoneRule (g d : Bool) : publishedZone g d false = false := by simp [publishedZone]
example : publishedZone true true true = true := by decide
example : publishedZone true true false = false := by decide

/- 原文
第九条　在禁止燃放烟花爆竹的区域外，市、县级人民政府可以根据实际情况规定禁止燃放烟花爆竹的时段、区域，并向社会公布。
-/

/- 额外限制公告。在已划定禁放区域之外，市县级政府可规定额外禁放时段或区域并公布。 -/
def additionalRestriction (cityCounty outside timeOrArea published : Bool) : Bool := cityCounty && outside && timeOrArea && published
theorem additionalRestrictionRule (g t p : Bool) : additionalRestriction g false t p = false := by simp [additionalRestriction]
example : additionalRestriction true true true true = true := by decide
example : additionalRestriction true false true true = false := by decide

/- 原文
第十条　在禁止燃放烟花爆竹区域外的下列场所，禁止燃放烟花爆竹:
（一）文物保护单位、博物馆、档案馆、图书馆、纪念馆等公共文化场所；
（二）车站、码头、机场等交通枢纽，以及轨道交通设施、铁路线路安全保护区内；
（三）易燃易爆物生产、储备单位和石油、天然气输送管道的安全保护区内；
（四)粮食储备仓库、物流仓储等单位；
（五）国家机关和事业单位办公区、产业园区办公区、医疗机构、幼儿园、学校、养老（儿童）福利机构；
（六）山林、草场等重点防火区；
（七）法律、法规、规章及市、县级人民政府规定的禁止燃放烟花爆竹的其他场所。
前款规定禁止燃放烟花爆竹的场所，县级人民政府应当组织设置明显的禁止燃放烟花爆竹警示标识。
-/

/- 警示标识。县级政府对条文所列禁放场所组织设置明显警示标识。 -/
def signCompliance (outside listed organized visible : Bool) : Bool := !(outside && listed) || (organized && visible)
theorem signComplianceRule (o : Bool) : signCompliance true true o false = false := by simp [signCompliance]
example : signCompliance true true true true = true := by decide
example : signCompliance true true true false = false := by decide

/- 原文
第十一条　污染天气预警期间，市、县级人民政府应当依据污染天气的预警等级，及时启动应急预案，根据应急需要采取禁止燃放烟花爆竹措施。
-/

/- 预警预案。预警期间按等级及时启动预案，有应急需要时采取禁放措施。 -/
def alertResponse (alert basedOnLevel timely emergencyNeed restriction : Bool) : Bool := !alert || (basedOnLevel && timely && (!emergencyNeed || restriction))
theorem alertResponseRule (r : Bool) : alertResponse true true true true r = r := by simp [alertResponse]
example : alertResponse true true true false false = true := by decide
example : alertResponse true true true true false = false := by decide

/- 原文
第十二条　重大公共活动期间，需要在禁止燃放烟花爆竹区域或者时段内燃放烟花爆竹的，由市、县级人民政府决定并向社会公布；需要举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按照分级管理的规定，依法向公安机关提出申请，经许可方可燃放。
-/

/- 行政决定和许可。重大活动涉及禁放区域或时段时须经市县级政府决定并公布，大型活动须经公安机关许可。 -/
def eventApproval (major restricted large decision published permit : Bool) : Bool := (!(major && restricted) || (decision && published)) && (!large || permit)
theorem eventApprovalRule (d p : Bool) : eventApproval true true true d p false = false := by simp [eventApproval]
example : eventApproval true true true true true true = true := by decide
example : eventApproval true true false true false true = false := by decide

/- 原文
第十五条　在禁止燃放烟花爆竹的区域、场所或者时段，提供庆典、殡仪、宴席等服务的经营者，应当在提供服务前告知服务对象禁止燃放烟花爆竹的相关规定，不得为其提供烟花爆竹燃放服务；对在其服务场所内违法燃放烟花爆竹的行为予以劝阻，不听劝阻的，应当及时向公安机关报告。
-/

/- 经营者义务。禁放范围内须事先告知并不得提供燃放服务，服务场所内违法燃放须劝阻，劝阻无效须及时报告。 -/
def operatorCompliance (restricted notice provides violation dissuaded ignored reported : Bool) : Bool := (!restricted || (notice && !provides)) && (!violation || (dissuaded && (!ignored || reported)))
theorem operatorComplianceRule (r : Bool) : operatorCompliance true true false true true true r = r := by simp [operatorCompliance]
example : operatorCompliance true true false true true false false = true := by decide
example : operatorCompliance true true false true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市烟花爆竹燃放管理条例»
