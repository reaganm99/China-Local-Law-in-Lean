import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第四十五条（节选）　每年9月5日"中华慈善日"所在周为"上海慈善周"
指定日期所在周的归属
-/
def eventWeek_c72788648042_45 (sameYear : Bool) (weekOf : Nat → Nat → Nat) (candidate : Nat) : Bool :=
  sameYear && decide (candidate = weekOf 9 5)
theorem rule_c72788648042_45 (y : Bool) (w : Nat → Nat → Nat) (n : Nat) :
    eventWeek_c72788648042_45 y w n = true ↔ y = true ∧ n = w 9 5 := by simp [eventWeek_c72788648042_45]
example : eventWeek_c72788648042_45 true (fun a b => a * 100 + b) 905 = true := rfl
example : eventWeek_c72788648042_45 false (fun _ _ => 10) 10 = false := rfl
example : eventWeek_c72788648042_45 true (fun _ _ => 10) 11 = false := rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第八条（节选）　每年11月9日为本市消防活动日
地方活动日的日期和历法
-/
def observed_7fa2c991aff9_8 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 11 ∧ day = 9)
theorem rule_7fa2c991aff9_8 (b : Bool) (month day : Nat) :
    observed_7fa2c991aff9_8 b month day = true ↔ b = false ∧ month = 11 ∧ day = 9 := by
  simp [observed_7fa2c991aff9_8]
example : observed_7fa2c991aff9_8 false 11 9 = true := by decide
example : observed_7fa2c991aff9_8 true 11 9 = false := by decide
example : observed_7fa2c991aff9_8 false 12 9 = false := by decide

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第五条（节选）　每年5月8日"世界红十字日"所在的周为本市"红十字博爱周"
指定日期所在周的归属
-/
def eventWeek_ed8919f13dc8_5 (sameYear : Bool) (weekOf : Nat → Nat → Nat) (candidate : Nat) : Bool :=
  sameYear && decide (candidate = weekOf 5 8)
theorem rule_ed8919f13dc8_5 (y : Bool) (w : Nat → Nat → Nat) (n : Nat) :
    eventWeek_ed8919f13dc8_5 y w n = true ↔ y = true ∧ n = w 5 8 := by simp [eventWeek_ed8919f13dc8_5]
example : eventWeek_ed8919f13dc8_5 true (fun a b => a * 100 + b) 508 = true := rfl
example : eventWeek_ed8919f13dc8_5 false (fun _ _ => 10) 10 = false := rfl
example : eventWeek_ed8919f13dc8_5 true (fun _ _ => 10) 11 = false := rfl

end LocalLaw.Supplement
