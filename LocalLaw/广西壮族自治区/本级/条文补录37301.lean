import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十九条（节选）　公共数据按照开放类型分为无条件开放、有条件开放和不予开放三种类型。
公共数据开放类型
-/
-- 核对公共数据开放分类标签，未决定具体数据应归何类。未列明项不作扩大推断。
def openingCategory_78b8edc354ce_39 (publicData : Bool) (item : String) : Bool :=
  publicData && (["无条件开放", "有条件开放", "不予开放"] : List String).contains item
theorem rule_78b8edc354ce_39 : openingCategory_78b8edc354ce_39 true "无条件开放" = true ∧ openingCategory_78b8edc354ce_39 false "无条件开放" = false := by decide
example : openingCategory_78b8edc354ce_39 true "无条件开放" = true := by decide
example : openingCategory_78b8edc354ce_39 true "不予开放" = true := by decide
example : openingCategory_78b8edc354ce_39 false "无条件开放" = false := by decide
example : openingCategory_78b8edc354ce_39 true "未列项目" = false := by decide

end LocalLaw.Supplement
