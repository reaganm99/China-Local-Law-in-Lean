import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十条（节选）　漓江干流两岸山地自然地形中的第一层山脊以内或者两岸平地五百米以内及其一级支流两岸二百米以内的森林资源以公益林为主，严格控制使用林地限额。
漓江公益林管理范围
-/
-- 漓江公益林管理范围。仅译干流两岸平地和一级支流两岸，距离从所选河岸起算，不含干流山地。
def riverZone_7f50d9566151_20 (mainPlain primaryTributary : Bool) (meters : Nat) : Bool :=
  (mainPlain && decide (meters ≤ 500)) || (primaryTributary && decide (meters ≤ 200))
theorem rule_7f50d9566151_20 : riverZone_7f50d9566151_20 true false 500 = true ∧ riverZone_7f50d9566151_20 true false 501 = false := by decide
example : riverZone_7f50d9566151_20 true false 500 = true := by decide
example : riverZone_7f50d9566151_20 false true 200 = true := by decide
example : riverZone_7f50d9566151_20 true false 501 = false := by decide
example : riverZone_7f50d9566151_20 false true 201 = false := by decide
example : riverZone_7f50d9566151_20 false false 200 = false := by decide

end LocalLaw.Supplement
