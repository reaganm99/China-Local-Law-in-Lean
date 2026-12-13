import Std

/- 《松原市文明行为促进条例》
松原市人民代表大会常务委员会 · 索引公布日 2021-12-01，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
-/

namespace LocalLaw.«吉林省».«松原市».«松原市文明行为促进条例»

/- 原文
第十条　公民应当文明出行，遵守下列行为规范：
（一）驾驶机动车应当按照规定使用灯光、喇叭，借道通行或者变更车道应当按照规定让行；
（二）驾驶机动车行经人行横道应当减速行驶，遇行人正在通过人行横道时应当停车让行；
（三）驾驶机动车应当主动让行执行紧急任务的警车、消防车、救护车、工程救险车；
（四）驾驶非机动车应当遵守有关交通安全的规定，按照交通信号灯指示通行，不逆向行驶、抢道行驶；
（五）车辆应当按照规定有序停放，不占用消防、医疗急救等通道及其他车辆通行通道；
（六）乘坐公共交通工具，有序上下，主动为老幼病残及孕妇、怀抱婴儿的乘客让座，不抢座、占座，不影响驾驶员安全驾驶；
（七）乘坐城市轨道交通工具，不携带有严重异味、刺激性气味的物品，不在车内进食（婴儿、病人除外）；
（八）不从机动车内向外抛撒物品；
（九）行人通过路口或者横过道路，应当走人行横道或者过街设施，通过有交通信号灯的人行横道按照信号灯指示通行，遇机动车礼让时安全、快速通过，不跨越道路隔离设施；
（十）其他文明出行的行为。
-/

/- 第二项人行横道停车让行。驾驶机动车行经人行横道且有行人正在通过时，应当停车让行。 -/
def Art10MustStopAndYield (atCrosswalk pedestrianCrossing : Bool) : Bool :=
  atCrosswalk && pedestrianCrossing

theorem Art10StopForCrossingPedestrian (atCrosswalk pedestrianCrossing : Bool)
    (ha : atCrosswalk = true) (hp : pedestrianCrossing = true) :
    Art10MustStopAndYield atCrosswalk pedestrianCrossing = true := by
  simp [Art10MustStopAndYield, ha, hp]

example : Art10MustStopAndYield true true = true := by decide
example : Art10MustStopAndYield true false = false := by decide

/- 原文
第十六条　鼓励公民无偿献血、依法捐献造血干细胞或者人体器官（组织）、遗体。
无偿献血者及其配偶、直系亲属临床用血依法享有优惠待遇。
-/

/- 第二款临床用血优惠的身份范围。无偿献血者的配偶属于本款所列依法享受优惠的人员。 -/
def Art16WithinListedScope (donor spouse linealRelative : Bool) : Bool :=
  donor || spouse || linealRelative

theorem Art16SpouseWithinListedScope (donor linealRelative : Bool) :
    Art16WithinListedScope donor true linealRelative = true := by
  simp [Art16WithinListedScope]

example : Art16WithinListedScope false true false = true := by decide
example : Art16WithinListedScope false false false = false := by decide

/- 原文
第二十三条　市、县（市、区）人民政府有关部门应当按照职责做好下列文明行为促进工作：
（一）文化广电和旅游部门应当加强公共文化服务，弘扬中华优秀传统文化和地域民俗文化，规范旅游经营者、旅游从业人员的经营服务行为，加强文明旅游宣传；
（二）教育部门应当将文明行为教育及城市历史、城市文化知识纳入教育、教学内容，加强师德师风建设，提升师生文明素养；
（三）公安机关交通管理部门应当加强道路交通管理和文明出行宣传，有效制止交通不文明行为；
（四）交通运输部门应当加强对公共汽车、出租车等客运经营单位的监督管理，提高从业人员职业道德和文明素质，提升文明服务水平；
（五）民政部门应当加强志愿服务指导，推进婚俗和殡葬改革，倡导文明新风；
（六）农业农村部门应当组织推进农村移风易俗，推动文明乡风、淳朴民风、良好家风建设，提升农民精神风貌，提高乡村社会文明程度；
（七）城市管理、住房与城乡建设、生态环境、自然资源等部门，应当对损害市政基础设施、市容环境、生态环境、城乡绿化等不文明行为加强监管，及时有效制止；
（八）卫生健康部门应当加强文明行医、文明就医宣传，加强医务人员职业道德建设，改善医疗服务，维护公平有序就医环境；
（九）政务服务和数字化建设部门应当加强诚信宣传，引导公民诚实守信，推进全社会诚信建设；
（十）市场监管部门应当规范和维护市场秩序，营造重诺守约、公平竞争、文明经营的市场环境；
（十一）互联网信息管理部门应当完善互联网信息管理和监督机制，加强对网络不文明行为的监测，推动网络文明建设。
-/

/- 第二项教育教学职责。教育部门应将文明行为教育、城市历史和城市文化知识纳入教育教学内容。 -/
def Art23RequiredTopicsIncluded (civilConduct localHistory localCulture : Bool) : Bool :=
  civilConduct && localHistory && localCulture

theorem Art23AllThreeTopicsRequired (civilConduct localHistory localCulture : Bool)
    (h : Art23RequiredTopicsIncluded civilConduct localHistory localCulture = true) :
    civilConduct = true ∧ localHistory = true ∧ localCulture = true := by
  cases civilConduct <;> cases localHistory <;> cases localCulture <;>
    simp_all [Art23RequiredTopicsIncluded]

example : Art23RequiredTopicsIncluded true true true = true := by decide
example : Art23RequiredTopicsIncluded true true false = false := by decide

/- 原文
第三十一条　不文明行为实施人对劝阻者进行侮辱、威胁、推搡或者阻碍执法人员依法执行职务的，由公安机关依法处理。
-/

/- 公安机关依法处理的触发条件。不文明行为实施人阻碍执法人员依法执行职务的，由公安机关依法处理。 -/
def Art31PublicSecurityHandles (uncivilActor mistreatsPersuader obstructsLawfulDuty : Bool) : Bool :=
  uncivilActor && (mistreatsPersuader || obstructsLawfulDuty)

theorem Art31ObstructionTriggersHandling (mistreatsPersuader : Bool) :
    Art31PublicSecurityHandles true mistreatsPersuader true = true := by
  simp [Art31PublicSecurityHandles]

example : Art31PublicSecurityHandles true false true = true := by decide
example : Art31PublicSecurityHandles true false false = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市文明行为促进条例»
