import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第二十五条（节选）　企业发生的职工教育经费支出，除国家另有规定外，不超过工资薪金总额2.5%的部分，准予扣除；超过部分，准予在以后纳税年度结转扣除。
教育经费扣除及超额结转
-/
-- 两项分别为可扣除部分和可结转部分，以原单位的四十分之一表示，保留分数，不另作舍入。
def educationCarry_0eb8de38e23c_25 (nationalOverride : Bool) (wages spent : Nat) : Option (Nat × Nat) :=
  if nationalOverride then none else some (min wages (40*spent), 40*spent - wages)
theorem rule_0eb8de38e23c_25 (w s : Nat) (h : 40*s ≤ w) :
    educationCarry_0eb8de38e23c_25 false w s = some (40*s, 0) := by simp [educationCarry_0eb8de38e23c_25, Nat.min_eq_right h, Nat.sub_eq_zero_of_le h]
example : educationCarry_0eb8de38e23c_25 false 4000 100 = some (4000,0) := by decide
example : educationCarry_0eb8de38e23c_25 false 4000 101 = some (4000,40) := by decide
example : educationCarry_0eb8de38e23c_25 true 4000 100 = none := by decide

end LocalLaw.Supplement
