import Std

/- 《辽宁省企业民主管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省企业民主管理条例»

/- 原文
第十六条　企（厂）务公开主要采用职工代表大会的方式进行，也可以通过在醒目地点和位置设立固定的企（厂）务公开栏，以及企（厂）内电视、广播、网络、报刊、墙报公布等形式予以公开。
-/

/- 企（厂）务公开方式。职工代表大会为主要方式，公开栏须固定且位于醒目位置，另可用所列企（厂）内媒介。 -/
inductive DisclosureChannel where
  | workersCongress
  | board (fixed prominent : Bool)
  | inHouseTelevision | inHouseRadio | internalNetwork
  | inHousePeriodical | inHouseWallNewspaper

def listedDisclosureChannel : DisclosureChannel → Bool
  | .board fixed prominent => fixed && prominent
  | _ => true

theorem obscureBoardNotListed (fixed : Bool) :
    listedDisclosureChannel (.board fixed false) = false := by
  cases fixed <;> rfl

example : listedDisclosureChannel (.board true true) = true := rfl
example : listedDisclosureChannel (.board false true) = false := rfl

/- 原文
第二十二条　企业违反职工代表大会制度和其他民主管理制度，企业工会和上级工会有权要求纠正，保障职工依法行使民主管理的权利。
-/

/- 企业工会与上级工会请求纠正权。在企业违反职工代表大会制度或其他民主管理制度时，企业工会和上级工会有权要求纠正。 -/
inductive CorrectionRequester where
  | enterpriseUnion | superiorUnion | other

def mayRequestCorrection (requester : CorrectionRequester)
    (congressViolation otherDemocraticManagementViolation : Bool) : Bool :=
  match requester with
  | .enterpriseUnion | .superiorUnion =>
      congressViolation || otherDemocraticManagementViolation
  | .other => false

theorem superiorUnionMayRequestCorrection (congressViolation : Bool) :
    mayRequestCorrection .superiorUnion congressViolation true = true := by
  cases congressViolation <;> rfl

example : mayRequestCorrection .enterpriseUnion true false = true := rfl
example : mayRequestCorrection .superiorUnion false false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省企业民主管理条例»
