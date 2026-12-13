import Std

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2023-10-13，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市历史文化名城名镇名村和传统村落保护条例»

/- 原文
第十七条　城乡建设中发现有重要保护价值而且未公布为文物保护单位、未登记为不可移动文物、未确定为历史建筑的建筑物、构筑物，经市、县级建设行政主管部门会同同级文物主管部门初步确认后，可以参照本条例的有关规定要求其所有权人、管理人或者使用权人采取先予保护的措施。
市、县级人民政府应当在采取先予保护措施之日起二个月内作出是否为历史建筑的认定。不确定为历史建筑或者未在规定期限内公布确定的，该建筑物、构筑物的所有权人、管理人或者使用权人可以解除保护措施。
-/

/- 先予保护后解除措施。所有权人、管理人或者使用权人在不确定为历史建筑或期限内未公布确定时可解除 -/
def interimReleaseAllowed
    (protectedProvisionally eligiblePerson determinedNotHistoric announcedWithinTwoMonths : Bool) :
    Bool :=
  protectedProvisionally && eligiblePerson &&
    (determinedNotHistoric || !announcedWithinTwoMonths)

theorem lateAnnouncementPermitsRelease (determinedNotHistoric : Bool) :
    interimReleaseAllowed true true determinedNotHistoric false = true := by
  simp [interimReleaseAllowed]

example : interimReleaseAllowed true true false true = false := rfl
example : interimReleaseAllowed true false true false = false := rfl
example : interimReleaseAllowed true true true false = true := rfl

/- 原文
第三十条　历史建筑实行保护责任人制度。保护责任人按照下列规定确定：
（一）国有历史建筑的保护责任人为管理人；没有管理人的，其保护责任人为使用权人；管理人、使用权人均不明确的，由所在地县级人民政府确定保护责任人。
（二）非国有历史建筑的保护责任人为所有权人；所有权人不明的，其保护责任人为使用权人；所有权人、使用权人均不明确的，由所在地县级人民政府确定保护责任人。
县级建设行政主管部门应当在历史建筑确定公布之日起三个月内，书面告知保护责任人，并与之签订保护责任书。
-/

/- 历史建筑保护责任人顺位。国有以管理人优先，非国有以所有权人优先，缺少相应优先主体时由使用权人承担，均不明确时由所在地县级人民政府确定 -/
inductive HistoricBuildingResponsibility where
  | manager
  | owner
  | useRightHolder
  | countyDesignates

def historicBuildingResponsibility
    (stateOwned hasManager hasOwner hasUseRightHolder : Bool) : HistoricBuildingResponsibility :=
  match stateOwned, hasManager, hasOwner, hasUseRightHolder with
  | true, true, _, _ => .manager
  | false, _, true, _ => .owner
  | _, _, _, true => .useRightHolder
  | _, _, _, false => .countyDesignates

theorem managerTakesPriority (hasOwner hasUseRightHolder : Bool) :
    historicBuildingResponsibility true true hasOwner hasUseRightHolder = .manager := by
  cases hasOwner <;> cases hasUseRightHolder <;> rfl

example : historicBuildingResponsibility false true true true = .owner := rfl
example : historicBuildingResponsibility false true false true = .useRightHolder := rfl
example : historicBuildingResponsibility true false true false = .countyDesignates := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市历史文化名城名镇名村和传统村落保护条例»
