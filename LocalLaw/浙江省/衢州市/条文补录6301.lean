import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第十一条（节选）　市统计、税务部门应当按照规定定期提供区域碳账户建设所需的全市及各县（市、区）生产总值、行业增加值和税收汇总数据。
明示办理依据核对
-/
def check_4d16a80d1738_11 : Rule :=
  ⟨"市统计、税务部门应当", false, "按照规定", "定期提供区域碳账户建设所需的全市及各县（市、区）生产总值、行业增加值和税收汇总数据", .rules, false⟩
theorem rule_4d16a80d1738_11 (e : Evidence) :
    review check_4d16a80d1738_11 e = .met ↔ observed check_4d16a80d1738_11 e :=
  met_iff check_4d16a80d1738_11 e
example : tests check_4d16a80d1738_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
