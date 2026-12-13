import Std

/- 《营口市养老服务促进条例》
营口市人民代表大会常务委员会 · 索引公布日 2026-02-11，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市养老服务促进条例»

/- 原文
第三十条　养老机构应当依法办理登记和备案手续，并与收住老年人或者其代理人依法签订养老服务协议，明确各方的权利和义务，按照约定内容为老年人提供相应服务，保障老年人的合法权益，养老服务协议应当包括服务内容、服务方式、服务标准、服务期限、收费标准、违约责任等。
-/

/- 养老机构收住老年人时的手续及签约环节。登记、备案和与本人或代理人依法签约均须落实，手续与签约的合法性由外部认定 -/
def admissionFormalities (registered filed signedWithResident signedWithAgent : Prop) : Prop :=
  registered ∧ filed ∧ (signedWithResident ∨ signedWithAgent)

theorem noAdmissionFormalitiesWithoutFiling {r f p a : Prop} (missing : ¬ f) :
    ¬ admissionFormalities r f p a :=
  fun complete => missing complete.2.1

example : admissionFormalities True True False True := ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ admissionFormalities True False True False := noAdmissionFormalitiesWithoutFiling id

/- 原文
第七十二条　单位和个人违反规定骗取医保基金及政府养老补助、补贴资金的，依照国务院《医疗保障基金使用监督管理条例》《财政违法行为处罚处分条例》等规定处理。
-/

/- 单位或个人违规骗取政府养老补贴的处理触发。违规性、骗取事实和资金类别由外部认定，具体适用规则与处理结果依转引规范确定 -/
def subsidyReferral (organization individual unlawful fraudulent pensionSubsidy : Prop) : Prop :=
  (organization ∨ individual) ∧ unlawful ∧ fraudulent ∧ pensionSubsidy

theorem noSubsidyReferralWithoutFraud {o i u f s : Prop} (missing : ¬ f) :
    ¬ subsidyReferral o i u f s :=
  fun referral => missing referral.2.2.1

example : subsidyReferral False True True True True :=
  ⟨Or.inr trivial, trivial, trivial, trivial⟩
example : ¬ subsidyReferral True False True False True := noSubsidyReferralWithoutFraud id

end LocalLaw.«辽宁省».«营口市».«营口市养老服务促进条例»
