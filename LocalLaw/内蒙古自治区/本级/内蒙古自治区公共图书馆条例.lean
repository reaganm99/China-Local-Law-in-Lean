import Std

/- 《内蒙古自治区公共图书馆条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公共图书馆条例»

/- 原文
第十条　公共图书馆应当重视现代化设备的应用，建立和引进数据库，通过计算机检索，实现文献信息服务的网络自动化。
-/

/- 公共图书馆文献信息服务。分别记录现代化设备应用受到重视、建立数据库、引进数据库和通过计算机检索实现网络自动化的要求 -/
def meetsNetworkServiceRequirements
    (equipmentApplicationEmphasized databaseBuilt databaseIntroduced
      automatedThroughComputerRetrieval : Bool) : Bool :=
  equipmentApplicationEmphasized && databaseBuilt && databaseIntroduced &&
    automatedThroughComputerRetrieval

theorem buildingDatabaseDoesNotReplaceIntroduction
    (equipmentApplicationEmphasized automatedThroughComputerRetrieval : Bool) :
    meetsNetworkServiceRequirements equipmentApplicationEmphasized true false
      automatedThroughComputerRetrieval = false := by
  simp [meetsNetworkServiceRequirements]

example : meetsNetworkServiceRequirements true true true true = true := by decide
example : meetsNetworkServiceRequirements true true true false = false := by decide

/- 原文
第二十条　违反本条例规定的行为，《中华人民共和国公共图书馆法》《中华人民共和国公共文化服务保障法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 国家法律法规的处罚衔接。行为违反本条例且国家有关法律法规已经对该行为作出具体处罚规定时，从其规定 -/
inductive NationalPenaltyProvision
  | none
  | general
  | specific

def followsNationalPenaltyProvision
    (violatesRegulation : Bool) (provision : NationalPenaltyProvision) : Bool :=
  violatesRegulation && match provision with
    | .specific => true
    | .none | .general => false

theorem generalProvisionDoesNotTriggerReferral (violatesRegulation : Bool) :
    followsNationalPenaltyProvision violatesRegulation .general = false := by
  simp [followsNationalPenaltyProvision]

example : followsNationalPenaltyProvision true .specific = true := by decide
example : followsNationalPenaltyProvision false .specific = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公共图书馆条例»
