import Std

/- 《铜陵市城市绿化条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2018-07-02，施行日 2018-07-02
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市城市绿化条例»

/- 原文
第二十六条　城市规划区范围内的树木，不论其权属，不得擅自移植、砍伐。确需砍伐的，应当经城市绿化行政主管部门批准。
因抢险救灾和处理突发事故确需移植、砍伐树木的，有关单位可以先行处置，但是应当及时报告城市绿化行政主管部门和绿地管理单位。
在道路两侧及隔离带上种植树木、其他植物等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》的有关规定处理。
-/

/- 第一、二款城市规划区内树木砍伐的普通审批和应急报告。普通砍伐确有需要且须经城市绿化行政主管部门批准。有关单位因抢险救灾或处理突发事故确需砍伐时可先行处置，但须及时向城市绿化行政主管部门和绿地管理单位报告。 -/
def FellingCompliant
    (inPlanningArea necessary emergency relevantUnit approved reportedToAuthority reportedToManager : Bool) :
    Prop :=
  inPlanningArea = true →
    necessary = true ∧
      (if emergency && relevantUnit then reportedToAuthority = true ∧ reportedToManager = true
       else approved = true)

theorem emergency_felling_requires_management_report
    (inPlanningArea necessary emergency relevantUnit approved reportedToAuthority reportedToManager : Bool)
    (hArea : inPlanningArea = true) (hEmergency : emergency = true) (hUnit : relevantUnit = true)
    (compliant : FellingCompliant inPlanningArea necessary emergency relevantUnit approved
      reportedToAuthority reportedToManager) :
    reportedToManager = true := by
  have reports := (compliant hArea).2
  simp [hEmergency, hUnit] at reports
  exact reports.2

example : FellingCompliant true true true true false true true := by
  unfold FellingCompliant
  decide

example : ¬ FellingCompliant true true true true false true false := by
  unfold FellingCompliant
  decide

example : FellingCompliant true true false true true false false := by
  unfold FellingCompliant
  decide

example : ¬ FellingCompliant true true false true false true true := by
  unfold FellingCompliant
  decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市城市绿化条例»


/- 《铜陵市城市绿化条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2018-07-02，施行日 2018-07-02
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市城市绿化条例».Extra6

/- 原文
第六条　鼓励和支持城市绿化科学研究，保护植物多样性，发展乡土及适生植物，优化植物配置，推广生物防治病虫害技术，促进绿化科技成果转化与应用。
-/

/- 第六条节选（城市绿化科研、植物保护与配置、绿化科技成果转化与应用）。鼓励和支持城市绿化科研、植物多样性保护、乡土及适生植物发展、植物配置优化和绿化科技成果转化与应用。 -/
inductive GreeningActivity where
  | urbanGreeningResearch
  | protectPlantDiversity
  | developPlants (nativeToLocality suitableForLocality : Bool)
  | optimizePlantComposition
  | applyGreeningResearch
  | other

def encouragedAndSupported : GreeningActivity → Bool
  | .urbanGreeningResearch => true
  | .protectPlantDiversity => true
  | .developPlants nativeToLocality suitableForLocality =>
      nativeToLocality || suitableForLocality
  | .optimizePlantComposition => true
  | .applyGreeningResearch => true
  | .other => false

theorem development_of_native_or_suitable_plants (nativeToLocality suitableForLocality : Bool) :
    encouragedAndSupported (.developPlants nativeToLocality suitableForLocality) = true ↔
      nativeToLocality = true ∨ suitableForLocality = true := by
  cases nativeToLocality <;> cases suitableForLocality <;> decide

example : encouragedAndSupported (.developPlants false true) = true := by decide
example : encouragedAndSupported (.developPlants false false) = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市城市绿化条例».Extra6
