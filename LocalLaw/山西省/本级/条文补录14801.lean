import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第九条（节选）　每年4月30日为本省道路交通安全日。
逐年活动日期核对
-/
def check_4729a5747ba5_9 : Rule :=
  ⟨"每年4月30日为本省道路交通安全日。", .day, 4, 30, 0⟩
theorem rule_4729a5747ba5_9 (c : Calendar) (offset : Int) :
    within check_4729a5747ba5_9 c offset = some true ↔
      ∃ a b, window check_4729a5747ba5_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_4729a5747ba5_9 c offset
example : tests check_4729a5747ba5_9 (29) 30 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第七条（节选）　每年六月第二周为平遥古城保护宣传周。
逐年活动指定周核对
-/
def check_5b7b12dccc7e_7 : Rule :=
  ⟨"每年六月第二周为平遥古城保护宣传周。", .nth, 6, 0, 2⟩
theorem rule_5b7b12dccc7e_7 (c : Calendar) (offset : Int) :
    within check_5b7b12dccc7e_7 c offset = some true ↔
      ∃ a b, window check_5b7b12dccc7e_7 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_5b7b12dccc7e_7 c offset
example : tests check_5b7b12dccc7e_7 (7) 14 =
    [some false, some true, some true, some false, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
