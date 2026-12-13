import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十条（节选）　鼠疫应急反应等级的确认：特别重大鼠疫疫情（Ⅰ级）由国家卫生计生行政部门予以确认；重大鼠疫疫情（Ⅱ级）由省卫生计生行政部门予以确认，或者报国家卫生计生行政部门予以确认；较大鼠疫疫情（Ⅲ级）由市（州）卫生计生行政部门予以确认，或者报省卫生计生行政部门予以确认；一般鼠疫疫情（Ⅳ级）由县（市、区）卫生计生行政部门予以确认，或者报市（州）卫生计生行政部门予以确认。
应急反应等级与行政确认权限
-/
-- 应急反应等级与行政确认权限。等级按一至四输入，卫生计生行政部门依国家、省、市州、县市区编码一至四，二至四级另有上报上一级确认路径，不判定事件级别。
def epidemicAuthority_56fc0a052800_20 (reportedUp : Bool) (grade authority : Nat) : Bool :=
  decide (1 ≤ grade ∧ grade ≤ 4) && (if reportedUp then decide (2 ≤ grade) && authority + 1 == grade else authority == grade)
theorem rule_56fc0a052800_20 : epidemicAuthority_56fc0a052800_20 false 1 1 = true ∧ epidemicAuthority_56fc0a052800_20 false 0 0 = false := by decide
example : epidemicAuthority_56fc0a052800_20 false 1 1 = true := by decide
example : epidemicAuthority_56fc0a052800_20 false 2 2 = true := by decide
example : epidemicAuthority_56fc0a052800_20 false 3 3 = true := by decide
example : epidemicAuthority_56fc0a052800_20 false 4 4 = true := by decide
example : epidemicAuthority_56fc0a052800_20 true 2 1 = true := by decide
example : epidemicAuthority_56fc0a052800_20 true 3 2 = true := by decide
example : epidemicAuthority_56fc0a052800_20 true 4 3 = true := by decide
example : epidemicAuthority_56fc0a052800_20 false 0 0 = false := by decide
example : epidemicAuthority_56fc0a052800_20 false 5 5 = false := by decide
example : epidemicAuthority_56fc0a052800_20 true 1 0 = false := by decide
example : epidemicAuthority_56fc0a052800_20 true 4 2 = false := by decide
example : epidemicAuthority_56fc0a052800_20 false 2 1 = false := by decide
example : epidemicAuthority_56fc0a052800_20 true 2 2 = false := by decide

end LocalLaw.Supplement
