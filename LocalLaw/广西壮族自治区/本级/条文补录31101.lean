import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第九条（节选）　每年3月5日为广西志愿者日
地方活动日的日期和历法
-/
def observed_36cb7aec25a5_9 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 3 ∧ day = 5)
theorem rule_36cb7aec25a5_9 (b : Bool) (month day : Nat) :
    observed_36cb7aec25a5_9 b month day = true ↔ b = false ∧ month = 3 ∧ day = 5 := by
  simp [observed_36cb7aec25a5_9]
example : observed_36cb7aec25a5_9 false 3 5 = true := by decide
example : observed_36cb7aec25a5_9 true 3 5 = false := by decide
example : observed_36cb7aec25a5_9 false 4 5 = false := by decide

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第六条（节选）　每年的9月为自治区野生动物保护宣传月
地方活动月的月份和历法
-/
def observed_f0b12360e673_6 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 9)
theorem rule_f0b12360e673_6 (b : Bool) (month : Nat) :
    observed_f0b12360e673_6 b month = true ↔ b = false ∧ month = 9 := by
  simp [observed_f0b12360e673_6]
example : observed_f0b12360e673_6 false 9 = true := by decide
example : observed_f0b12360e673_6 true 9 = false := by decide
example : observed_f0b12360e673_6 false 10 = false := by decide

end LocalLaw.Supplement
