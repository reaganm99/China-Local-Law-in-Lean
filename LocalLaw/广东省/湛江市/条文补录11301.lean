import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第九条（节选）　每年3月为“湛江营商环境宣传月”，市、县（市、区）人民政府及有关部门应当举办专题活动，引导市场主体合法合规经营、依法维护自身合法权益，推动全社会树立优化营商环境的意识。
逐年活动月份核对
-/
def check_5f37970b3d5d_9 : Rule :=
  ⟨"每年3月为“湛江营商环境宣传月”，市、县（市、区）人民政府及有关部门应当举办专题活动，引导市场主体合法合规经营、依法维护自身合法权益，推动全社会树立优化营商环境的意识。", .month, 3, 0, 0⟩
theorem rule_5f37970b3d5d_9 (c : Calendar) (offset : Int) :
    within check_5f37970b3d5d_9 c offset = some true ↔
      ∃ a b, window check_5f37970b3d5d_9 c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_5f37970b3d5d_9 c offset
example : tests check_5f37970b3d5d_9 (0) 31 =
    [some false, some true, some true, some false, none, some true, some true, some true] := by rfl

end LocalLaw.Supplement
