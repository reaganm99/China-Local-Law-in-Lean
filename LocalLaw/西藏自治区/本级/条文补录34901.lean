import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第十七条（节选）　居民会议由本居住地区全体18周岁以上的居民组成，居民代表会议由每户或联户派代表组成。
社区与村民的年龄及其他条件
-/
-- 核对居民会议成员，不向居民代表会议移用年龄条件。
def residentMeeting_67c994c5df06_17 (resident : Bool) (age : Nat) : Bool := resident && decide (18 ≤ age)
theorem rule_67c994c5df06_17 (a : Nat) : residentMeeting_67c994c5df06_17 true a = true ↔ 18 ≤ a := by simp [residentMeeting_67c994c5df06_17]
example : residentMeeting_67c994c5df06_17 true 18 = true := by decide
example : residentMeeting_67c994c5df06_17 true 17 = false := by decide
example : residentMeeting_67c994c5df06_17 false 20 = false := by decide

end LocalLaw.Supplement
