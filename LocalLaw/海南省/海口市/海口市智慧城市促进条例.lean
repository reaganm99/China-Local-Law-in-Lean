import Std

/- 《海口市智慧城市促进条例》
海口市人民代表大会常务委员会 · 索引公布日 2021-12-23，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
-/

namespace LocalLaw.«海南省».«海口市».«海口市智慧城市促进条例»

/- 原文
第十一条　各级政务部门、从事公共服务的企业应当按照"谁主管、谁提供、谁负责"和"同步归集、实时更新"原则，对在依法履职或者生产经营活动中产生的公共信息资源进行管理。
-/

/- 各级政务部门和公共服务企业产生的公共信息资源。依法履职或生产经营中产生的公共信息资源应按主管方提供并负责、同步归集及实时更新的原则管理。 -/
inductive ResourceProducer where
  | governmentDepartment | publicServiceEnterprise | other

def publicInformationManagementRequired
    (producer : ResourceProducer) (publicResource fromDutiesOrOperations : Bool) :
    Bool :=
  match producer with
  | .governmentDepartment | .publicServiceEnterprise =>
    publicResource && fromDutiesOrOperations
  | .other => false

def publicInformationManagementMet
    (required competentProvider competentResponsible synchronousCollection
      realTimeUpdates : Bool) : Bool :=
  !required ||
    (competentProvider && competentResponsible && synchronousCollection && realTimeUpdates)

theorem public_information_requires_real_time_updates
    (provider responsible collection : Bool) :
    publicInformationManagementMet true provider responsible collection false = false := by
  simp [publicInformationManagementMet]

example : publicInformationManagementMet
    (publicInformationManagementRequired .publicServiceEnterprise true true)
    true true true true = true := rfl
example : publicInformationManagementMet
    (publicInformationManagementRequired .governmentDepartment true true)
    true true false true = false := rfl

/- 原文
第二十九条　市、区人民政府及其有关部门应当推进智慧校园、智慧课堂、"互联网+教育"平台建设，探索开展网络化教学、区块链教育，打造智能化、数字化教育资源公共服务体系，推进线上线下教育常态化融合发展新模式。
-/

/- 市、区人民政府及其有关部门的智慧教育工作。推进三项建设、探索两类教育方式、打造智能化数字化教育资源公共服务体系并推进线上线下教育常态化融合。 -/
structure SmartEducationWork where
  advancesSmartCampus : Bool
  advancesSmartClassroom : Bool
  advancesInternetEducationPlatform : Bool
  exploresOnlineTeaching : Bool
  exploresBlockchainEducation : Bool
  buildsSmartDigitalEducationResourceServices : Bool
  advancesRegularOnlineOfflineIntegration : Bool

def smartEducationWorkComplete (work : SmartEducationWork) : Bool :=
  work.advancesSmartCampus && work.advancesSmartClassroom &&
  work.advancesInternetEducationPlatform && work.exploresOnlineTeaching &&
  work.exploresBlockchainEducation && work.buildsSmartDigitalEducationResourceServices &&
  work.advancesRegularOnlineOfflineIntegration

theorem smart_education_requires_online_teaching_exploration
    (work : SmartEducationWork) (missing : work.exploresOnlineTeaching = false) :
    smartEducationWorkComplete work = false := by
  simp [smartEducationWorkComplete, missing]

example : smartEducationWorkComplete ⟨true, true, true, true, true, true, true⟩ =
    true := rfl
example : smartEducationWorkComplete ⟨true, true, true, true, false, true, true⟩ =
    false := rfl

end LocalLaw.«海南省».«海口市».«海口市智慧城市促进条例»
