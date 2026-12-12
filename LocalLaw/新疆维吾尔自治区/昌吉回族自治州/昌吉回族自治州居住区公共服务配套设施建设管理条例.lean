import Std

/- 《昌吉回族自治州居住区公共服务配套设施建设管理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2025-09-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181994cc0a101994cdd545d0091
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居住区公共服务配套设施建设管理条例»

/- 原文
第十九条　产权属于政府的居住区公共服务配套设施，建设单位应当在建设项目竣工验收合格后三个月内，按照移交标准以及配建协议办理居住区公共服务配套设施移交手续。
-/

/- 政府产权设施的移交。项目竣工验收合格后，建设单位应在三个月内按移交标准和配建协议办理设施移交手续。模型只处理已验收合格的政府产权设施，以布尔值表示是否在三个月内办理。 -/
def art19TransferCompliant (withinThreeMonths conformsStandard conformsAgreement : Bool) : Bool :=
  withinThreeMonths && conformsStandard && conformsAgreement

theorem art19LateTransferFails (conformsStandard conformsAgreement : Bool) :
    art19TransferCompliant false conformsStandard conformsAgreement = false := by
  simp [art19TransferCompliant]

example : art19TransferCompliant true true true = true := by decide
example : art19TransferCompliant false true true = false := by decide
example : art19TransferCompliant true true false = false := by decide

/- 原文
第二十一条　任何单位和个人有权对违反本条例的行为进行投诉与举报，接收和管理居住区公共服务配套设施的有关部门、乡（镇）人民政府、街道办事处应当公布举报、投诉方式。属于职责范围内的，应当及时处理；不属于职责范围内的，应当及时转交有权处理的部门，并告知举报人或者投诉人。
-/

/- 举报投诉的分流办理。已收到举报或投诉时，职责范围内须及时处理，职责范围外须及时转交有权处理的部门并告知提出人。 -/
def art21HandlingCompliant
    (withinDuties handledPromptly referredPromptlyToCompetentDept notifiedComplainant : Bool) :
    Bool :=
  if withinDuties then handledPromptly
  else referredPromptlyToCompetentDept && notifiedComplainant

theorem art21OutsideDutiesRequiresReferralAndNotice
    (handledPromptly referredPromptlyToCompetentDept notifiedComplainant : Bool) :
    art21HandlingCompliant false handledPromptly referredPromptlyToCompetentDept
        notifiedComplainant = true ↔
      referredPromptlyToCompetentDept = true ∧ notifiedComplainant = true := by
  simp [art21HandlingCompliant]

example : art21HandlingCompliant true true false false = true := by decide
example : art21HandlingCompliant false false true true = true := by decide
example : art21HandlingCompliant false true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居住区公共服务配套设施建设管理条例»
