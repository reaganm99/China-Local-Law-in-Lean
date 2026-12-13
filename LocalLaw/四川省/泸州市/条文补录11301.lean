import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第八条（节选）　每年3月为“泸州白酒历史文化遗产宣传月”，市、县（区）人民政府应当组织开展宣传活动。
逐年活动月份核对
-/
def check_98c468a8704c_8 : Rule :=
  ⟨"每年3月为“泸州白酒历史文化遗产宣传月”，市、县（区）人民政府应当组织开展宣传活动。", .month, 3, 0, 0⟩
theorem rule_98c468a8704c_8 (c : Calendar) (offset : Int) :
    within check_98c468a8704c_8 c offset = some true ↔
      ∃ a b, window check_98c468a8704c_8 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_98c468a8704c_8 c offset
example : tests check_98c468a8704c_8 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
