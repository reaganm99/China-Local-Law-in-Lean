import Std

/- 《芜湖市房屋使用安全管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2026-01-13，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市房屋使用安全管理条例»

/- 原文
第十条　房屋使用安全责任人应当履行下列房屋安全使用义务：
（一）按照规划用途、设计要求和性质合理使用、装修房屋，在装修区分所有权的房屋前告知物业服务人，没有物业服务人的，告知房屋所在地的村民委员会或者居民委员会；
（二）定期对房屋进行安全检查，及时消除外墙脱落等房屋安全隐患；
（三）配合政府及其有关部门实施的房屋安全隐患排查、应急处置等活动；
（四）法律、法规规定的其他房屋安全使用义务。
房屋所有人履行前款规定的义务，房屋使用人、管理人应当予以配合。
-/

/- 区分所有权房屋装修前的通知义务。有物业服务人时告知物业服务人，无物业服务人时告知所在地村民委员会或居民委员会。 -/
def renovationNoticeSatisfied
    (hasPropertyService notifiedService notifiedVillage notifiedResidents : Bool) : Bool :=
  if hasPropertyService then notifiedService else notifiedVillage || notifiedResidents

theorem residents_notice_satisfies_duty_without_property_service
    (notifiedService notifiedVillage : Bool) :
    renovationNoticeSatisfied false notifiedService notifiedVillage true = true := by
  cases notifiedVillage <;> rfl

example : renovationNoticeSatisfied false false true false = true := by decide
example : renovationNoticeSatisfied true false true true = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市房屋使用安全管理条例»
