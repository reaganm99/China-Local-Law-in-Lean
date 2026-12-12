import Std

/- 《江苏省实施《中华人民共和国人民防空法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国人民防空法》办法»

/- 原文
第二十九条　人民防空经费是进行人民防空战备建设的专项经费，由国家和社会共同负担，人防主管部门统筹管理，接受上级政府人防主管部门和同级审计、财政、市场监督管理等部门的监督。
县级以上地方人民政府负担的人民防空建设经费，应当列入同级财政预算，主要用于指挥工程、通信设施建设与管理和重大演习保障等。
社会负担的人民防空经费包括：
（一）结合城市新建民用建筑修建防空地下室的经费或者易地建设费；
（二）维护本单位人民防空工程的经费；
（三）国家和省人民政府规定应当由社会负担的其他人民防空经费。
-/

/- 地方政府负担的经费列入财政预算。仅建模县级以上地方政府所负担份额的预算归属 -/
inductive LocalBudgetLevel where
  | township | county | municipal | provincial

def sameLevelBudgetDue (level : LocalBudgetLevel) (fundedByLocalGovernment : Bool) : Bool :=
  match level with
  | .township => false
  | .county | .municipal | .provincial => fundedByLocalGovernment

theorem local_share_budget (funded : Bool) :
    sameLevelBudgetDue .county funded = funded ∧
    sameLevelBudgetDue .municipal funded = funded ∧
    sameLevelBudgetDue .provincial funded = funded := by
  cases funded <;> decide

example : sameLevelBudgetDue .county true = true := by decide
example : sameLevelBudgetDue .county false = false := by decide
example : sameLevelBudgetDue .township true = false := by decide

/- 原文
第三十一条　人防主管部门负责人民防空国有资产的专业管理，接受上级人防部门的监督。其中经同级人民政府授权，用于经营的人民防空国有资产还应当接受同级国有资产管理机构的监督。
-/

/- 经营性国有资产的追加监督。对经同级政府授权且用于经营的资产叠加同级国资管理机构监督 -/
inductive AssetSupervisor where
  | higherCompetentDepartment | peerStateAssetAgency

def assetOversight (peerGovernmentAuthorized usedForBusiness : Bool) : AssetSupervisor → Bool
  | .higherCompetentDepartment => true
  | .peerStateAssetAgency => peerGovernmentAuthorized && usedForBusiness

theorem asset_oversight_requirements (authorized business : Bool) :
    assetOversight authorized business .higherCompetentDepartment = true ∧
    (assetOversight authorized business .peerStateAssetAgency = true ↔
      authorized = true ∧ business = true) := by
  cases authorized <;> cases business <;> decide

example : assetOversight true true .peerStateAssetAgency = true := by decide
example : assetOversight false true .peerStateAssetAgency = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国人民防空法》办法»
