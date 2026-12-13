import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第十七条（节选）　年满十八周岁的中华人民共和国公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。依照法律被剥夺了政治权利的人没有选举权和被选举权。
选举资格年龄及政治权利例外
-/
-- 仅核本条明示的两项权利的共同条件。年龄按周岁，依法剥夺政治权利的事实由外部认定。
def voteAndStand_da67b11b6fa3_17 (citizen : Bool) (age : Nat) (lawfullyDeprived : Bool) : Bool :=
  citizen && decide (18 ≤ age) && !lawfullyDeprived
theorem rule_da67b11b6fa3_17 : voteAndStand_da67b11b6fa3_17 true 18 false = true ∧ voteAndStand_da67b11b6fa3_17 true 17 false = false := by decide
example : voteAndStand_da67b11b6fa3_17 true 18 false = true := by decide
example : voteAndStand_da67b11b6fa3_17 true 17 false = false := by decide
example : voteAndStand_da67b11b6fa3_17 true 18 true = false := by decide
example : voteAndStand_da67b11b6fa3_17 false 19 false = false := by decide

end LocalLaw.Supplement
