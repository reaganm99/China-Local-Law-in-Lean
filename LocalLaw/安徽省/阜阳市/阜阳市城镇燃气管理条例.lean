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


/- 《阜阳市城镇燃气管理条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2020-11-02，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市城镇燃气管理条例».Extra39

/- 原文
第三十九条　单位燃气用户使用燃气应当履行下列安全管理责任：
（一）建立健全安全用气责任制度，制定安全用气操作规程和燃气安全事故应急处置方案；
（二）定期组织燃气设施的相关操作人员进行安全用气教育培训；
（三）指定专人负责燃气设施的日常安全检查，并做好检查记录，检查中发现安全事故隐患的，应当及时采取措施消除事故隐患。
-/

/- 单位燃气用户使用燃气时的安全管理责任。检验责任制度、操作规程、应急处置方案、定期培训、指定专人负责日常安全检查和检查记录，并检验发现事故隐患后的及时消除。 -/
structure GasUserSafetyManagement where
  responsibilitySystem : Bool
  operatingRules : Bool
  emergencyPlan : Bool
  periodicTrainingForOperators : Bool
  designeeForRoutineSafetyChecks : Bool
  checkRecords : Bool
  hazardIdentifiedInCheck : Bool
  timelyActionToEliminateHazard : Bool

def gasUserSafetyResponsibilitiesMet (m : GasUserSafetyManagement) : Bool :=
  m.responsibilitySystem && m.operatingRules && m.emergencyPlan &&
    m.periodicTrainingForOperators && m.designeeForRoutineSafetyChecks &&
    m.checkRecords && (!m.hazardIdentifiedInCheck || m.timelyActionToEliminateHazard)

theorem identifiedHazardRequiresTimelyRemediation :
    gasUserSafetyResponsibilitiesMet ⟨true, true, true, true, true, true, true, false⟩ =
      false := by decide

example :
    gasUserSafetyResponsibilitiesMet ⟨true, true, true, true, true, true, false, false⟩ =
      true := by decide
example :
    gasUserSafetyResponsibilitiesMet ⟨true, true, true, true, true, true, true, true⟩ =
      true := by decide
example :
    gasUserSafetyResponsibilitiesMet ⟨true, true, true, true, true, false, false, false⟩ =
      false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市城镇燃气管理条例».Extra39
