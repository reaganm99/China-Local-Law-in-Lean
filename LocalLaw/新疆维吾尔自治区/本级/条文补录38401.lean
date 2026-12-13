import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十七条（节选）　试验检测机构在公路建设工程项目的同一合同标段中，不得同时接受建设、监理、施工等两个以上单位的试验检测委托。试验检测人员不得同时在两个以上试验检测机构从业。
公路试验检测委托冲突
-/
-- 公路试验检测委托冲突。仅译机构同时接受同一合同标段多个不同单位委托的禁令，按不同委托单位计。
def overlap_296239ff5565_37 (sameContract simultaneous : Bool) (clientCount : Nat) : Bool :=
  sameContract && simultaneous && decide (2 ≤ clientCount)
theorem rule_296239ff5565_37 : overlap_296239ff5565_37 true true 2 = true ∧ overlap_296239ff5565_37 true true 1 = false := by decide
example : overlap_296239ff5565_37 true true 2 = true := by decide
example : overlap_296239ff5565_37 true true 1 = false := by decide
example : overlap_296239ff5565_37 true false 2 = false := by decide
example : overlap_296239ff5565_37 false true 3 = false := by decide

end LocalLaw.Supplement
