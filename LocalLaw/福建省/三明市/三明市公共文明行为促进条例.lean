import Std

/- 《三明市公共文明行为促进条例》
三明市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
-/

namespace LocalLaw.«福建省».«三明市».«三明市公共文明行为促进条例»

/- 原文
第二十一条　未实行业主自主管理又未聘请物业服务企业的住宅小区，由乡（镇）人民政府或者街道办事处履行公共文明管理职责，组织实施环境卫生、电梯的日常维护保养、秩序维护等基本物业服务，所需费用由物业使用人承担。
-/

/- 第二十一条住宅小区基本物业服务。未实行业主自主管理且未聘请物业服务企业时，乡镇政府或街道办履行公共文明管理职责并组织基本物业服务，物业使用人承担所需费用 -/
def compliesWithCommunityManagement
    (ownerManaged hiredServiceCompany localOfficeManagesCivilConduct
      localOfficeOrganizesServices usersBearCosts : Prop) : Prop :=
  (¬ ownerManaged ∧ ¬ hiredServiceCompany) →
    localOfficeManagesCivilConduct ∧ localOfficeOrganizesServices ∧ usersBearCosts

theorem communityDutiesWithoutManagement
    {ownerManaged hiredServiceCompany localOfficeManagesCivilConduct
      localOfficeOrganizesServices usersBearCosts : Prop}
    (h : compliesWithCommunityManagement ownerManaged hiredServiceCompany
      localOfficeManagesCivilConduct localOfficeOrganizesServices usersBearCosts)
    (ho : ¬ ownerManaged) (hs : ¬ hiredServiceCompany) :
    localOfficeManagesCivilConduct ∧ localOfficeOrganizesServices ∧ usersBearCosts :=
  h ⟨ho, hs⟩

example : compliesWithCommunityManagement False False True True True :=
  fun _ => ⟨trivial, trivial, trivial⟩

example : ¬ compliesWithCommunityManagement False False True True False :=
  fun h => (h ⟨id, id⟩).2.2

example : compliesWithCommunityManagement False True False False False :=
  fun h => (h.2 trivial).elim

end LocalLaw.«福建省».«三明市».«三明市公共文明行为促进条例»
