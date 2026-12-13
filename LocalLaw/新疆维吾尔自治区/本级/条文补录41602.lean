import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十条（节选）　驾驶机动车在高速公路上有下列行为之一的，处200元罚款：（一）发生故障时未按规定停车或者警告标志未设置在故障车来车方向150米以外或者未按规定开启危险报警闪光灯的；\（二）机动车在高速公路上发生故障或者交通事故，无法正常行驶，未由专门救援车、清障车拖曳、牵引的；（三）驾驶摩托车未戴安全头盔或者摩托车未在最右侧行车道上行驶的；
高速公路摩托车罚款
-/
-- 高速公路摩托车罚款。仅判断第三项任一违法行为和法定罚款金额，不计算其他违章。
def motorcycleFine_bed1f4886268_80 (drivingHighway motorcycle helmet rightmostLane : Bool) (fineYuan : Nat) : Bool :=
  drivingHighway && motorcycle && (!helmet || !rightmostLane) && fineYuan == 200
theorem rule_bed1f4886268_80 : motorcycleFine_bed1f4886268_80 true true false true 200 = true ∧ motorcycleFine_bed1f4886268_80 true true true true 200 = false := by decide
example : motorcycleFine_bed1f4886268_80 true true false true 200 = true := by decide
example : motorcycleFine_bed1f4886268_80 true true true false 200 = true := by decide
example : motorcycleFine_bed1f4886268_80 true true true true 200 = false := by decide
example : motorcycleFine_bed1f4886268_80 true true false true 199 = false := by decide
example : motorcycleFine_bed1f4886268_80 true false false false 200 = false := by decide

end LocalLaw.Supplement
