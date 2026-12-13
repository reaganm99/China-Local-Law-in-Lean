import Std

/- 《金华市租赁厂房消防安全管理规定》
金华市人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2025-01-19
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
-/

namespace LocalLaw.«浙江省».«金华市».«金华市租赁厂房消防安全管理规定»

/- 原文
第四条　租赁厂房出租人（以下简称出租人）应当履行下列消防安全职责：
（一）事先告知承租人租赁厂房火灾危险性类别等消防审批情况；
（二）在租赁厂房醒目位置设立租赁信息牌，公示出租人、厂房火灾危险性类别等信息，相关信息发生变化的，应当及时更新；
（三）同一宗用地由两个以上单位使用的，应当确定责任人对共用的疏散通道、安全出口、建筑消防设施和消防车通道等进行统一管理，每年至少组织一次联合消防演练；
（四）法律、法规、规章规定的其他消防安全职责。
-/

/- 第一、二项租赁信息告知与公示。出租人应事先告知承租人相关审批情况、醒目公示租赁信息，并在信息变化后及时更新 -/
def LeasingDisclosure (priorNotice prominentPosting changed timelyUpdate : Bool) : Prop :=
  priorNotice = true ∧ prominentPosting = true ∧ (changed = true → timelyUpdate = true)

theorem leasingDisclosure_iff (priorNotice prominentPosting changed timelyUpdate : Bool) :
    LeasingDisclosure priorNotice prominentPosting changed timelyUpdate ↔
      priorNotice = true ∧ prominentPosting = true ∧
        (changed = false ∨ timelyUpdate = true) := by
  cases changed <;> simp [LeasingDisclosure]

example : LeasingDisclosure true true false false := by simp [LeasingDisclosure]
example : ¬ LeasingDisclosure true true true false := by simp [LeasingDisclosure]

/- 原文
第六条　承租人将租赁厂房转租的，对转租部分同时承担出租人的消防安全职责。出租人、承租人对转租责任另有约定的，从其约定。
-/

/- 转租责任的默认配置。对转租部分，承租人默认同时承担出租人职责，有另行约定时按约定配置 -/
def DefaultSubleaseDuty (sublet appliesToPortion agreedOtherwise : Bool) : Bool :=
  sublet && appliesToPortion && !agreedOtherwise

theorem defaultSubleaseDuty_iff (sublet appliesToPortion agreedOtherwise : Bool) :
    DefaultSubleaseDuty sublet appliesToPortion agreedOtherwise = true ↔
      sublet = true ∧ appliesToPortion = true ∧ agreedOtherwise = false := by
  simp [DefaultSubleaseDuty, Bool.and_eq_true, and_assoc]

example : DefaultSubleaseDuty true true false = true := rfl
example : DefaultSubleaseDuty true true true = false := rfl
example : DefaultSubleaseDuty true false false = false := rfl

end LocalLaw.«浙江省».«金华市».«金华市租赁厂房消防安全管理规定»


/- 《金华市租赁厂房消防安全管理规定》
金华市人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2025-01-19
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
-/

namespace LocalLaw.«浙江省».«金华市».«金华市租赁厂房消防安全管理规定».Extra8

/- 原文
第八条　按照国家标准、行业标准不需要配备火灾自动报警系统的租赁厂房，出租人应当设置具有联动响应功能的逃生警报装置。
-/

/- 出租人义务及例外。租赁厂房按国家及行业标准无需配备自动报警系统时，出租人负有设置联动响应逃生警报装置的义务。 -/
def mustProvideEscapeAlarm8 (lessor leasedFactory automaticAlarmRequired : Bool) : Bool :=
  lessor && leasedFactory && !automaticAlarmRequired
theorem leasedPlantAlarm8 : mustProvideEscapeAlarm8 true true false = true := rfl
example : mustProvideEscapeAlarm8 true true false = true := rfl
example : mustProvideEscapeAlarm8 true true true = false := rfl
example : mustProvideEscapeAlarm8 false true false = false := rfl

end LocalLaw.«浙江省».«金华市».«金华市租赁厂房消防安全管理规定».Extra8
