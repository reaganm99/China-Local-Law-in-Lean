import Std

/- 《南京市地名管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2012-01-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
-/

namespace LocalLaw.«江苏省».«南京市».«南京市地名管理条例»

/- 原文
第十七条　城镇路、街、巷名，具有重大纪念意义的地名，以及列入非物质文化遗产地名保护名录的地名不得有偿冠名。
地名有偿冠名适用于广场、桥梁、闸坝和隧道等。
-/

/- 有偿冠名禁止范围。城镇路街巷、重大纪念意义地名和列入非物质文化遗产地名保护名录的地名，任一情形即禁止有偿冠名。 -/
def paidNamingProhibited (urbanStreetName commemorative protectedIntangibleName : Bool) : Bool :=
  urbanStreetName || commemorative || protectedIntangibleName

theorem paidNamingProhibitedOfListedGround (s c p : Bool)
    (h : s = true ∨ c = true ∨ p = true) :
    paidNamingProhibited s c p = true := by
  rcases h with h | h | h <;> simp [paidNamingProhibited, h]

example : paidNamingProhibited false false true = true := by decide
example : paidNamingProhibited false false false = false := by decide

/- 原文
第三十七条　建设部门在城市建设改造中，需要对历史地名保护名录中涉及的地理实体拆除或者迁移的，应当会同地名主管部门制订地名保护方案。
-/

/- 建设改造中的历史地名保护。城市建设改造中需要拆除或迁移保护名录所涉地理实体时，建设部门应会同地名主管部门制订保护方案。 -/
def jointProtectionPlanRequired
    (urbanRedevelopment listedEntity demolitionRequired relocationRequired : Bool) : Bool :=
  urbanRedevelopment && listedEntity && (demolitionRequired || relocationRequired)

theorem jointProtectionPlanRequiredForRelocation (demolitionRequired : Bool) :
    jointProtectionPlanRequired true true demolitionRequired true = true := by
  simp [jointProtectionPlanRequired]

example : jointProtectionPlanRequired true true true false = true := by decide
example : jointProtectionPlanRequired true false true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市地名管理条例»
