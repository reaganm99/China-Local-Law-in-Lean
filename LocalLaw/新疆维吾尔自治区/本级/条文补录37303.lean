import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十五条（节选）　行政执法监督主要包括：行政执法重要制度落实情况、行政执法责任制落实情况、严格规范公正文明执法情况，以及依法应当监督的其他内容。
行政执法监督事项的明示范围
-/
-- 核对行政执法监督列明的三项，其他依法纳入的事项另核。未列明项不作扩大推断。
def reviewItems_a1852eeacfb2_15 (administrativeReview : Bool) (item : String) : Bool :=
  administrativeReview && (["行政执法重要制度落实情况", "行政执法责任制落实情况", "严格规范公正文明执法情况"] : List String).contains item
theorem rule_a1852eeacfb2_15 : reviewItems_a1852eeacfb2_15 true "行政执法重要制度落实情况" = true ∧ reviewItems_a1852eeacfb2_15 false "行政执法重要制度落实情况" = false := by decide
example : reviewItems_a1852eeacfb2_15 true "行政执法重要制度落实情况" = true := by decide
example : reviewItems_a1852eeacfb2_15 true "严格规范公正文明执法情况" = true := by decide
example : reviewItems_a1852eeacfb2_15 false "行政执法重要制度落实情况" = false := by decide
example : reviewItems_a1852eeacfb2_15 true "未列项目" = false := by decide

end LocalLaw.Supplement
