import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第四十三条（节选）　上跨高速公路的公路桥梁、下穿高速公路的道路、两公里以上收费站连接线，在高速公路通车之日起移交所在地县（市、区）人民政府确定的部门养护、管理。
高速公路通车时移交的设施
-/
-- 高速公路通车时移交的设施。长度条件只作用于收费站连接线，其余两类限上跨公路桥梁与下穿道路。
def routeHandoff_831da815302e_43 (overpass underpass tollConnector : Bool) (metres : Nat) : Bool :=
  overpass || underpass || (tollConnector && decide (2000 ≤ metres))
theorem rule_831da815302e_43 : routeHandoff_831da815302e_43 true false false 100 = true ∧ routeHandoff_831da815302e_43 false false true 1999 = false := by decide
example : routeHandoff_831da815302e_43 true false false 100 = true := by decide
example : routeHandoff_831da815302e_43 false true false 500 = true := by decide
example : routeHandoff_831da815302e_43 false false true 2000 = true := by decide
example : routeHandoff_831da815302e_43 false false true 1999 = false := by decide
example : routeHandoff_831da815302e_43 false false false 2200 = false := by decide

end LocalLaw.Supplement
