import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第十五条（节选）　法人股、社会个人股为优先股。优先股按约定股利率先于普通股取得股利，优先股股东不参与企业管理，无表决权。
优先股股东表决与管理限制
-/
-- 只核对明列两种优先股的管理及表决限制，股利顺位与股利率另核。
def preferredShares_10fc39ce3a38_15 (share : String) (participates canVote : Bool) : Bool :=
  (share == "法人股" || share == "社会个人股") && !participates && !canVote
theorem rule_10fc39ce3a38_15 : preferredShares_10fc39ce3a38_15 "法人股" false false = true ∧ preferredShares_10fc39ce3a38_15 "法人股" true false = false := by decide
example : preferredShares_10fc39ce3a38_15 "法人股" false false = true := by decide
example : preferredShares_10fc39ce3a38_15 "社会个人股" false false = true := by decide
example : preferredShares_10fc39ce3a38_15 "法人股" true false = false := by decide
example : preferredShares_10fc39ce3a38_15 "社会个人股" false true = false := by decide
example : preferredShares_10fc39ce3a38_15 "普通股" false false = false := by decide

end LocalLaw.Supplement
