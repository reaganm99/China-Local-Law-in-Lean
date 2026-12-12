import Std

/- 《广西壮族自治区建筑市场管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区建筑市场管理条例»

/- 原文
第十五条　在建工程因故中止或者终止建设，发包方必须自中止或者终止之日起三十日内，与承包方协商，订立书面协议，报原发放施工许可证的行政主管部门备案，并做好工程的维护管理工作。
中止后需要重新发包的建设工程，必须重新办理发包手续。
-/

/- 中止或终止建设后的书面协议和备案。在建工程中止或终止时，发包方应自中止或终止之日起三十日内与承包方协商、订立书面协议并报原施工许可机关备案。 -/
def suspensionFilingCompliant (suspendedOrTerminated negotiated writtenAgreement filedWithOriginalIssuer : Bool)
    (daysElapsed : Nat) : Prop :=
  suspendedOrTerminated = true →
    daysElapsed ≤ 30 ∧ negotiated = true ∧ writtenAgreement = true ∧
      filedWithOriginalIssuer = true

theorem dayThirty_satisfies_filing_requirement :
    suspensionFilingCompliant true true true true 30 := by
  unfold suspensionFilingCompliant
  decide

example : suspensionFilingCompliant true true true true 29 := by
  unfold suspensionFilingCompliant
  decide

example : ¬ suspensionFilingCompliant true true true true 31 := by
  unfold suspensionFilingCompliant
  decide

example : ¬ suspensionFilingCompliant true true true false 30 := by
  unfold suspensionFilingCompliant
  decide

/- 原文
第三十四条　对违反本条例第八条、第九条、第十条、第十一条第二款规定的，由县级以上建设行政主管部门责令停止施工，可并处10000元以上50000元以下的罚款。
-/

/- 责令停止施工时的并处罚款幅度。对违反列举规定的，责令停止施工，可以并处一万元以上五万元以下罚款。 -/
def accompanyingFineAllowed (violationOfListedProvision : Bool) (yuan : Nat) : Prop :=
  violationOfListedProvision = true ∧ 10000 ≤ yuan ∧ yuan ≤ 50000

theorem both_fine_endpoints_within_range :
    accompanyingFineAllowed true 10000 ∧ accompanyingFineAllowed true 50000 := by
  unfold accompanyingFineAllowed
  decide

example : accompanyingFineAllowed true 30000 := by
  unfold accompanyingFineAllowed
  decide

example : ¬ accompanyingFineAllowed true 50001 := by
  unfold accompanyingFineAllowed
  decide

example : ¬ accompanyingFineAllowed false 10000 := by
  unfold accompanyingFineAllowed
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区建筑市场管理条例»
