import Std

/- 《黄南藏族自治州同仁历史文化名城保护条例》
黄南藏族自治州人民代表大会常务委员会 · 索引公布日 2026-06-15，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州同仁历史文化名城保护条例»

/- 原文
第十一条　历史文化名城实行保护名录制度。
市人民政府应当根据历史文化资源普查情况，提出保护名录初选名单，征求社会公众意见，并经专家论证、社会公示等程序，报有批准权的人民政府批准、公布。社会公示期不少于二十日。
因不可抗力导致历史文化名城保护对象灭失、严重损毁，或者保护层级、保护类型发生变化，需要变更、退出保护名录的，由市人民政府提出申请，按照名录审批程序报批。
-/

/- 保护名录初选名单的审批前程序。市政府依普查提出初选名单，征求公众意见，经过专家论证与社会公示。社会公示期至少二十日。 -/
def listingPreapproval
    (surveyBasedList publicComments expertReview publicNotice : Bool) (noticeDays : Nat) : Bool :=
  surveyBasedList && publicComments && expertReview && publicNotice && decide (20 ≤ noticeDays)

theorem nineteen_days_insufficient (listed comments reviewed noticed : Bool) :
    listingPreapproval listed comments reviewed noticed 19 = false := by
  cases listed <;> cases comments <;> cases reviewed <;> cases noticed <;> decide

example : listingPreapproval true true true true 20 = true := rfl
example : listingPreapproval true true false true 20 = false := rfl
example : listingPreapproval true true true true 19 = false := rfl

/- 原文
第十五条　市人民政府对尚未列入保护名录的历史文化资源，经征求公众意见、专家论证后确认有保护价值的，可以列为预先保护对象，并在十日内向所有权人、管理人或者使用人发出预先保护通知，告知其应当采取的保护措施。
预先保护期限最长不超过一年，期限届满仍未纳入保护名录的，预先保护通知自动失效。
州、市人民政府应当制定预先保护期间的补偿办法，对因预先保护措施给权利人合法权益造成的直接损失予以合理补偿。
-/

/- 历史文化资源预先保护通知的届满失效。预先保护期限届满且保护对象仍未纳入保护名录时，预先保护通知自动失效。 -/
def preliminaryNoticeExpires (termEnded includedInRegister : Bool) : Bool :=
  termEnded && !includedInRegister

theorem expiry_requires_end_and_no_listing (ended included : Bool) :
    preliminaryNoticeExpires ended included = true ↔ ended = true ∧ included = false := by
  cases ended <;> cases included <;> decide

example : preliminaryNoticeExpires true false = true := rfl
example : preliminaryNoticeExpires true true = false := rfl
example : preliminaryNoticeExpires false false = false := rfl

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州同仁历史文化名城保护条例»
