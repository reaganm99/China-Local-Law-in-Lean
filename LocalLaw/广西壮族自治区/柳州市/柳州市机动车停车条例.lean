import Std

/- 《柳州市机动车停车条例》
柳州市人民代表大会 · 索引公布日 2022-05-26，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市机动车停车条例»

/- 原文
第三条　本条例所称机动车停车场，是指供机动车停放的场所，包括公共停车场、专用停车场和道路停车泊位，不包括公交车、客运车、货运车等专业运输车辆的停车场。
公共停车场，是指在城市道路外，为社会公众提供停车服务的场所，包括独立建设的公共停车场和建设工程配建的作为公共服务设施的公共停车场。
专用停车场，是指在城市道路外，为特定对象提供停车服务的场所，包括住宅小区、机关、企事业单位停车场等。
道路停车泊位，是指在城市道路上依法设置的供机动车临时停放的场所，包括车行道停车泊位和人行道停车泊位。
-/

/- 停车场范围。停车设施按三类判断，并排除专业运输车辆停车场。 -/
def coveredParking (publicLot dedicatedLot roadSpace professionalTransport : Bool) : Bool := (publicLot || dedicatedLot || roadSpace) && !professionalTransport
theorem coveredParkingRule (publicLot dedicatedLot roadSpace professionalTransport : Bool) (h₁ : roadSpace = true) (h₂ : professionalTransport = false) :
    coveredParking publicLot dedicatedLot roadSpace professionalTransport = true := by simp [coveredParking, *]
example : coveredParking false false true false = true := by decide
example : coveredParking true false false true = false := by decide

/- 原文
第十条　市、县自然资源和规划主管部门应当会同发展改革、公安机关交通管理、住房和城乡建设等主管部门根据国土空间规划、城市综合交通体系规划及交通需求状况，编制机动车停车场专项规划，报本级人民政府批准后，纳入控制性详细规划。
机动车停车场专项规划应当统筹地上地下空间，合理布局停车场、新能源汽车充电设施，并将停车场与城市交通枢纽、城市交通换乘站等公共建筑或者场所衔接。
-/

/- 停车专项规划。刻画编制停车专项规划后、经本级政府批准再纳入控制性详细规划的条件。 -/
def parkingPlanInclusion (compiled governmentApproved : Bool) : Bool := compiled && governmentApproved
theorem parkingPlanInclusionRule (compiled governmentApproved : Bool) (h₁ : compiled = true) (h₂ : governmentApproved = true) :
    parkingPlanInclusion compiled governmentApproved = true := by simp [parkingPlanInclusion, *]
example : parkingPlanInclusion true true = true := by decide
example : parkingPlanInclusion true false = false := by decide

/- 原文
第十一条　市、县自然资源和规划主管部门应当征求发展改革、公安机关交通管理、住房和城乡建设、人民防空等主管部门以及社会各界意见，综合人口规模和密度、土地开发强度、机动车保有量、道路交通承载能力和公共交通服务水平等相关因素，科学合理确定建筑物停车场配建标准，报本级人民政府批准后向社会公布并实施。
建筑物停车场配建标准应当定期评估，并根据评估结果进行调整。
-/

/- 停车配建标准。刻画配建标准报同级政府批准后公布实施的环节。 -/
def parkingStandardsPublication (standardDetermined approvedByGovernment : Bool) : Bool := standardDetermined && approvedByGovernment
theorem parkingStandardsPublicationRule (standardDetermined approvedByGovernment : Bool) (h₁ : standardDetermined = true) (h₂ : approvedByGovernment = true) :
    parkingStandardsPublication standardDetermined approvedByGovernment = true := by simp [parkingStandardsPublication, *]
example : parkingStandardsPublication true true = true := by decide
example : parkingStandardsPublication true false = false := by decide

/- 原文
第十七条　停车矛盾突出的住宅小区、夜市等周边道路具备时段性停车条件的，公安机关交通管理部门可以会同城市管理综合执法、住房和城乡建设等主管部门划定时段性道路停车泊位，设置警示标志，规定停放时间，禁止机动车超时停放。
-/

