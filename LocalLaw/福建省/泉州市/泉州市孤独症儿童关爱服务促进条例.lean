import Std

/- 《泉州市孤独症儿童关爱服务促进条例》
泉州市人民代表大会 · 索引公布日 2026-03-31，施行日 2026-04-02
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市孤独症儿童关爱服务促进条例»

/- 原文
第三十条　孤独症儿童权益遭受侵害或者孤独症儿童造成他人损害，需要法律援助或者司法救助的，法律援助机构或者公安机关、人民检察院、人民法院和司法行政部门应当给予帮助，依法为其提供法律援助或者司法救助。
-/

/- 法律援助或司法救助的帮助义务。权益受侵害或造成他人损害的孤独症儿童有法律援助或司法救助需要时，有关机构应给予帮助 -/
def childAidHelpRequired (rightsInfringed harmedAnother needsLegalAid needsJudicialRelief : Bool) : Bool :=
  (rightsInfringed || harmedAnother) && (needsLegalAid || needsJudicialRelief)

theorem noAidDutyWithoutNeed (rightsInfringed harmedAnother : Bool) :
    childAidHelpRequired rightsInfringed harmedAnother false false = false := by
  simp [childAidHelpRequired]

example : childAidHelpRequired false true false true = true := by decide
example : childAidHelpRequired true false false false = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市孤独症儿童关爱服务促进条例»
