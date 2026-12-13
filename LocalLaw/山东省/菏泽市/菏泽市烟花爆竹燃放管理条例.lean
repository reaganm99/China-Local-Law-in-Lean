import Std

/- 《菏泽市烟花爆竹燃放管理条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2019-10-17，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市烟花爆竹燃放管理条例»

/- 原文
第一条　为了保障公共安全和公民人身、财产安全，改善大气环境质量，控制噪声污染，推进文明城市建设，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的环境治理。改善大气环境质量和控制噪声污染均属于条例所列环境治理目的。 -/
def a1Rule (airQuality noiseControl : Bool) : Bool := airQuality && noiseControl

theorem airAndNoiseGoals : a1Rule true true = true := by decide
example : a1Rule true true = true := by decide
example : a1Rule true false = false := by decide

/- 原文
第六条　本市下列区域禁止燃放烟花爆竹：
（一）菏泽市城区昆明路以东，上海路以西，北外环以南，南外环以北区域；
（二）定陶区、曹县、成武县、单县、巨野县、郓城县、鄄城县、东明县的城区范围内的区域。具体区域由县区人民政府划定并公布。
-/

/- 第二项具体区域的行政公布。县区人民政府划定具体区域并公布。 -/
def a6Rule (delimited announced : Bool) : Bool := delimited && announced

theorem designationAloneInsufficient : a6Rule true false = false := by decide
example : a6Rule true false = false := by decide
example : a6Rule true true = true := by decide

/- 原文
第七条　本条例第六条规定区域之外的下列场所，禁止燃放烟花爆竹：
（一）机关办公场所；
（二）文物保护单位；
（三）车站、码头、飞机场等交通枢纽，高速公路、立交桥、轨道交通设施以及铁路线路安全保护区；
（四）化工园区、加油（气）站、液化气供应站（点）、油库等易燃易爆物品生产、储存单位安全保护范围；
（五）军事设施保护区，人防工程，输变电、通讯、燃油、燃气等设施安全保护区；
（六）学校、幼儿园、福利院、医疗机构、科研机构、养老机构、烈士陵园；
（七）山林、草原、湿地、苗圃、防护林、公共绿地等重点防火区；
（八）饮用水水源保护区、大中型水库管理区以及灌溉渠道、泵站等重要农田水利工程管理范围；
（九）商场、集贸市场、旅游景区、风景名胜区、公园、室内公共娱乐场所、公共文化场所、宗教活动场所等人员密集场所；
（十）停车场、桥梁、仓库；
（十一）高层建筑物、地下建筑物、在建高层建筑物施工现场；
（十二）市、县区人民政府划定并公布的其他场所。
市、县区人民政府应当在前款规定的场所，组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。
-/

/- 第二款的行政工作。市、县区人民政府在前款场所组织设置统一警示标识并做好安全提示和防范。 -/
def a7Rule (signs notice prevention : Bool) : Bool := signs && notice && prevention

theorem signWarningAndPrevention : a7Rule true true true = true := by decide
example : a7Rule true true true = true := by decide
example : a7Rule true false true = false := by decide

/- 原文
第八条　下列时间内，本市行政区域内禁止燃放烟花爆竹、举办焰火晚会以及其他大型焰火燃放活动:
（一）市人民政府发布的重污染天气预警期间；
（二）中考、高考期间；
（三）市、县区人民政府依法发布的其他禁止燃放烟花爆竹时间。
有关部门、新闻媒体在重污染天气预警和中考、高考期间发布相关信息时，应当提示社会公众禁止燃放烟花爆竹。
-/

/- 发布相关信息时的提示义务。有关部门、新闻媒体在重污染天气预警或中考、高考期间发布相关信息时，应当作出公众提示。 -/
def a8Rule (alert exams releasing : Bool) : Bool := (alert || exams) && releasing

theorem alertInformationRequiresNotice : a8Rule true false true = true := by decide
example : a8Rule true false true = true := by decide
example : a8Rule false true false = false := by decide

/- 原文
第九条　除本条例第六条、第七条、第八条规定之外，市、县区人民政府可以根据需要，划定其他禁止燃放烟花爆竹的区域、场所和时间，并向社会公布。
-/

/- 增设禁限安排的行政公布。市、县区政府可以根据需要划定新增区域、场所和时间，并向社会公布。 -/
def a9Rule (designated published : Bool) : Bool := designated && published

theorem additionalDesignationNeedsPublication : a9Rule true false = false := by decide
example : a9Rule true false = false := by decide
example : a9Rule true true = true := by decide

/- 原文
第十一条　在禁止燃放烟花爆竹的区域、场所和时间，酒店、宾馆以及从事庆典、婚庆、殡仪服务的单位和个人不得违反本条例规定为服务对象提供燃放烟花爆竹的相关服务。
-/

/- 服务提供者的适用范围。本条对指定行业服务提供者在禁放区域、场所或时间为服务对象提供相关服务设定限制。 -/
def a11Rule (covered area venue time service : Bool) : Bool := covered && (area || venue || time) && service

theorem coveredServiceAtRestrictedVenue : a11Rule true false true false true = true := by decide
example : a11Rule true false true false true = true := by decide
example : a11Rule false false true false true = false := by decide

/- 原文
第十二条　申请举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，向公安部门提出申请，经许可后按照焰火燃放安全规程和燃放作业方案进行燃放作业。
-/

/- 主办单位申请的行政程序。主办单位按分级管理规定向公安部门提出申请，并以获得许可为前置程序。 -/
def a12Rule (applied permitted : Bool) : Bool := applied && permitted

theorem applicationRequiresPermission : a12Rule true false = false := by decide
example : a12Rule true false = false := by decide
example : a12Rule true true = true := by decide

/- 原文
第十三条　单位和个人发现有违反本条例禁止行为的，有权向公安部门举报。
公安部门接到举报后应当对相关举报及时查处，将查处结果答复举报人，并对举报人的信息予以保密。
经查证属实的，对举报人给予奖励。举报奖励办法由市人民政府制定并公布。
-/

/- 举报奖励和办法公布。举报经查证属实的给予举报人奖励；奖励办法由市政府制定并公布。模型检查属实举报奖励及办法发布工作是否均已落实。 -/
def a13Rule (verified rewarded published : Bool) : Bool := (!verified || rewarded) && published

theorem verifiedReportRewardAndPublishedRules : a13Rule true true true = true := by decide
example : a13Rule true true true = true := by decide
example : a13Rule true false true = false := by decide

/- 原文
第十八条　违反本条例规定,燃放烟花爆竹构成民事侵权的,依法承担民事责任；构成违反治安管理行为的,依法给予治安管理处罚；构成犯罪的,依法追究刑事责任。
-/

/- 民事侵权责任分支。违反条例的燃放行为构成民事侵权时依法承担民事责任。 -/
def a18Rule (violates tort : Bool) : Bool := violates && tort

theorem civilLiabilityForTort : a18Rule true true = true := by decide
example : a18Rule true true = true := by decide
example : a18Rule true false = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市烟花爆竹燃放管理条例»
