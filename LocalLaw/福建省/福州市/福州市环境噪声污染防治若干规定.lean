import Std

/- 《福州市环境噪声污染防治若干规定》
福州市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
-/

namespace LocalLaw.«福建省».«福州市».«福州市环境噪声污染防治若干规定»

/- 原文
第二十条　本规定下列用语的含义是：
（一）“噪声敏感建筑物”：是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物。
（二）“午间”：是指十二时至十四时三十分。
（三）“夜间”：是指二十二时至次日六时。
-/

/- 午间夜间及噪声敏感建筑。午间十二时至十四时三十分，夜间二十二时至次日六时；条列需保持安静的建筑属于敏感建筑 -/
def fuzhouMidday (minutesSinceMidnight : Nat) : Bool :=
  decide (720 ≤ minutesSinceMidnight ∧ minutesSinceMidnight < 870)

def fuzhouNight (minutesSinceMidnight : Nat) : Bool :=
  decide (minutesSinceMidnight < 360 ∨ (1320 ≤ minutesSinceMidnight ∧ minutesSinceMidnight < 1440))

def noiseSensitiveBuilding (listedBuildingUse requiresQuiet : Bool) : Bool :=
  listedBuildingUse && requiresQuiet

theorem fuzhouNoiseTimeBoundaries :
    fuzhouMidday 720 = true ∧ fuzhouMidday 870 = false ∧
    fuzhouNight 1320 = true ∧ fuzhouNight 360 = false := by decide

example : fuzhouNight 0 = true := by decide
example : fuzhouNight 1319 = false := by decide

end LocalLaw.«福建省».«福州市».«福州市环境噪声污染防治若干规定»
