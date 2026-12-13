import Std

/- 《宿州市砀山酥梨产业发展条例》
宿州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市砀山酥梨产业发展条例»

/- 原文
第十二条　砀山酥梨生产企业、农民专业合作社、农业社会化服务组织应当建立砀山酥梨生产记录，如实记载生产过程中使用农业投入品的名称、来源、用法、用量、使用和停用的日期，病虫害的发生和防治情况，采摘日期等。砀山酥梨生产记录应当至少保存二年。
鼓励和支持其他砀山酥梨生产者建立砀山酥梨生产记录。
鼓励和支持砀山酥梨生产者利用现代信息技术建立电子化生产记录。
-/

/- 法定主体的生产记录保存年限。砀山酥梨生产企业、农民专业合作社和农业社会化服务组织的生产记录至少保存二年。 -/
def RetentionSatisfied (coveredProducer : Bool) (years : Nat) : Prop :=
  coveredProducer = true → 2 ≤ years

theorem short_retention_fails (years : Nat) (h : years < 2) :
    ¬ RetentionSatisfied true years := by
  intro satisfied
  exact (Nat.not_le_of_lt h) (satisfied rfl)

example : RetentionSatisfied true 2 := by
  intro _
  decide

example : ¬ RetentionSatisfied true 1 :=
  short_retention_fails 1 (by decide)

end LocalLaw.«安徽省».«宿州市».«宿州市砀山酥梨产业发展条例»
