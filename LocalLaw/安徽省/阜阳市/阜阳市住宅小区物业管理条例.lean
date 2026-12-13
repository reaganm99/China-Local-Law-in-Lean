import Std

/- 《阜阳市住宅小区物业管理条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市住宅小区物业管理条例»

/- 原文
第八条　建立健全人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制，化解物业管理纠纷。
公共法律服务中心应当免费为业主、物业使用人和物业服务人提供法律咨询。
-/

/- 公共法律服务中心的免费咨询。物业管理中，业主、物业使用人和物业服务人属于中心免费提供法律咨询的对象 -/
def coveredForFreeConsultation (owner user provider : Bool) : Bool :=
  owner || user || provider

theorem propertyUserOrProviderIsCovered (owner user provider : Bool)
    (qualifies : user = true ∨ provider = true) :
    coveredForFreeConsultation owner user provider = true := by
  rcases qualifies with h | h <;> simp [coveredForFreeConsultation, h]

example : coveredForFreeConsultation true false false = true := rfl
example : coveredForFreeConsultation false false true = true := rfl
example : coveredForFreeConsultation false false false = false := rfl

/- 原文
第十五条　业主委员会办理备案手续后，持街道办事处或者乡镇人民政府备案证明向公安机关申请刻制业主大会、业主委员会印章和业主委员会财务专用章，设立银行账户。
业主委员会印章应当刻制业主委员会的名称、届别和任期终止日期。
-/

/- 申请刻章的备案前提。业主委员会办理备案后，持街道办事处或者乡镇人民政府的备案证明向公安机关提出刻章申请 -/
def stampFilingRequirementsMet (filed streetCertificate townshipCertificate : Bool) : Bool :=
  filed && (streetCertificate || townshipCertificate)

theorem certificateAloneDoesNotMeetFilingRequirements
    (streetCertificate townshipCertificate : Bool) (filed : Bool) (notFiled : filed = false) :
    stampFilingRequirementsMet filed streetCertificate townshipCertificate = false := by
  simp [stampFilingRequirementsMet, notFiled]

example : stampFilingRequirementsMet true false true = true := rfl
example : stampFilingRequirementsMet true false false = false := rfl
example : stampFilingRequirementsMet false true false = false := rfl

end LocalLaw.«安徽省».«阜阳市».«阜阳市住宅小区物业管理条例»
