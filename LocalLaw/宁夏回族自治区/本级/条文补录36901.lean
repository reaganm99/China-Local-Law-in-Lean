import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十四条（节选）　农村残疾人、残疾人家庭的未成年子女不承担义务性筹资筹劳费用。
农村义务性筹资筹劳费用豁免
-/
-- 本条不承担费用的情形仅及义务性筹资筹劳，未成年条件作用于子女。
def fundingExemption_fba39083c630_34 (ruralDisabled childInDisabledFamily minor mandatoryContribution : Bool) : Bool :=
  (ruralDisabled || (childInDisabledFamily && minor)) && mandatoryContribution
theorem rule_fba39083c630_34 : fundingExemption_fba39083c630_34 false true true true = true ∧ fundingExemption_fba39083c630_34 false true false true = false := by decide
example : fundingExemption_fba39083c630_34 false true true true = true := by decide
example : fundingExemption_fba39083c630_34 false true false true = false := by decide
example : fundingExemption_fba39083c630_34 false false true true = false := by decide
example : fundingExemption_fba39083c630_34 true false false false = false := by decide

end LocalLaw.Supplement
