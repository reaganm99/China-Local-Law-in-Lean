import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十条（节选）　宾馆饭店实行与一般工业企业同等的用水、用电、用气、用热收费标准。
宾馆饭店公用事业收费标准
-/
-- 比较同一种公用事业项目的收费标准编号，不比较最终账单。
def hotelUtility_590508e1bd80_10 (hotel generalIndustry : Bool) (service : String) (rate industrialRate : Nat) : Bool :=
  hotel && generalIndustry && (["水", "电", "气", "热"] : List String).contains service && rate == industrialRate
theorem rule_590508e1bd80_10 : hotelUtility_590508e1bd80_10 true true "水" 2 2 = true ∧ hotelUtility_590508e1bd80_10 true true "电" 1 3 = false := by decide
example : hotelUtility_590508e1bd80_10 true true "水" 2 2 = true := by decide
example : hotelUtility_590508e1bd80_10 true true "热" 1 1 = true := by decide
example : hotelUtility_590508e1bd80_10 true true "电" 1 3 = false := by decide
example : hotelUtility_590508e1bd80_10 true true "其他" 2 2 = false := by decide
example : hotelUtility_590508e1bd80_10 true false "气" 3 3 = false := by decide

end LocalLaw.Supplement
