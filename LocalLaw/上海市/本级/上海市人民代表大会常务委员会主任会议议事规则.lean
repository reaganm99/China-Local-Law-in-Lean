import Std

/- 《上海市人民代表大会常务委员会主任会议议事规则》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
-/

namespace LocalLaw.«上海市».«上海市人民代表大会常务委员会主任会议议事规则»

/- 原文
第九条　主任会议根据需要不定期召开，必须有全体成员的过半数出席始得举行。
-/

/- 主任会议的出席人数门槛。出席人数必须严格超过全体成员人数的一半。 -/
def meetsAttendanceQuorum (total attending : Nat) : Prop :=
  total < 2 * attending

theorem exactlyHalfFailsQuorum (half : Nat) :
    ¬ meetsAttendanceQuorum (2 * half) half :=
  Nat.lt_irrefl _

example : meetsAttendanceQuorum 8 5 := by
  unfold meetsAttendanceQuorum
  decide

example : ¬ meetsAttendanceQuorum 8 4 := by
  unfold meetsAttendanceQuorum
  decide

end LocalLaw.«上海市».«上海市人民代表大会常务委员会主任会议议事规则»
