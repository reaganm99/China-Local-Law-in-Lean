import Std

/- 《江苏省大气污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
-/

namespace LocalLaw.«江苏省».«本级».«江苏省大气污染防治条例»

/- 原文
第七条　省人民政府对国家大气环境质量标准和大气污染物排放标准中未作规定的项目，可以制定地方标准；对国家大气环境质量标准和大气污染物排放标准中已作规定的项目，可以根据本省实际情况制定严于国家标准的地方标准。地方大气环境质量标准和地方大气污染物排放标准应当报国务院生态环境主管部门备案。
-/

/- 江苏省人民政府制定地方大气环境质量标准和大气污染物排放标准的条件及备案。国家标准未规定的项目可制定地方标准；已有规定的项目须根据本省实际情况制定更严格的地方标准；地方标准须向国务院生态环境主管部门备案。 -/
def LocalStandardComplies
    (nationallyRegulated reflectsProvincialConditions stricter filed : Bool) : Prop :=
  (nationallyRegulated = false ∨
    (reflectsProvincialConditions = true ∧ stricter = true)) ∧ filed = true

theorem nationallyRegulatedItemRequiresStricterLocalStandard
    {nationallyRegulated reflectsProvincialConditions stricter filed : Bool}
    (hNational : nationallyRegulated = true)
    (h : LocalStandardComplies nationallyRegulated reflectsProvincialConditions stricter filed) :
    stricter = true := by
  rcases h.1 with hUnregulated | hLocal
  · rw [hNational] at hUnregulated
    contradiction
  · exact hLocal.2

example : LocalStandardComplies false false false true := by
  unfold LocalStandardComplies
  decide
example : ¬ LocalStandardComplies true true false true := by
  unfold LocalStandardComplies
  decide

/- 原文
第四十三条　设区的市、县（市）人民政府可以根据大气污染防治的需要和经济社会发展规划、城市规划，合理控制燃油机动车保有量，限制市区燃油摩托车的保有量。
采取控制燃油机动车保有量的措施，应当公开征求公众的意见，经同级人民代表大会常务委员会审议，并在实施三十日以前向社会公告。
-/

/- 设区的市、县（市）人民政府实施燃油机动车保有量控制措施的程序。采取控制措施须公开征求公众意见，经同级人大常委会审议，并至少提前三十日向社会公告。 -/
def VehicleControlProcedureComplies
    (publicConsulted standingCommitteeReviewed publiclyAnnounced : Bool)
    (daysOfNotice : Nat) : Prop :=
  publicConsulted = true ∧ standingCommitteeReviewed = true ∧
    publiclyAnnounced = true ∧ 30 ≤ daysOfNotice

theorem vehicleControlRequiresThirtyDayNotice
    {publicConsulted standingCommitteeReviewed publiclyAnnounced : Bool} {daysOfNotice : Nat}
    (h : VehicleControlProcedureComplies publicConsulted standingCommitteeReviewed
      publiclyAnnounced daysOfNotice) : 30 ≤ daysOfNotice :=
  h.2.2.2

example : VehicleControlProcedureComplies true true true 30 := by
  unfold VehicleControlProcedureComplies
  decide
example : ¬ VehicleControlProcedureComplies true true true 29 := by
  unfold VehicleControlProcedureComplies
  decide

end LocalLaw.«江苏省».«本级».«江苏省大气污染防治条例»
