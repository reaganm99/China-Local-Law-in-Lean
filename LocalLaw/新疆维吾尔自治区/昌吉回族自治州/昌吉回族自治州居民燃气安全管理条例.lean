import Std

/- 《昌吉回族自治州居民燃气安全管理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2025-09-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居民燃气安全管理条例»

/- 原文
第七条　燃气经营企业应当履行法律、法规规定的安全生产管理职责，承担居民燃气安全生产主体责任，依法与居民用户签订书面供用气合同，明确双方权利义务和违约责任。
-/

/- 居民供用气合同。仅刻画依法签订书面合同，并明确双方权利义务和违约责任。 -/
def residentialGasContractRequirements (signedWritten rightsAndDuties breachLiability : Bool) : Bool :=
  signedWritten && rightsAndDuties && breachLiability

theorem missingBreachTermsFails (signedWritten rightsAndDuties : Bool) :
    residentialGasContractRequirements signedWritten rightsAndDuties false = false := by
  cases signedWritten <;> cases rightsAndDuties <;> rfl

example : residentialGasContractRequirements true true true = true := rfl
example : residentialGasContractRequirements false true true = false := rfl

/- 原文
第十五条　居民用户有权就燃气收费、经营服务质量等向州、县（市）人民政府市场监管部门、燃气管理部门以及相关部门投诉。
燃气管理部门对用户投诉应当自接到投诉之日起七个工作日内予以答复；涉及燃气安全的，应当立即处理。
-/

/- 燃气收费与服务投诉答复。仅刻画燃气管理部门对一般用户投诉的七个工作日答复期限，从接到投诉起计。 -/
def ordinaryComplaintReplyTimely (elapsedWorkingDays : Nat) : Prop :=
  elapsedWorkingDays ≤ 7

theorem seventhWorkingDayTimely : ordinaryComplaintReplyTimely 7 := by unfold ordinaryComplaintReplyTimely; decide

example : ordinaryComplaintReplyTimely 5 := by unfold ordinaryComplaintReplyTimely; decide
example : ¬ ordinaryComplaintReplyTimely 8 := by unfold ordinaryComplaintReplyTimely; decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居民燃气安全管理条例»
