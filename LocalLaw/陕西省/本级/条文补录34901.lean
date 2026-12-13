import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十六条（节选）　出售房地产的，房地产的其他共有人、房屋承租人在同等条件下有优先购买的权利，共有人有优先于承租人购买的权利。
同等条件下的购买优先次序
-/
-- 仅比较提出购买且分别满足同等条件的两类主体，不决定房产最终归属。
def preferBuyer_08a127f5685d_16 (sale equalOwner equalTenant : Bool) : Option String :=
  if !sale then none else if equalOwner then some "其他共有人" else if equalTenant then some "承租人" else none
theorem rule_08a127f5685d_16 (t : Bool) : preferBuyer_08a127f5685d_16 true true t = some "其他共有人" := by simp [preferBuyer_08a127f5685d_16]
example : preferBuyer_08a127f5685d_16 true true true = some "其他共有人" := by decide
example : preferBuyer_08a127f5685d_16 true false true = some "承租人" := by decide
example : preferBuyer_08a127f5685d_16 true false false = none := by decide

end LocalLaw.Supplement
