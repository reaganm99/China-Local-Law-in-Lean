import Std

/- 《威海市海洋牧场管理条例》
威海市人民代表大会常务委员会 · 索引公布日 2022-01-22，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
-/

namespace LocalLaw.«山东省».«威海市».«威海市海洋牧场管理条例»

/- 原文
第七条　本市会同胶东经济圈其他四个设区的市加强海洋牧场及相关产业基础研究、技术创新，引进和培养高层次科研团队和人才，合力打造高能级海洋牧场科技创新平台，联合推动海洋牧场科技成果转化，全面提升海洋牧场及相关产业创新能力。
-/

/- 胶东经济圈海洋牧场合作的对象。本市会同胶东经济圈其他四个设区的市开展本条合作。 -/
def marineCooperationPartnerCount (otherCities : Nat) : Prop :=
  otherCities = 4

theorem threePartnerCitiesFallShort : ¬ marineCooperationPartnerCount 3 := by
  unfold marineCooperationPartnerCount
  decide

example : marineCooperationPartnerCount 4 := by unfold marineCooperationPartnerCount; decide
example : ¬ marineCooperationPartnerCount 5 := by unfold marineCooperationPartnerCount; decide

/- 原文
第十四条　在海洋牧场海域内从事生产经营活动时，应当防止环境污染，保护生态环境，并遵守下列规定：
（一）从事养殖的，应当科学确定养殖模式、种类和密度，使用的药物、肥料、饵料应当符合技术规范；
（二）从事捕捞的，应当遵守渔具准入等管理规定；
（三）从事垂钓等休闲活动的，其活动方式应当符合法律规定；
（四）法律、法规规定的其他要求。
-/

/- 捕捞活动的渔具准入义务。在海洋牧场海域内从事捕捞的，遵守渔具准入管理规定。 -/
def ranchGearCompliance (inRanch fishing gearCompliant : Bool) : Prop :=
  inRanch = true → fishing = true → gearCompliant = true

theorem fishingWithinRanchRequiresGearCompliance {g : Bool}
    (compliance : ranchGearCompliance true true g) : g = true :=
  compliance rfl rfl

example : ranchGearCompliance true true true := by intro _ _; rfl
example : ¬ ranchGearCompliance true true false := by intro h; cases h rfl rfl

/- 原文
第十七条　海洋牧场所有人或者经营人应当对海洋牧场的生产经营和平台运营的安全承担主体责任，并遵守下列规定：
（一）遵守安全生产、环境保护等法律、法规，建立健全安全生产管理制度，完善安全生产防护措施；
（二）配备适合的海陆通讯设备，保持通讯畅通；
（三）制定应急救援预案，并定期组织演练；
（四）法律、法规规定的其他要求。
海洋牧场内发生事故或者险情，其所有人或者经营人应当按照应急救援预案的要求，采取应急救援措施，并及时向渔业行政主管部门、海上搜救机构报告。
-/

/- 海洋牧场事故或险情的报告对象。牧场内发生事故或者险情时，所有人或者经营人须及时向渔业行政主管部门和海上搜救机构报告。 -/
def ranchReporting (incident danger fisheriesReported rescueReported : Bool) : Prop :=
  (incident = true ∨ danger = true) → fisheriesReported = true ∧ rescueReported = true

theorem incidentReportingRequiresBothAgencies {f r : Bool}
    (reports : ranchReporting true false f r) : f = true ∧ r = true :=
  reports (Or.inl rfl)

example : ranchReporting false true true true := by intro _; exact ⟨rfl, rfl⟩
example : ¬ ranchReporting false true true false := by
  intro reports
  cases (reports (Or.inr rfl)).2

/- 原文
第二十条　海洋牧场平台所有人或者经营人应当遵守下列规定：
1.  配备符合标准的船舶自动识别终端，正确显示号灯、号型，并保持正常运行；
2.  配备能够熟练掌握救生、消防、通信、避碰等专业技能的人员，且符合最低安全配员要求；
3.  配备与其规模相适应的救生、消防、通信、定位、视频监控以及防漏电、防雷击等安全设施，且保持完好状态；
4.  建立日常维护保养、安全生产培训等制度，制定岗位安全操作规程，完善安全营运档案
，定期排查安全隐患；
5.  配备垃圾分类回收设备设施，及时清理打捞平台周边垃圾；
6.  法律、法规规定的其他要求。
-/

/- 平台垃圾分类回收与周边垃圾清理。平台所有人或者经营人须配备分类回收设备设施，并及时清理打捞平台周边垃圾。 -/
def platformWasteDuty (recycling timelyCleanup : Bool) : Prop :=
  recycling = true ∧ timelyCleanup = true

theorem recyclingEquipmentAloneDoesNotSatisfyWasteDuty : ¬ platformWasteDuty true false := by
  unfold platformWasteDuty
  decide

example : platformWasteDuty true true := by unfold platformWasteDuty; decide
example : ¬ platformWasteDuty false true := by unfold platformWasteDuty; decide

/- 原文
第二十一条　利用海洋牧场平台从事观光、垂钓、餐饮、娱乐、文化、科普等活动，除遵守本条例第二十条规定外，还应当遵守下列规定：
1.  保持人员值守瞭望；
2.  在显著位置悬挂或者张贴安全须知、设置警示标牌；
（三） 建立临时登乘人员登离台账，实际承载人数不得超过核载人数；
（四）法律、法规规定的其他要求。
-/

/- 休闲等活动平台的人员台账与载员上限。适用平台须建立临时登乘人员登离台账，实际承载人数不得超过核载人数。 -/
def platformPassengerCompliance (hasLog : Bool) (actual rated : Nat) : Prop :=
  hasLog = true ∧ actual ≤ rated

theorem passengerCountMayEqualRatedCapacity (rated : Nat) :
    platformPassengerCompliance true rated rated :=
  ⟨rfl, Nat.le_refl rated⟩

example : platformPassengerCompliance true 7 8 := by unfold platformPassengerCompliance; decide
example : ¬ platformPassengerCompliance true 9 8 := by unfold platformPassengerCompliance; decide

/- 原文
第三十一条　本条例中下列用语的含义：
1.  海洋牧场，是指基于海洋生态系统原理，在特定海域，通过建设人工鱼礁、增殖放流、立体养殖等措施，构建或者修复海洋生物繁殖、生长、索饵或者避敌所需的场所，增殖养护渔业资源，改善海域生态环境，实现渔业资源可持续利用的渔业模式。
2.  海洋牧场平台，是指在海洋牧场海域内设置的用于开展海洋牧场环境监测、渔业生产、海上看护、牧渔体验、生态观光、安全救助等活动的设施。
3.  人工鱼礁，是指为修复和优化海洋生态环境，保护和增殖渔业资源，有目的地在自然海域中设置的人工构筑物。
（四）临时登乘人员，是指临时登上海洋牧场平台从事牧渔体验、生态观光等活动的人员。
-/

/- 临时登乘人员的定义。临时登上海洋牧场平台并参与牧渔体验、生态观光等活动的人员，属于临时登乘人员。 -/
def temporaryPlatformVisitor (temporaryBoarding coveredActivity : Bool) : Bool :=
  temporaryBoarding && coveredActivity

theorem temporaryPlatformVisitorRequiresBothConditions {b a : Bool}
    (visitor : temporaryPlatformVisitor b a = true) : b = true ∧ a = true := by
  simpa [temporaryPlatformVisitor] using visitor

example : temporaryPlatformVisitor true true = true := by decide
example : temporaryPlatformVisitor false true = false := by decide

end LocalLaw.«山东省».«威海市».«威海市海洋牧场管理条例»
