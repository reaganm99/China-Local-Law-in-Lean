import Std

/- 《阜阳市城镇燃气管理条例》
国家库镜像公布日 2020-11-02，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
管道燃气经营企业对燃气用户设施每年至少检查两次。
-/

namespace LocalLaw.«安徽省».«阜阳市».«用户设施检查»

/- 原文 · 第十九条（全文）
第十九条　管道燃气经营企业除遵守本条例第十八条规定外，还应当遵守下列规定：
（一）按照燃气发展规划和燃气用户需求，制定并实施中长期发展规划和年度经营计划；
（二）履行普遍服务的义务，向社会公布管道燃气安装、改装条件；
（三）对燃气用户设施每年至少检查两次，发现安全隐患的，应当及时处理；发现用户违反安全用气规定的，应当予以劝告，不听劝告的，应当向燃气管理、应急管理等有关部门报告；
（四）因施工、检修等原因确需对用户进行降压或者暂停供气的，应当提前四十八小时通知燃气用户并公告；因突发事故降压或者暂停供气的，应当及时采取紧急措施，通知燃气用户并报告燃气管理部门。引起停止供气的原因消除后，应当尽快恢复供气，恢复供气前应当及时通知燃气用户，恢复供气应当在八时至二十时之间进行。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 2 ≤ count

def shortfall (count : Nat) : Nat := 2 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 2 := by decide
example : ¬ meetsMinimum 1 := by unfold meetsMinimum; decide
example : meetsMinimum 2 := by unfold meetsMinimum; decide
example : shortfall 3 = 0 := by decide

end LocalLaw.«安徽省».«阜阳市».«用户设施检查»
