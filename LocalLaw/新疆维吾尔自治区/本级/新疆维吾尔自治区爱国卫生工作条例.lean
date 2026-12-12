import Std

/- 《新疆维吾尔自治区爱国卫生工作条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区爱国卫生工作条例»

/- 原文
第三十九条　各级人民政府应当建立爱国卫生工作监督举报制度，公开举报电话、信箱或者电子邮箱；有关单位对监督举报事项应当及时处理。
报刊、广播、电视、网络等媒体应当通过多种方式加强爱国卫生活动的公益宣传和舆论监督。
-/

/- 各级政府公开爱国卫生举报渠道。举报电话、信箱或电子邮箱公开任一项即可满足条文所列渠道要求 -/
def reportingChannelPublished (phone mailbox email : Bool) : Bool :=
  phone || mailbox || email

theorem mailChannelIfNoPhone (mailbox email : Bool) :
    reportingChannelPublished false mailbox email = true ↔
      mailbox = true ∨ email = true := by
  cases mailbox <;> cases email <;> decide

example : reportingChannelPublished false false true = true := by decide
example : reportingChannelPublished false false false = false := by decide

/- 原文
第四十条　对不开展爱国卫生工作或者开展爱国卫生工作不力的单位，由县级以上人民政府爱国卫生运动委员会责令限期改正；逾期不改正的，予以通报批评。
-/

/- 爱国卫生工作责令改正及后续通报。不开展或开展不力的单位应被责令限期改正，逾期未改正才予以通报批评 -/
def correctionOrderGround (noWork inadequateWork : Bool) : Bool :=
  noWork || inadequateWork

def publicCriticism (noWork inadequateWork overdueUncorrected : Bool) : Bool :=
  correctionOrderGround noWork inadequateWork && overdueUncorrected

theorem criticismRequiresGroundAndDefault (noWork inadequateWork overdueUncorrected : Bool) :
    publicCriticism noWork inadequateWork overdueUncorrected = true ↔
      (noWork = true ∨ inadequateWork = true) ∧ overdueUncorrected = true := by
  cases noWork <;> cases inadequateWork <;> cases overdueUncorrected <;> decide

example : publicCriticism false true true = true := by decide
example : publicCriticism true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区爱国卫生工作条例»
