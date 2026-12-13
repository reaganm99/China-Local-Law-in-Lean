import Std

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
咸阳市人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市中小学校幼儿园周边交通安全治理规定»

/- 原文
第十一条　住建、交通等部门新建、改建、扩建校园周边道路时，应当充分考虑学生上学、放学交通安全，留足学校与道路之间的安全空间和距离，同步规划、设计、建设校园周边交通安全设施，并在建成验收后，按照有关规定移交公安机关交通管理部门进行管理。
-/

/- 校园周边道路建设移交。校园周边道路新建、改建、扩建并建成验收后适用规定的移交要求。 -/
def roadHandoverRequired (nearCampus newRoad reconstruction expansion accepted : Bool) : Bool :=
  nearCampus && (newRoad || reconstruction || expansion) && accepted

theorem roadHandoverRequiredWhenTriggered (nearCampus newRoad reconstruction expansion accepted : Bool) (h : nearCampus = true) (hn : newRoad = true) (ha : accepted = true) :
    roadHandoverRequired nearCampus newRoad reconstruction expansion accepted = true := by
  simp [roadHandoverRequired, *]

example : roadHandoverRequired true false true false true = true := by decide
example : roadHandoverRequired true true false false false = false := by decide

/- 原文
第十二条　公安、住建和交通部门应当按照国家标准设置以下交通安全设施：
（一）进入校园周边道路和离开校园周边道路处，应当设置限制速度和解除限制速度标志、学校区域辅助标志、注意儿童标志、禁止鸣笛标志，根据实际交通需要，可设置减速丘、减速震荡标线和禁止掉头标志；
（二）禁止停车路段应当设置禁止停车标志或限时长停车标志及标线，设置了校车专用停车位的，应当设置校车专用停车位标志及标线；
（三）根据实际交通需求，在具备条件的校园周边道路设置人行设施、分隔设施、停车设施（包括非机动车临时停放点）、监控设施等，鼓励有条件的新建、改建学校建设地下停车接送系统；
（四）校园出入口50米范围内无立体过街设施的应当施划人行横道线、停止线和人行横道预告标识线，可设置人行横道信号灯；
（五）校园出入口应当施划网状线，校园周边道路交叉路口应当设置交通信号灯。
-/

/- 校园出入口附近过街标线。校园出入口50米范围内无立体过街设施时要求施划三类标线。 -/
def crossingMarkingsRequired (distanceM : Nat) (gradeSeparatedCrossing : Bool) : Bool :=
  decide (distanceM ≤ 50) && !gradeSeparatedCrossing

theorem crossingMarkingsRequiredWhenTriggered (distanceM : Nat) (gradeSeparatedCrossing : Bool) (h : distanceM ≤ 50) (hg : gradeSeparatedCrossing = false) :
    crossingMarkingsRequired distanceM gradeSeparatedCrossing = true := by
  simp [crossingMarkingsRequired, *]

example : crossingMarkingsRequired 50 false = true := by decide
example : crossingMarkingsRequired 51 false = false := by decide

/- 原文
第十三条　住建和交通部门应当在校园周边路段设置路灯等照明设施，受条件限制的农村地区校园周边路段无法设置路灯的，应当由路段管理单位在校园出入口设置反光或者发光交通设施。
-/

/- 农村校园出入口替代设施。农村校园周边路段因条件限制无法设置路灯时，路段管理单位须在出入口设置反光或发光设施。 -/
def entranceFacilityRequired (rural nearCampus unableToInstallStreetlights : Bool) : Bool :=
  rural && nearCampus && unableToInstallStreetlights

theorem entranceFacilityRequiredWhenTriggered (rural nearCampus unableToInstallStreetlights : Bool) (h : rural = true) (hn : nearCampus = true) (hu : unableToInstallStreetlights = true) :
    entranceFacilityRequired rural nearCampus unableToInstallStreetlights = true := by
  simp [entranceFacilityRequired, *]

example : entranceFacilityRequired true true true = true := by decide
example : entranceFacilityRequired true true false = false := by decide

/- 原文
第二十二条　教育部门可与人民法院、人民检察院、公安、司法行政等部门以及高等院校协商，选聘优秀的法律工作者担任校园的兼职法治副校长或者法治辅导员，协助校园定期开展交通安全宣传教育、检查落实交通安全制度等。
-/

/- 教育部门选聘兼职法治人员。模型检验教育部门经协商选聘优秀法律工作者担任兼职法治副校长或法治辅导员的条件。 -/
def legalWorkerSelection (educationDepartment consulted qualifiedWorker deputyPrincipal counselor : Bool) : Bool :=
  educationDepartment && consulted && qualifiedWorker && (deputyPrincipal || counselor)

theorem legalWorkerSelectionWhenTriggered (educationDepartment consulted qualifiedWorker deputyPrincipal counselor : Bool) (h : educationDepartment = true) (hc : consulted = true) (hq : qualifiedWorker = true) (hd : deputyPrincipal = true) :
    legalWorkerSelection educationDepartment consulted qualifiedWorker deputyPrincipal counselor = true := by
  simp [legalWorkerSelection, *]

example : legalWorkerSelection true true true false true = true := by decide
example : legalWorkerSelection true false true true false = false := by decide

/- 原文
第二十三条　市、县（市、区）人民政府、各相关部门及校园所在地镇政府（街道办事处）应当建立与校园联动的涉学生交通安全突发事件应急处置机制，定期组织开展突发交通事件应急预案演练，应急管理部门应当加强对各相关部门和校园应急工作的指导及预案的衔接。
-/

/- 校园交通安全应急演练。列明的政府及部门应就涉及学生交通安全的突发事件定期组织应急预案演练。 -/
def trafficEmergencyDrillDuty (listedAuthority studentTrafficEmergency : Bool) : Bool :=
  listedAuthority && studentTrafficEmergency

theorem trafficEmergencyDrillDutyWhenTriggered (listedAuthority studentTrafficEmergency : Bool) (h : listedAuthority = true) (hs : studentTrafficEmergency = true) :
    trafficEmergencyDrillDuty listedAuthority studentTrafficEmergency = true := by
  simp [trafficEmergencyDrillDuty, *]

example : trafficEmergencyDrillDuty true true = true := by decide
example : trafficEmergencyDrillDuty false true = false := by decide

end LocalLaw.«陕西省».«咸阳市».«咸阳市中小学校幼儿园周边交通安全治理规定»
