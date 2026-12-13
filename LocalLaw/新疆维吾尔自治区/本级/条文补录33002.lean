import Std

/- 地方条文的局部翻译。只核对本条明列条件，不对个人作法律或医学判断。
   确认权利状态、不能行使权利及主管机关决定均取自外部查证。未明不等同否定，不能只看诊断名称或仅凭羁押作结论。
   涉及村民年龄时以原条所定截止日的实足周岁为准。二元组第一项为选举权，第二项为被选举权。
   羁押期间的分支以原条限定的案件、对象及程序阶段均满足为前提，不推及其他羁押情形。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十六条（节选）　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。依照法律被剥夺政治权利的人除外。
村民选举的年龄门槛与例外
-/
def villageBallot_dbf913d3f972_16 (villager : Bool) (age : Nat) (deprived : Option Bool) : Bool :=
  decide (villager = true ∧ 18 ≤ age ∧ deprived = some false)
theorem rule_dbf913d3f972_16 (v : Bool) (a : Nat) (d : Option Bool) :
    villageBallot_dbf913d3f972_16 v a d = true ↔ v = true ∧ 18 ≤ a ∧ d = some false := by simp [villageBallot_dbf913d3f972_16]
example : villageBallot_dbf913d3f972_16 true 18 (some false) = true := by decide
example : villageBallot_dbf913d3f972_16 true 17 (some false) = false := by decide
example : villageBallot_dbf913d3f972_16 true 18 (some true) = false := by decide
example : villageBallot_dbf913d3f972_16 true 20 none = false := by decide

end LocalLaw.Supplement
