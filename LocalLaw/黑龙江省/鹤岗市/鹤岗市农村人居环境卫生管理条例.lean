import Std

/- 《鹤岗市农村人居环境卫生管理条例》
鹤岗市人民代表大会常务委员会 · 索引公布日 2026-09-22，施行日 2026-09-22
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市农村人居环境卫生管理条例»

/- 原文
第二十三条　故意损毁、盗取农村人居环境卫生设施设备的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
-/

/- 第二十三条处罚依据及主管机关。故意损毁或盗取农村人居环境卫生设施设备的，由公安机关依治安管理处罚法有关规定处罚 -/
def publicSecurityPenaltyUnderPublicOrderLaw
    (ruralEnvironmentalSanitationEquipment intentionalDamage theft : Bool) : Bool :=
  ruralEnvironmentalSanitationEquipment && (intentionalDamage || theft)

theorem intentional_damage_or_theft_triggers_public_security_penalty
    (intentionalDamage theft : Bool)
    (conduct : intentionalDamage = true ∨ theft = true) :
    publicSecurityPenaltyUnderPublicOrderLaw true intentionalDamage theft = true := by
  rcases conduct with damage | stolen
  · simp [publicSecurityPenaltyUnderPublicOrderLaw, damage]
  · simp [publicSecurityPenaltyUnderPublicOrderLaw, stolen]

example : publicSecurityPenaltyUnderPublicOrderLaw true false true = true := rfl

example : publicSecurityPenaltyUnderPublicOrderLaw true false false = false := rfl

example : publicSecurityPenaltyUnderPublicOrderLaw false true false = false := rfl

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市农村人居环境卫生管理条例»
