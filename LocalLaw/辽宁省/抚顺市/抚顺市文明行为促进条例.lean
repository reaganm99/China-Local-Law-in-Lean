import Std

/- 《抚顺市文明行为促进条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2021-10-22，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市文明行为促进条例»

/- 原文
第二十七条　市、县（区）人民政府及有关部门应当加强对下列公共服务设施的规划、建设、维护和管理，保障文明行为促进工作的实施：
（一）交通标志、交通标线、交通信号灯、交通监控系统等交通设施；
（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；
（三）盲道、坡道、电梯等无障碍设施；
（四）公共厕所，垃圾、污水处理等环卫设施；
（五）体育场（馆）、图书馆、文化馆、美术馆、博物馆、影剧院等公共文化设施；
（六）公园、广场等休闲娱乐设施；
（七）居住小区、街道、楼宇、门牌等地名标识标志设施；
（八）公益广告栏、宣传栏，文明行为提示牌等广告宣传设施；
（九）其他与文明行为促进有关的设施。
-/

/- 第二十七条公共服务设施管理职责。市、县区人民政府及有关部门对列举的公共服务设施和其他与文明行为促进有关的设施承担加强规划、建设、维护和管理的职责 -/
inductive Facility where
  | traffic | municipal | accessibility | sanitation | publicCulture | leisure
  | placeNameSign | publicNotice | other (relatedToCivilConductPromotion : Bool)

def coveredFacility : Facility → Bool
  | .other related => related
  | _ => true

inductive FacilityDuty where
  | planning | construction | maintenance | management

def facilityDutiesApply (isResponsibleAuthority : Bool) (facility : Facility)
    : FacilityDuty → Bool
  | .planning | .construction | .maintenance | .management =>
      isResponsibleAuthority && coveredFacility facility

theorem otherFacilityDutiesIff (isResponsibleAuthority related : Bool) :
    (∀ duty, facilityDutiesApply isResponsibleAuthority (.other related) duty = true) ↔
      isResponsibleAuthority = true ∧ related = true := by
  constructor
  · intro duties
    simpa [facilityDutiesApply, coveredFacility] using duties .planning
  · intro conditions duty
    cases duty <;> simp [facilityDutiesApply, coveredFacility, conditions.1, conditions.2]

example : facilityDutiesApply true .accessibility .maintenance = true := by decide
example : facilityDutiesApply true (.other false) .planning = false := by decide
example : facilityDutiesApply false .sanitation .management = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市文明行为促进条例»


/- 《抚顺市文明行为促进条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2021-10-22，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市文明行为促进条例».Extra23

/- 原文
第二十三条　鼓励公民无偿献血、捐献造血干细胞、自愿捐献人体器官（组织）和遗体。
-/

/- 行政倡导。鼓励公民无偿献血、捐献造血干细胞以及自愿捐献器官组织和遗体。 -/
def voluntaryDonationEncouragement23 (citizen bloodDonation unpaid stemCellDonation organTissueDonation bodyDonation voluntary : Bool) : Bool := citizen && ((bloodDonation && unpaid) || stemCellDonation || ((organTissueDonation || bodyDonation) && voluntary))
theorem voluntaryDonationEncouragement23Positive : voluntaryDonationEncouragement23 true false false false false true true = true := rfl
example : voluntaryDonationEncouragement23 true false false false false true true = true := rfl
example : voluntaryDonationEncouragement23 true false false false false true false = false := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市文明行为促进条例».Extra23
