import Std

/- 《许昌市电动车停放充电消防安全规定》
许昌市人民代表大会常务委员会 · 索引公布日 2026-08-17，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市电动车停放充电消防安全规定»

/- 原文
第二条　本市行政区域内电动车停放、充电消防安全及其监督管理，适用本规定。
本规定所称电动车，是指以车载蓄电池为能源，实现电助力或者电驱动的电动自行车、电动摩托车（含电动两轮摩托车和电动三轮摩托车）、低速电动四轮车等，电动汽车和用于工程专项作业的电动车辆除外。
本规定所称电动车停放充电场所，是指在住宅小区、公共建筑、游园广场、商业街区、旅游景区、产业园区、集镇村庄、机关团体、企业事业单位等内部或者周边公共区域按照有关规划和标准设置的，用于电动车停放、充电的公共场所。
本规定未作规定的，适用有关法律、法规的规定。
-/

/- 所列车种使用车载蓄电池助力或驱动，电动汽车和工程专项作业车辆除外。所列车种使用车载蓄电池助力或驱动，电动汽车和工程专项作业车辆除外 -/
def coveredVehicle (batteryAssistOrDrive coveredCategory electricCar engineeringVehicle : Bool) : Bool := batteryAssistOrDrive && coveredCategory && !electricCar && !engineeringVehicle

theorem coveredVehicleApplies : coveredVehicle true true false false = true := by decide

example : coveredVehicle true true false false = true := by decide
example : coveredVehicle true true true false = false := by decide

/- 原文
第五条　电动车所有人、使用人是电动车停放、充电消防安全的第一责任人，应当提高电动车规范停放、安全充电的意识，落实消防安全主体责任，自觉遵守相关法律、法规。
住宅小区电动车停放、充电消防安全，由物业服务人负责管理；无物业服务人的，由乡镇人民政府、街道办事处和村（居）民委员会组织业主委员会或者业主、物业使用人签订防火协议，确定消防安全管理责任人，按照规定和约定履行消防安全管理责任。
公共建筑、游园广场、商业街区、旅游景区、产业园区、集镇村庄、机关团体、企业事业单位等公共场所电动车停放、充电消防安全，由场所的相关管理责任人负责管理。
-/

/- 有物业服务人的住宅小区电动车停放充电消防安全由其管理。有物业服务人的住宅小区电动车停放充电消防安全由其管理 -/
def propertyProviderManages (residentialCommunity hasProvider : Bool) : Bool := residentialCommunity && hasProvider

theorem propertyProviderManagesApplies : propertyProviderManages true true = true := by decide

example : propertyProviderManages true true = true := by decide
example : propertyProviderManages true false = false := by decide

/- 原文
第十一条　推广设置安全便捷的智能充电设施、共享换电设施、无线充电设施等，逐步实行电动车及其蓄电池、充电器信息可查询、安全可追溯的赋码管理，减少电动车充电安全隐患。
推广应用电梯智能阻止系统、具有火焰识别报警功能的视频监控系统等技防措施，防止电动车及其蓄电池进楼入户充电，及时控制和处置初期火灾。
-/

/- 逐步对电动车、蓄电池、充电器实行可查询可追溯赋码管理。逐步对电动车、蓄电池、充电器实行可查询可追溯赋码管理 -/
def codingTarget (vehicle battery charger : Bool) : Bool := vehicle || battery || charger

theorem codingTargetApplies : codingTarget false false true = true := by decide

example : codingTarget false false true = true := by decide
example : codingTarget false false false = false := by decide

end LocalLaw.«河南省».«许昌市».«许昌市电动车停放充电消防安全规定»
