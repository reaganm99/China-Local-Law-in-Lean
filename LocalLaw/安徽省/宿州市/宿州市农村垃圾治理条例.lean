import Std

/- 《宿州市农村垃圾治理条例》
宿州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市农村垃圾治理条例»

/- 原文
第二十五条　农村垃圾从收集点至转运站、垃圾处置设施、场所的收集、运输由县（区）人民政府确定的农村垃圾治理主管部门负责组织实施。
农村垃圾从垃圾桶（箱）至收集点的收集、运输由所在地乡（镇）人民政府、街道办事处或者县（区）人民政府确定的农村垃圾治理主管部门负责组织实施。
实行市场化运行的地方，农村垃圾的收集、运输活动由确定的专业企业实施。
-/

/- 第一款、第二款的组织责任。垃圾桶箱至收集点和从收集点外运的组织主体有别 -/
inductive CollectionLeg where
  | binToCollectionPoint
  | collectionPointToTransferOrDisposal
  deriving DecidableEq

inductive CollectionOrganizer where
  | townshipGovernment
  | subdistrictOffice
  | designatedCountyAuthority
  deriving DecidableEq

def canOrganizeCollection : CollectionLeg → CollectionOrganizer → Prop
  | .binToCollectionPoint, _ => True
  | .collectionPointToTransferOrDisposal, organizer =>
    organizer = .designatedCountyAuthority

theorem outboundOrganization (leg : CollectionLeg) (organizer : CollectionOrganizer)
    (outbound : leg = .collectionPointToTransferOrDisposal)
    (validOrganizer : canOrganizeCollection leg organizer) :
    organizer = .designatedCountyAuthority := by
  subst leg
  exact validOrganizer

example : canOrganizeCollection .binToCollectionPoint .subdistrictOffice := by
  unfold canOrganizeCollection
  trivial

example : ¬ canOrganizeCollection .collectionPointToTransferOrDisposal .subdistrictOffice := by
  unfold canOrganizeCollection
  decide

end LocalLaw.«安徽省».«宿州市».«宿州市农村垃圾治理条例»
