import Std

/- 《连云港市海洋牧场管理条例》
连云港市人民代表大会常务委员会 · 索引公布日 2018-12-03，施行日 2018-12-03
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市海洋牧场管理条例»

/- 原文
第六条　市、县（区）人民政府应当对在海洋牧场建设、管理、保护和科学技术研究等方面成绩显著的单位或者个人给予表彰和奖励。
-/

/- 市、县（区）人民政府的表彰奖励职责。对属于单位或者个人且在条文列举领域成绩显著的对象，市、县（区）人民政府负有表彰和奖励职责 -/
inductive RanchGovernmentLevel where
  | municipal | countyOrDistrict | other
  deriving DecidableEq

def ranchRecognitionAndRewardDuty (level : RanchGovernmentLevel)
    (unitOrIndividual listedField significantAchievement : Bool) : Bool :=
  (decide (level = .municipal) || decide (level = .countyOrDistrict)) &&
    unitOrIndividual && listedField && significantAchievement

theorem listedGovernmentsRecognizeSignificantAchievement :
    ranchRecognitionAndRewardDuty .municipal true true true = true ∧
      ranchRecognitionAndRewardDuty .countyOrDistrict true true true = true := by decide

example : ranchRecognitionAndRewardDuty .countyOrDistrict true true true = true := rfl
example : ranchRecognitionAndRewardDuty .municipal true true false = false := rfl

/- 原文
第二十九条　海洋与渔业行政主管部门依法对海洋牧场建设、经营活动实施监督管理。
旅游行政主管部门依法对海洋牧场海域内旅游经营活动实施监督管理。
安全生产、食品药品等相关部门和海警、边防、海事等单位，在各自的职责范围内依法做好海洋牧场监督管理工作。
-/

/- 前两款所列海洋与渔业、旅游行政主管部门的监督管理职责。海洋与渔业行政主管部门负责海洋牧场建设和经营活动的监督管理，旅游行政主管部门负责监督海洋牧场海域内旅游经营活动 -/
inductive RanchOversightDepartment where
  | marineAndFisheries | tourism

inductive RanchOversightActivity where
  | ranchConstruction | ranchOperation | tourismBusiness (inRanchWaters : Bool)

def ranchOversightDuty : RanchOversightDepartment → RanchOversightActivity → Bool
  | .marineAndFisheries, .ranchConstruction | .marineAndFisheries, .ranchOperation => true
  | .tourism, .tourismBusiness inRanchWaters => inRanchWaters
  | _, _ => false

theorem tourismOversightDependsOnRanchWaters (inRanchWaters : Bool) :
    ranchOversightDuty .tourism (.tourismBusiness inRanchWaters) = inRanchWaters := rfl

example : ranchOversightDuty .marineAndFisheries .ranchConstruction = true := rfl
example : ranchOversightDuty .tourism (.tourismBusiness true) = true := rfl
example : ranchOversightDuty .tourism (.tourismBusiness false) = false := rfl

end LocalLaw.«江苏省».«连云港市».«连云港市海洋牧场管理条例»
