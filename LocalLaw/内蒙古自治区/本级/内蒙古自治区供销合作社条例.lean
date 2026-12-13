import Std

/- 《内蒙古自治区供销合作社条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区供销合作社条例»

/- 原文
第六条　供销合作社是为农牧业、农村牧区、农牧民提供服务的综合性合作经济组织，包括基层供销合作社和供销合作社联合社。
基层供销合作社是旗县级供销合作社联合社的成员社，旗县级供销合作社联合社是盟和设区的市级供销合作社联合社的成员社，盟和设区的市级供销合作社联合社是自治区级供销合作社联合社的成员社。
供销合作社联合社应当加强与成员社的联合合作，为成员社服务、为基层供销合作社服务，建立成员社对联合社的工作评价机制。
-/

/- 第二款成员关系。按相邻组织层级确定直接成员 -/
inductive CooperativeLevel where
  | grassroots | county | prefecture | region
  deriving DecidableEq

def directMember : CooperativeLevel → CooperativeLevel → Bool
  | .grassroots, .county | .county, .prefecture | .prefecture, .region => true
  | _, _ => false

theorem countyMemberOfPrefecture : directMember .county .prefecture = true := rfl

example : directMember .grassroots .county = true := rfl
example : directMember .grassroots .region = false := rfl

/- 原文
第十三条　供销合作社依法开展经营服务活动，承担本级人民政府及有关部门依法授权或者委托的事务，发挥经营性服务功能和公益性服务作用。
-/

/- 承担授权或委托事务。本级人民政府或有关部门依法授权、委托的事务由供销合作社承担 -/
inductive EntrustingAuthority where
  | governmentAtSameLevel | relevantDepartment | other

inductive AssignmentKind where
  | authorization | entrustment
  deriving DecidableEq

def assignedAffair (authority : EntrustingAuthority) (_kind : AssignmentKind)
    (lawful : Bool) : Bool :=
  match authority with
  | .governmentAtSameLevel | .relevantDepartment => lawful
  | .other => false

theorem localGovernmentEntrustment :
    assignedAffair .governmentAtSameLevel .entrustment true = true := rfl

example : assignedAffair .relevantDepartment .authorization true = true := rfl
example : assignedAffair .relevantDepartment .authorization false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区供销合作社条例»
