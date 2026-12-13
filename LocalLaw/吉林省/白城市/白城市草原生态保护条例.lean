import Std

/- 《白城市草原生态保护条例》
白城市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
-/

namespace LocalLaw.«吉林省».«白城市».«白城市草原生态保护条例»

/- 原文
第二十二条　市、县（市、区）人民政府应当制定草原防火扑火预案，依法加强草原防火工作。
市、县（市、区）人民政府每年应当发布草原防火期通告，划定草原防火区。
发生草原火灾时，当地人民政府应当立即组织相关部门和人员进行扑救，并查明火灾原因和损失情况，及时处理。
-/

/- 市、县（市、区）人民政府每年发布通告并划区。年度义务要求发布草原防火期通告和划定草原防火区。 -/
def annualFireAdministrationComplete (noticePublished zoneDesignated : Bool) : Bool :=
  noticePublished && zoneDesignated

theorem annual_fire_notice_and_zone (noticePublished zoneDesignated : Bool) :
    annualFireAdministrationComplete noticePublished zoneDesignated = true ↔
      noticePublished = true ∧ zoneDesignated = true := by
  cases noticePublished <;> cases zoneDesignated <;> decide

example : annualFireAdministrationComplete true true = true := by decide
example : annualFireAdministrationComplete true false = false := by decide

end LocalLaw.«吉林省».«白城市».«白城市草原生态保护条例»
