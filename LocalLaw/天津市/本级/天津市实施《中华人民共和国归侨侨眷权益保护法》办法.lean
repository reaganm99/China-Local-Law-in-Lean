import Std

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2012-09-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第四条　归侨身份由市人民政府负责侨务工作的机构根据本人申请审核认定；侨眷身份由其常住户口所在地的区、县人民政府负责侨务工作的机构根据本人申请审核认定。
同华侨、归侨有五年以上扶养关系的其他亲属，在申请确认侨眷身份时，应当提供由公证机构出具的具有五年以上扶养关系且仍保持扶养关系的证明。
-/

/- 以扶养关系为依据申请确认侨眷身份的其他亲属。核验公证机构出具、五年以上和仍保持扶养关系三项证明条件。 -/
def supportProofSufficient (years : Nat) (issuedByNotary ongoing : Bool) : Bool :=
  decide (5 ≤ years) && issuedByNotary && ongoing

theorem fiveYearsMeetsDurationThreshold (issuedByNotary ongoing : Bool) :
    supportProofSufficient 5 issuedByNotary ongoing = (issuedByNotary && ongoing) := by
  rfl

example : supportProofSufficient 5 true true = true := by decide
example : supportProofSufficient 4 true true = false := by decide
example : supportProofSufficient 8 true false = false := by decide

/- 原文
第十一条　归侨、侨眷境外亲友向本市捐赠财产的，市和区、县人民政府负责侨务工作的机构应捐赠人的请求协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助，并依法对捐赠财产的使用与管理进行监督。
受赠人应当依法使用和管理受赠财产，并按照本市有关规定将受赠财产的使用和管理措施，报送市或者区、县人民政府负责侨务工作的机构备案。
改变捐赠财产用途的，受赠人应当征得捐赠人同意。
-/

/- 归侨、侨眷境外亲友向本市捐赠财产的用途变更。本条所涉财产发生用途变更时，受赠人应征得捐赠人同意。 -/
def donationUseChangeComplies (coveredDonation changesUse donorConsents : Bool) : Bool :=
  !(coveredDonation && changesUse) || donorConsents

theorem missingConsentForCoveredChange (changesUse : Bool) :
    donationUseChangeComplies true changesUse false = !changesUse := by
  cases changesUse <;> rfl

example : donationUseChangeComplies true true true = true := by decide
example : donationUseChangeComplies true true false = false := by decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国归侨侨眷权益保护法》办法»
