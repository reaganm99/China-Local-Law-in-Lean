import Std

/- 《浙江省司法鉴定管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2009-06-03
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
-/

namespace LocalLaw.«浙江省».«本级».«浙江省司法鉴定管理条例»

/- 原文
第二十七条　省、设区的市司法行政部门应当就公民、法人或者其他组织对司法鉴定机构、司法鉴定人的投诉进行调查处理，并将结果告知投诉人。
-/

/- 省、设区的市司法行政部门的投诉办理。对已落入本条范围的投诉须调查、处理，并将结果告知投诉人 -/
def complaintHandled (investigated resolved notifiedComplainant : Bool) : Bool :=
  investigated && resolved && notifiedComplainant

theorem complaint_notice_required (investigated resolved : Bool) :
    complaintHandled investigated resolved false = false := by
  simp [complaintHandled]

example : complaintHandled true true true = true := rfl
example : complaintHandled true true false = false := rfl

/- 原文
第三十四条　司法鉴定人本人或者其近亲属与委托人、委托的鉴定事项或者鉴定事项涉及的案件有利害关系，可能影响其独立、客观、公正鉴定的，应当回避。
-/

/- 司法鉴定人的回避。本人或近亲属与委托人、委托事项或相关案件存在利害关系且可能影响独立、客观、公正鉴定时须回避 -/
def recusalRequired (personalInterest relativeInterest possibleImpact : Bool) : Bool :=
  (personalInterest || relativeInterest) && possibleImpact

theorem relative_interest_requires_recusal (personalInterest : Bool) :
    recusalRequired personalInterest true true = true := by
  simp [recusalRequired]

example : recusalRequired false true true = true := rfl
example : recusalRequired true true false = false := rfl
example : recusalRequired false false true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省司法鉴定管理条例»
