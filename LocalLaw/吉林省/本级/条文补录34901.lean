import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五十条（节选）　享受最低生活保障待遇的老年人、分散供养的“五保”老年人以及七十周岁以上的老年人不承担公益事业筹资义务。
社区与村民的年龄及其他条件
-/
def exemptFromRaising_d20e77ef9e0b_50 (older minimumSupport dispersedFiveGuarantees : Bool) (age : Nat) : Bool :=
  older && (minimumSupport || dispersedFiveGuarantees || decide (70 ≤ age))
theorem rule_d20e77ef9e0b_50 (n : Nat) : exemptFromRaising_d20e77ef9e0b_50 true false false n = true ↔ 70 ≤ n := by simp [exemptFromRaising_d20e77ef9e0b_50]
example : exemptFromRaising_d20e77ef9e0b_50 true false false 70 = true := by decide
example : exemptFromRaising_d20e77ef9e0b_50 true false false 69 = false := by decide
example : exemptFromRaising_d20e77ef9e0b_50 true true false 69 = true := by decide

end LocalLaw.Supplement
