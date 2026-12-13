import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第二十四条（节选）　取得不带储存的危险化学品经营许可证的单位，不得将危险化学品储存在供货单位和用户单位符合安全条件的专用仓库、专用场地或者专用储存室之外的场所。
无储存经营许可的场所限制
-/
-- 无储存经营许可的场所限制。仅判断首句禁令，专用设施限原文三类，供货或用户单位及安全条件须已核实。
def licensedLocation_b5167ffa0dff_24 (licenseWithoutStorage supplierOrUser compliant dedicatedFacility : Bool)  : Bool :=
  licenseWithoutStorage && !(supplierOrUser && compliant && dedicatedFacility)
theorem rule_b5167ffa0dff_24 : licensedLocation_b5167ffa0dff_24 true false true true = true ∧ licensedLocation_b5167ffa0dff_24 true true true true = false := by decide
example : licensedLocation_b5167ffa0dff_24 true false true true = true := by decide
example : licensedLocation_b5167ffa0dff_24 true true false true = true := by decide
example : licensedLocation_b5167ffa0dff_24 true true true false = true := by decide
example : licensedLocation_b5167ffa0dff_24 true true true true = false := by decide
example : licensedLocation_b5167ffa0dff_24 false false false false = false := by decide

end LocalLaw.Supplement
