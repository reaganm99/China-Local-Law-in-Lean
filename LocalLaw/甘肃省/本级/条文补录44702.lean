import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十四条（节选）　鼠疫疫情按照应急预案完成控制应急处理工作，连续九日无继发病例，应急指挥部可提交终止疫情的建议，按照鼠疫控制应急预案规定的程序，终止疫情应急处理工作。
提交终止建议的时间与程序前提
-/
-- 提交终止建议的时间与程序前提。限应急指挥部已按预案完成所列工作后，核对连续无继发病例满九日的条件，仅允许提交建议，非自动终止。
def terminationProposal_56fc0a052800_24 (planWorkComplete : Bool) (successiveDays : Nat) : Bool :=
  planWorkComplete && decide (9 ≤ successiveDays)
theorem rule_56fc0a052800_24 : terminationProposal_56fc0a052800_24 true 9 = true ∧ terminationProposal_56fc0a052800_24 true 8 = false := by decide
example : terminationProposal_56fc0a052800_24 true 9 = true := by decide
example : terminationProposal_56fc0a052800_24 true 10 = true := by decide
example : terminationProposal_56fc0a052800_24 true 8 = false := by decide
example : terminationProposal_56fc0a052800_24 false 9 = false := by decide

end LocalLaw.Supplement
