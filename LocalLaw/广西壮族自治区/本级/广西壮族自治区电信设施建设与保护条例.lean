import Std

/- 《广西壮族自治区电信设施建设与保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区电信设施建设与保护条例»

/- 原文
第十四条　自治区电信管理机构应当根据全区电信设施发展规划和专项规划，组织协调电信设施建设单位开展电信设施共建共享工作。
电信设施建设单位应当对新建、改建或者扩建的电信设施按照国家规定实行统一建设或者联合建设。已有的电信设施应当资源共享；不具备共享条件的，应当采取技术改造、扩建等方式实现共享。
-/

/- 第二款既有设施共享。既有设施不具备共享条件时，应当采取技术改造、扩建等方式实现共享 -/
def requiresSharingUpgrade (existing shareable : Bool) : Bool :=
  existing && !shareable

theorem sharingUpgradeRequired (existing shareable : Bool) :
    requiresSharingUpgrade existing shareable = true ↔
      existing = true ∧ shareable = false := by
  cases existing <;> cases shareable <;> decide

example : requiresSharingUpgrade true false = true := by decide
example : requiresSharingUpgrade true true = false := by decide

/- 原文
第二十二条　电信设施建设单位不得违反规划擅自建设电信设施。
电信设施建设单位应当按照经过施工图审查备案的设计图纸组织施工，不得擅自修改设计、偷工减料，不得降低工程质量标准。在施工结束后，应当将施工过程中损坏的建筑物、小区绿地、道路等恢复原状；不能恢复原状的，应当根据损失程度给予赔偿。
电信设施建设单位或者电信设施产权人或者管理者在电信设施建设和维护时，应当遵守相关法律、法规，规范、文明施工，不得对已建或者在建的工程、项目或者设施造成损害，避免或者减少影响公民、法人和其他组织的正常生产生活。
-/

/- 第二款施工损坏赔偿。施工损坏的建筑物、绿地、道路等应当恢复原状，不能恢复的按损失程度赔偿 -/
def requiresConstructionCompensation (damaged restorable : Bool) : Bool :=
  damaged && !restorable

theorem constructionCompensationRequired (damaged restorable : Bool) :
    requiresConstructionCompensation damaged restorable = true ↔
      damaged = true ∧ restorable = false := by
  cases damaged <;> cases restorable <;> decide

example : requiresConstructionCompensation true false = true := by decide
example : requiresConstructionCompensation true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区电信设施建设与保护条例»
