import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十二条（节选）　自贸试验区海关特殊监管区域与境外之间的管理为一线管理，海关特殊监管区域与境内区外之间的管理为二线管理。
自贸区两类地域关系
-/
-- 自贸区两类地域关系。以海关特殊监管区域为一端，境外对应一线，境内区外对应二线，不涉及具体执行措施。
def customsLine_d2f6b02d9abf_22 (specialZone abroad firstLine : Bool)  : Bool :=
  specialZone && (abroad == firstLine)
theorem rule_d2f6b02d9abf_22 : customsLine_d2f6b02d9abf_22 true true true = true ∧ customsLine_d2f6b02d9abf_22 true false true = false := by decide
example : customsLine_d2f6b02d9abf_22 true true true = true := by decide
example : customsLine_d2f6b02d9abf_22 true false false = true := by decide
example : customsLine_d2f6b02d9abf_22 true false true = false := by decide
example : customsLine_d2f6b02d9abf_22 true true false = false := by decide
example : customsLine_d2f6b02d9abf_22 false true true = false := by decide

end LocalLaw.Supplement
