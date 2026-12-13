import Std

/- 《淮北市住宅小区物业管理条例》
淮北市人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市住宅小区物业管理条例»

/- 原文
第二十二条　物业服务人应当建立和保存下列档案、资料：
（一）物业承接查验有关档案、资料；
（二）监控安防系统、电梯、水泵、消防等设施设备改造、维修、运行、保养的有关资料及物业服务档案；
（三）清算预收、代收的有关费用及相关账册、票据；
（四）业主共有部分经营管理档案；
（五）住宅装饰装修管理资料；
（六）物业服务活动中形成的与业主利益相关的其他资料。
-/

/- 物业服务档案的一般类别。对物业服务人的承接查验、代预收费用清算、共有部分经营、装饰装修和业主利益相关其他资料，同时要求建立与保存。 -/
inductive GeneralPropertyRecord where
  | acceptance | feeSettlement | sharedBusiness | renovation | otherOwnerInterest | other

def generalRecordRequired : GeneralPropertyRecord → Bool
  | .other => false
  | _ => true

def generalRecordCompliant (kind : GeneralPropertyRecord) (created retained : Bool) : Bool :=
  !generalRecordRequired kind || (created && retained)

theorem sharedBusinessNeedsRetention :
    generalRecordCompliant .sharedBusiness true false = false := by decide

example : generalRecordCompliant .acceptance true true = true := by decide
example : generalRecordCompliant .feeSettlement false true = false := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市住宅小区物业管理条例»
