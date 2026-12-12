import Std

/- 《南京市院前医疗急救条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-08-08
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
-/

namespace LocalLaw.«江苏省».«南京市».«南京市院前医疗急救条例»

/- 原文
第二十五条　市急救中心的调度呼叫电话录音、派车记录和救护车出车、运行的音频视频监控资料应当至少保存三年。院前医疗急救病历按照国家、省相关规定管理。
-/

/- 市急救中心记录保存。调度呼叫电话录音、派车记录及救护车出车和运行的音视频监控资料应当至少保存三年。 -/
inductive DispatchRecord where
  | callRecording
  | dispatchRecord
  | ambulanceTripAudioVideo

def dispatchRecordRetentionSufficient (_record : DispatchRecord) (years : Nat) : Prop :=
  3 ≤ years

theorem dispatch_records_minimum_retention (record : DispatchRecord) (years : Nat) :
    dispatchRecordRetentionSufficient record years ↔ 3 ≤ years := by
  rfl

example : dispatchRecordRetentionSufficient .callRecording 3 := by
  unfold dispatchRecordRetentionSufficient
  decide
example : ¬ dispatchRecordRetentionSufficient .ambulanceTripAudioVideo 2 := by
  unfold dispatchRecordRetentionSufficient
  decide

/- 原文
第三十八条　对执行急救任务的救护车，应当优先放行，免收道路通行费和道路停车费。
-/

/- 救护车辆优先放行和收费减免。执行急救任务的救护车应当优先放行，免收道路通行费和道路停车费。 -/
inductive AmbulanceRoadBenefit where
  | priorityPassage
  | roadTollExemption
  | roadParkingFeeExemption

def ambulanceRoadBenefitApplies (isAmbulance onEmergencyAssignment : Bool)
    (_benefit : AmbulanceRoadBenefit) : Bool :=
  isAmbulance && onEmergencyAssignment

theorem emergency_ambulance_road_benefits (ambulance assignment : Bool) :
    (∀ benefit, ambulanceRoadBenefitApplies ambulance assignment benefit = true) ↔
      ambulance = true ∧ assignment = true := by
  constructor
  · intro eligible
    simpa [ambulanceRoadBenefitApplies] using eligible .priorityPassage
  · intro eligible benefit
    simp [ambulanceRoadBenefitApplies, eligible.1, eligible.2]

example : ambulanceRoadBenefitApplies true true .roadTollExemption = true := rfl
example : ambulanceRoadBenefitApplies true false .roadParkingFeeExemption = false := rfl
example : ambulanceRoadBenefitApplies false true .priorityPassage = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市院前医疗急救条例»
