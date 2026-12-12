import Std

/-
《北京市实施《中华人民共和国集会游行示威法》办法》 · 1989年12月28日通过
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
-/

namespace LocalLaw.«北京市».«集会游行示威»

/- 原文
第四条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的公安分局和县公安局；游行、示威路线经过本市两个以上区、县的，主管机关为市公安局。
-/

-- 只判断本市游行、示威的路线是否触发市公安局主管；参数为经过的不同区、县数。
@[reducible]
def municipalAuthorityForRoute (districtCount : Nat) : Prop :=
  2 ≤ districtCount

theorem twoDistrictsRequireMunicipalAuthority : municipalAuthorityForRoute 2 := by decide

example : municipalAuthorityForRoute 3 := by decide
example : ¬ municipalAuthorityForRoute 1 := by decide

/- 原文
第九条　集会、游行、示威的负责人对公安机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向作出不许可决定的公安机关的同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内作出决定。
-/

-- 限于负责人不服不许可决定且向有权机关申请复议，两段天数分别从各自收件时起算。
@[reducible]
def reviewTimingsMeetArticle (applicationDays decisionDays : Nat) : Prop :=
  applicationDays ≤ 3 ∧ decisionDays ≤ 3

theorem reviewDeadlinesAreIndependent (applicationDays decisionDays : Nat)
    (h : reviewTimingsMeetArticle applicationDays decisionDays) :
    applicationDays ≤ 3 ∧ decisionDays ≤ 3 := h

example : reviewTimingsMeetArticle 3 3 := by decide
example : ¬ reviewTimingsMeetArticle 4 1 := by decide
example : ¬ reviewTimingsMeetArticle 1 4 := by decide

end LocalLaw.«北京市».«集会游行示威»
