import Std

/- 《菏泽市地下管线管理条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2023-12-02，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市地下管线管理条例»

/- 原文
第三条　本条例所称地下管线，是指建设于地下的供水、排水（含雨水、污水）、中水、燃气、热力、电力、通信、照明、广播电视、交通信号、公共视频监控、工业等管线及其附属设施，以及用于集中敷设上述管线的地下综合管廊、管沟及其相关设施。
-/

/- 地下供排水管线的范围。建于地下的供水、排水管线纳入定义，其他管线及附属设施不在本模型范围内。 -/
def a3Rule (belowGround waterSupply drainage : Bool) : Bool := belowGround && (waterSupply || drainage)

theorem undergroundDrainageIncluded : a3Rule true false true = true := by decide
example : a3Rule true false true = true := by decide
example : a3Rule false false true = false := by decide

/- 原文
第八条　鼓励、支持开展地下管线科技研发和创新，鼓励在地下管线规划建设、运行维护和应急防灾等工作中广泛应用智能化监测技术。推广使用新材料、新工艺、新设备，提高地下管线的规划、建设和管理水平。
-/

/- 科技研发创新及智能化监测。对科技研发创新给予鼓励、支持，并鼓励在相关工作中应用智能化监测。 -/
def a8Rule (research monitoring : Bool) : Bool := research && monitoring

theorem researchAndMonitoringEncouraged : a8Rule true true = true := by decide
example : a8Rule true true = true := by decide
example : a8Rule true false = false := by decide

/- 原文
第二十七条　因地下管线发生故障需要紧急抢修的，地下管线权属单位可以先行破路抢修，做好记录，并同时向城市道路行政主管部门、公安交通管理部门和其他相关管理部门报告，按照规定补办批准手续。
-/

/- 紧急抢修的记录、报告和补办程序。紧急抢修先行破路后，其程序包括记录、同时向相关各部门报告和按规定补办批准手续。 -/
def a27Rule (recorded reported approvalCompleted : Bool) : Bool := recorded && reported && approvalCompleted

theorem emergencyRepairRequiresFollowUpApproval : a27Rule true true false = false := by decide
example : a27Rule true true false = false := by decide
example : a27Rule true true true = true := by decide

/- 原文
第三十条　在地下管线保护范围内，禁止下列行为：
（一）擅自占压地下管线或者占压地下管线进行建设；
（二）损坏、擅自占用、非法挪移、非法拆除地下管线；
（三）损坏、擅自移动、覆盖、涂改、拆除地下管线安全标识；
（四）擅自在地下管线上方进行爆破、挖掘、取土等作业；
（五）堆放易燃、易爆危险物品，倾倒、排放腐蚀性物质或者其他危险化学品；
（六）种植危及地下管线安全的深根植物；
（七）法律、法规规定的其他禁止行为。
单位和个人有权制止和举报危害地下管线安全的行为。
-/

/- 占压行为与制止举报权。擅自占压地下管线、占压地下管线进行建设属于第一项所列禁止行为；对危害地下管线安全的行为享有制止举报权。 -/
def a30Rule (protectedArea unauthorizedOccupation constructionOverPipeline : Bool) : Bool := protectedArea && (unauthorizedOccupation || constructionOverPipeline)

theorem constructionOverPipelineProhibited : a30Rule true false true = true := by decide
example : a30Rule true false true = true := by decide
example : a30Rule false false true = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市地下管线管理条例»
