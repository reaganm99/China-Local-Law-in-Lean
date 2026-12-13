import Std

/- 《宜春市居民住宅区消防安全管理若干规定》
宜春市人民代表大会常务委员会 · 索引公布日 2026-04-09，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市居民住宅区消防安全管理若干规定»

/- 原文
第四条　居民住宅区的业主、物业使用人应当履行下列消防安全责任：
（一）遵守消防法律法规，遵守防火安全公约和管理规约中的消防安全事项；
（二）爱护消防设施及器材，配合、支持居（村）民委员会和物业服务人做好消防安全管理工作；
（三）依法安全用火用电用油用气，做好自用房屋、设备和场地的消防安全工作，及时消除火灾隐患；
（四）遵守住宅装饰、装修有关消防安全规定；
（五）对未成年人进行消防安全教育；
（六）法律法规规定的其他消防安全责任。
-/

/- 居民住宅区消防管理协作责任主体。居民住宅区业主和物业使用人均须配合、支持有关主体的消防安全管理工作 -/
def residentCooperationDuty (residentialCommunity owner user : Bool) : Bool :=
  residentialCommunity && (owner || user)

theorem propertyUserMustCooperate (owner : Bool) : residentCooperationDuty true owner true = true := by
  cases owner <;> decide

example : residentCooperationDuty true false true = true := by decide
example : residentCooperationDuty false false true = false := by decide

/- 原文
第六条　居民住宅区的物业服务人应当履行下列消防安全责任：
（一）建立消防安全制度，开展消防安全宣传，规范设置消防标识；
（二）制定灭火和应急疏散预案，定期开展灭火、救生技能训练，每年至少进行一次以消防设施和器材使用、灭火及安全疏散为重点的消防演练；
（三）每年按照规定对共用消防设施进行检测，定期维护、保养，确保消防设施完好有效；
（四）每日进行防火巡查，每月至少开展一次防火检查，及时消除火灾隐患；对无法消除的火灾隐患，及时报告消防救援机构和业主委员会；
（五）及时劝阻、制止违反消防安全法律法规的行为；劝阻、制止无效的，及时向消防救援机构、公安派出所或者乡镇人民政府、街道办事处报告；
（六）法律法规规定的其他消防安全责任。
未聘请物业服务人的居民住宅区，乡镇人民政府、街道办事处应当指导居（村）民委员会组织业主、物业使用人参照前款规定做好居民住宅区的消防安全管理。
-/

/- 未聘请物业服务人的管理指导程序。未聘请物业服务人时，乡镇政府和街道办事处负有指导居村委会组织管理的义务 -/
def localGuidanceDuty (residentialCommunity hiredProvider : Bool) : Bool :=
  residentialCommunity && !hiredProvider

theorem guidanceWithoutProvider : localGuidanceDuty true false = true := by decide

example : localGuidanceDuty true false = true := by decide
example : localGuidanceDuty true true = false := by decide

/- 原文
第八条　新建居民住宅区，建设单位应当按照消防安全有关规定配置消防设施、器材。
既有居民住宅区未配置消防设施、器材的，由县（市、区）人民政府组织有关部门和乡镇人民政府、街道办事处编制改造计划，并组织实施。
-/

/- 既有住宅区改造计划。既有住宅区未配置消防设施器材时，县级政府组织编制及实施改造计划 -/
def retrofitPlanningDuty (existingCommunity equipped : Bool) : Bool :=
  existingCommunity && !equipped

theorem equippedCommunityDoesNotTriggerPlan (existing : Bool) : retrofitPlanningDuty existing true = false := by
  cases existing <;> decide

example : retrofitPlanningDuty true false = true := by decide
example : retrofitPlanningDuty true true = false := by decide

/- 原文
第十一条　任何单位和个人不得在居民住宅区内实施下列行为：
（一）损坏、挪用或者擅自拆除、停用消防设施、器材；
（二）埋压、圈占、遮挡消火栓或者占用防火间距；
（三）擅自关闭消防水源；
（四）占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高作业场地；
（五）损坏电缆井、管道井的防火分隔或者在电缆井、管道井内堆放易燃可燃物品、杂物；
（六）将常闭式防火门处于常开状态；
（七）违反规定停放电动自行车或者为电动自行车充电；
（八）法律法规规定的其他影响消防安全的行为。
-/

/- 居民住宅区电动自行车停车及充电管理。禁止在住宅区违反规定停放或充电 -/
def bikeConductProhibited (residentialCommunity improperParking improperCharging : Bool) : Bool :=
  residentialCommunity && (improperParking || improperCharging)

theorem improperParkingProhibited (charging : Bool) : bikeConductProhibited true true charging = true := by
  cases charging <;> decide

example : bikeConductProhibited true false true = true := by decide
example : bikeConductProhibited true false false = false := by decide

end LocalLaw.«江西省».«宜春市».«宜春市居民住宅区消防安全管理若干规定»
