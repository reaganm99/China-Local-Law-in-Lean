import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十条（节选）　确有剩余的，可对外进行销售，由县（市、区）人民政府纳入公共资源交易平台，销售收益全部用于本辖区内生态修复，涉及社会投资主体承担修复工程的，应当保障其合理收益。
条件与行为同案核对
-/
def check_8b5312fe23c7_20 : Rule :=
  ⟨"确有剩余的，可对外进行销售，由县（市、区）人民政府纳入公共资源交易平台，销售收益全部用于本辖区内生态修复，涉及社会投资主体承担修复工程", .condition, .duty, "保障其合理收益"⟩
theorem rule_8b5312fe23c7_20 (e : Evidence) :
    review check_8b5312fe23c7_20 e = present check_8b5312fe23c7_20.mode ↔ matched check_8b5312fe23c7_20 e :=
  present_iff check_8b5312fe23c7_20 e
example : tests check_8b5312fe23c7_20 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
