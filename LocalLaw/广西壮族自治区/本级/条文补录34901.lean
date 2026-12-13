import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十一条（节选）　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
社区与村民的年龄及其他条件
-/
-- 以正式选举日为截止日。核对同一村民两项选举权的共同条件。
def villageRights_94fa0fd9c1e6_11 (villager : Bool) (age : Nat) (deprived : Option Bool) : Bool :=
  decide (villager = true ∧ 18 ≤ age ∧ deprived = some false)
theorem rule_94fa0fd9c1e6_11 (n : Nat) : villageRights_94fa0fd9c1e6_11 true n (some true) = false := by simp [villageRights_94fa0fd9c1e6_11]
example : villageRights_94fa0fd9c1e6_11 true 18 (some false) = true := by decide
example : villageRights_94fa0fd9c1e6_11 true 17 (some false) = false := by decide
example : villageRights_94fa0fd9c1e6_11 true 18 none = false := by decide

end LocalLaw.Supplement