/- 时段性道路泊位。刻画停车矛盾突出且邻近道路具备时段停车条件时可划定。 -/
def timedSpacesPossible (parkingConflict suitableNearbyRoad : Bool) : Bool := parkingConflict && suitableNearbyRoad
theorem timedSpacesPossibleRule (parkingConflict suitableNearbyRoad : Bool) (h₁ : parkingConflict = true) (h₂ : suitableNearbyRoad = true) :
    timedSpacesPossible parkingConflict suitableNearbyRoad = true := by simp [timedSpacesPossible, *]
example : timedSpacesPossible true true = true := by decide
example : timedSpacesPossible true false = false := by decide

/- 原文
第二十一条　医院、国家机关等停车泊位不足的单位，应当充分挖掘停车资源，合理安排专用停车泊位与公共停车泊位的使用，为办事群众提供一定比例的停车泊位。
-/

/- 办事群众泊位。抽象第21条所指泊位不足单位及其向办事群众提供一定比例泊位的要求。 -/
def visitorParkingDuty (coveredUnit shortage : Bool) : Bool := coveredUnit && shortage
theorem visitorParkingDutyRule (coveredUnit shortage : Bool) (h₁ : coveredUnit = true) (h₂ : shortage = true) :
    visitorParkingDuty coveredUnit shortage = true := by simp [visitorParkingDuty, *]
example : visitorParkingDuty true true = true := by decide
example : visitorParkingDuty true false = false := by decide

/- 原文
第二十四条　新建、改建、扩建城市交通枢纽、交通换乘场站、大中型商场、农贸市场、学校、医院及其他客流集中的公共场所，应当在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用。
在不影响道路交通安全、畅通的情况下，公安机关交通管理部门可以会同城市管理综合执法、住房和城乡建设等主管部门或者城市道路产权单位在客流集中的公共场所周边道路设置临时停靠上下乘客专用车位，并明示临时停靠时长。
-/

/- 项目用地内落客区。刻画所列或其他客流集中公共场所新建改建扩建时的用地内落客区义务。 -/
def dropOffDuty (coveredVenue newBuild renovation expansion : Bool) : Bool := coveredVenue && (newBuild || renovation || expansion)
theorem dropOffDutyRule (coveredVenue newBuild renovation expansion : Bool) (h₁ : coveredVenue = true) (h₂ : expansion = true) :
    dropOffDuty coveredVenue newBuild renovation expansion = true := by simp [dropOffDuty, *]
example : dropOffDuty true false false true = true := by decide
example : dropOffDuty true false false false = false := by decide

/- 原文
第三十三条　违反本条例第二十九条规定的，由公安机关交通管理部门、城市管理综合执法部门根据各自权限按照下列规定处理：
（一）违反第一项规定，在道路停车泊位未按照规定的停放方向、时段、准停车型停放车辆的，责令改正；驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百五十元罚款；
（二）违反第二项规定，占用道路上的新能源汽车专用泊位停放非新能源汽车或者不充电的新能源汽车占用配备有充电设备泊位停放的，责令改正；驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百五十元罚款；
（三）违反第五项规定，在同一免费道路停车泊位上车辆持续停放时间超过四十八小时的，处一百五十元罚款。
-/

/- 停车违法处理。前两项均责令改正，驾驶人不在现场或在场拒绝立即改正时罚一百五十元；同一免费泊位连续超过四十八小时也罚一百五十元。 -/
def firstTwoParkingCases (violation driverPresent refusesImmediateCorrection : Bool) : Bool × Nat :=
  (violation, if violation && (!driverPresent || refusesImmediateCorrection) then 150 else 0)
def prolongedParkingFine (sameFreeRoadSpace : Bool) (continuousHours : Nat) : Nat :=
  if sameFreeRoadSpace && decide (48 < continuousHours) then 150 else 0
theorem exactly48NoFine : prolongedParkingFine true 48 = 0 := by decide
example : prolongedParkingFine true 49 = 150 := by decide
example : firstTwoParkingCases true false false = (true, 150) := by decide
example : firstTwoParkingCases true true false = (true, 0) := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市机动车停车条例»
