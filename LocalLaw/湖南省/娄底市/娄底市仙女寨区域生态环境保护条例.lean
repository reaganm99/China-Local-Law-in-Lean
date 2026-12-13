import Std

/- 《娄底市仙女寨区域生态环境保护条例》
娄底市人民代表大会常务委员会 · 索引公布日 2025-10-20，施行日 2025-10-20
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市仙女寨区域生态环境保护条例»

/- 原文
第六条　对于本条例授权仙女寨区域管理机构实施行政处罚的事项，仙女寨区域管理机构应当依法履行职责。
对于本条例未授权仙女寨区域管理机构实施行政处罚的事项，娄底市人民政府有关部门和娄星区人民政府有关部门可以在其法定权限内委托仙女寨区域管理机构在仙女寨区域范围内实施行政处罚。
对于本条例未授权、娄底市人民政府有关部门和娄星区人民政府有关部门未委托仙女寨区域管理机构实施行政处罚的事项，仙女寨区域管理机构发现相关违法行为后，应当予以劝阻并告知有关部门和仙女寨区域所在地乡镇人民政府、街道办事处处理，有关部门和乡镇人民政府、街道办事处应当及时处理并将处理结果书面告知仙女寨区域管理机构。
-/

/- 行政处罚权限与移交。条例授权的依法履职，未授权的可由市、区有关部门在法定权限内委托区域内处罚。两种依据均无而发现违法的，劝阻并通知有关部门与属地乡镇政府或街道办事处处理，处理结果书面告知管理机构。 -/
inductive AreaPenaltyRoute where
  | statutory | delegated | departmentAndLocalReferral | noDetectedViolation
  deriving DecidableEq
def areaPenaltyRoute (authorized validDelegation insideArea violationDetected : Bool) : AreaPenaltyRoute :=
  if authorized then .statutory
  else if validDelegation && insideArea then .delegated
  else if violationDetected then .departmentAndLocalReferral
  else .noDetectedViolation
theorem detectedCaseRequiresLocalReferral :
    areaPenaltyRoute false false true true = .departmentAndLocalReferral := rfl
example : areaPenaltyRoute false true true true = .delegated := rfl
example : areaPenaltyRoute false true false false ≠ .delegated := by decide

/- 原文
第十一条　在仙女寨区域二级保护区内禁止从事下列建设活动：
（一）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（二）建设造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、化肥、石棉、水泥、玻璃、钢铁、火电等污染环境的企业；
（三）开发建设商业住宅区、高尔夫球场、风力和光伏发电项目；
（四）建设畜禽养殖场、养殖小区；
（五）其他破坏生态环境的建设活动。
已经建成的，娄星区人民政府应当依法组织予以拆除或者搬迁。
-/

/- 二级保护区内已建成的禁止建设项目处置。对二级保护区内属本条禁止建设范围且已经建成的项目，由娄星区人民政府依法组织拆除或搬迁。 -/
inductive ConstructionStage where
  | planned | underConstruction | completed
def districtMustArrangeRemovalOrRelocation (secondaryZone prohibitedProject : Bool)
    (stage : ConstructionStage) : Bool :=
  match stage with
  | .completed => secondaryZone && prohibitedProject
  | _ => false
theorem completedProhibitedProjectRequiresDisposition :
    districtMustArrangeRemovalOrRelocation true true .completed = true := rfl
example : districtMustArrangeRemovalOrRelocation true true .planned = false := rfl
example : districtMustArrangeRemovalOrRelocation false true .completed = false := rfl

end LocalLaw.«湖南省».«娄底市».«娄底市仙女寨区域生态环境保护条例»
