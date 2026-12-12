import Std

namespace LocalLaw

/-- 公历日期编码 YYYYMMDD。调用方保证输入为有效日期，目录生成器逐日校验。 -/
def reached (start day : Nat) : Prop := start ≤ day

theorem reached_later {start a b : Nat} (ha : reached start a) (hab : a ≤ b) :
    reached start b := Nat.le_trans ha hab

end LocalLaw
