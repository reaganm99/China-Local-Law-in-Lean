import Std

/- 《德阳市大气污染防治条例》
德阳市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
-/

namespace LocalLaw.«四川省».«德阳市».«德阳市大气污染防治条例»

/- 原文
第十二条　经济和信息化、公安、自然资源、生态环境、住房城乡建设、城市管理、交通运输、水利等部门在各自职责范围内对扬尘污染防治实施监督管理，具体办法由市人民政府组织制定。
-/

/- 扬尘防治监督管理的部门分工。所列部门在各自职责范围内实施监督管理，具体办法由市人民政府组织制定。 -/
def dustOversight (listedDepartment withinRemit : Bool) : Bool :=
  listedDepartment && withinRemit

theorem dustOversight_iff (listedDepartment withinRemit : Bool) :
    dustOversight listedDepartment withinRemit = true ↔ listedDepartment = true ∧ withinRemit = true := by
  simp [dustOversight, Bool.and_eq_true]

example : dustOversight true true = true := by decide
example : dustOversight true false = false := by decide

/- 原文
第二十条　机动车应当按照规定进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理登记。
-/

/- 排放检验不合格的机动车登记。机动车应按规定进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理登记。 -/
def refuseVehicleRegistration (motorVehicle failedInspection : Bool) : Bool :=
  motorVehicle && failedInspection

theorem refuseVehicleRegistration_iff (motorVehicle failedInspection : Bool) :
    refuseVehicleRegistration motorVehicle failedInspection = true ↔ motorVehicle = true ∧ failedInspection = true := by
  simp [refuseVehicleRegistration, Bool.and_eq_true]

example : refuseVehicleRegistration true true = true := by decide
example : refuseVehicleRegistration true false = false := by decide

/- 原文
第三十四条　鼓励对秸秆、落叶等进行肥料化、饲料化、能源化、工业原料化、食用菌基料化等综合利用，推广先进适用技术，建设收储运体系，加大对秸秆还田、收集一体化农业机械的财政补贴力度。
任何单位和个人不得在市、县（市、区）人民政府禁止的区域或者时段内燃放烟花爆竹、露天烧烤食品；禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
禁止在城区范围、人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等产生有毒有害烟尘和恶臭的物质。
-/

/- 政府禁止区域或时段的露天食品烧烤。任何单位和个人不得在市、县（市、区）人民政府禁止的区域或者时段内露天烧烤食品。 -/
def outdoorFoodBarbecueProhibited (outdoorFoodBarbecue inProhibitedArea inProhibitedPeriod : Bool) : Bool :=
  outdoorFoodBarbecue && (inProhibitedArea || inProhibitedPeriod)

theorem outdoorFoodBarbecueProhibited_iff (outdoorFoodBarbecue inProhibitedArea inProhibitedPeriod : Bool) :
    outdoorFoodBarbecueProhibited outdoorFoodBarbecue inProhibitedArea inProhibitedPeriod = true ↔ outdoorFoodBarbecue = true ∧ (inProhibitedArea = true ∨ inProhibitedPeriod = true) := by
  simp [outdoorFoodBarbecueProhibited, Bool.and_eq_true, Bool.or_eq_true]

example : outdoorFoodBarbecueProhibited true true true = true := by decide
example : outdoorFoodBarbecueProhibited false true true = false := by decide

/- 原文
第三十八条　市和区（市、县）人民政府应当依据重污染天气的预警等级及时启动应急预案，按照预警级别可以采取下列应急措施：
（一）责令有关企业停产或者限产；
（二）限制部分机动车行驶；
（三）禁止燃放烟花爆竹；
（四）停止工地土石方作业、建筑物拆除施工；
（五）停止露天烧烤；
（六）停止幼儿园和学校组织的户外活动或者教学活动，停止养老院、福利院组织的户外活动；
（七）停止组织露天体育比赛活动以及其他露天举办的群体性活动；
（八）组织开展人工影响天气作业等应急措施；
（九）增加城市道路机械化清扫和冲洗频次；
（十）停止使用施工现场部分非道路移动机械；
（十一）停止在房屋建设、房屋修缮、大型商业建筑装修、防水作业、外立面改造作业和道路画线、道路沥青铺设、管道以及栏杆喷涂作业中使用有机溶剂；
（十二）停止在汽车维修喷涂作业中使用有机溶剂；
（十三）法律法规规定的其他应急措施。
-/

/- 重污染天气应急预案启动。市和区（市、县）人民政府应当依据重污染天气的预警等级及时启动应急预案。 -/
def activateWeatherResponse (coveredGovernment heavyPollutionAlertLevelSet : Bool) : Bool :=
  coveredGovernment && heavyPollutionAlertLevelSet

theorem activateWeatherResponse_iff (coveredGovernment heavyPollutionAlertLevelSet : Bool) :
    activateWeatherResponse coveredGovernment heavyPollutionAlertLevelSet = true ↔ coveredGovernment = true ∧ heavyPollutionAlertLevelSet = true := by
  simp [activateWeatherResponse, Bool.and_eq_true]

example : activateWeatherResponse true true = true := by decide
example : activateWeatherResponse true false = false := by decide

/- 原文
第四十条　本市应当与成都市、眉山市、资阳市建立下列大气污染联合防治制度机制：
（一）联席会议制度。定期召开联席会议，落实国家以及四川省大气污染联防联控要求，共同执行会议决定，协调推进区域内大气污染防治相关重点工作；
（二）大气环境监测机制。完善区域大气环境综合观测网，构建区域大气监测多源大数据综合诊断分析系统以及技术方法体系；
（三）联合执法工作机制。在秸秆焚烧等领域以及夏季臭氧防控、冬季污染防治攻坚重点时段，开展跨区域联合巡查执法；
（四）重污染天气联合应对机制。在重污染天气时段以及国家举办重大活动期间，同步实施污染物减排措施；
（五）大气污染防治资源共享机制。
加强科研合作与技术培训，组织开展联合调研和科研工作，推动大气污染防治技术成果共享。
-/

/- 德阳与成都、眉山、资阳的重污染天气联合应对。在重污染天气时段以及国家举办重大活动期间，四市同步实施污染物减排措施。 -/
def coordinateEmissionReduction (underFourCityMechanism heavyPollutionPeriod nationalMajorEvent : Bool) : Bool :=
  underFourCityMechanism && (heavyPollutionPeriod || nationalMajorEvent)

theorem coordinateEmissionReduction_iff (underFourCityMechanism heavyPollutionPeriod nationalMajorEvent : Bool) :
    coordinateEmissionReduction underFourCityMechanism heavyPollutionPeriod nationalMajorEvent = true ↔ underFourCityMechanism = true ∧ (heavyPollutionPeriod = true ∨ nationalMajorEvent = true) := by
  simp [coordinateEmissionReduction, Bool.and_eq_true, Bool.or_eq_true]

example : coordinateEmissionReduction true true true = true := by decide
example : coordinateEmissionReduction false true true = false := by decide

end LocalLaw.«四川省».«德阳市».«德阳市大气污染防治条例»
