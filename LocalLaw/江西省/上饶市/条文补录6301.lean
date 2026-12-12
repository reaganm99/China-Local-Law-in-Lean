import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第二十八条（节选）　重要节假日和重大活动期间，景观照明设施应当按照规定开启和关闭。
明示办理依据核对
-/
def check_b173d151d448_28 : Rule :=
  ⟨"重要节假日和重大活动期间，景观照明设施应当", false, "按照规定", "开启和关闭", .rules, false⟩
theorem rule_b173d151d448_28 (e : Evidence) :
    review check_b173d151d448_28 e = .met ↔ observed check_b173d151d448_28 e :=
  met_iff check_b173d151d448_28 e
example : tests check_b173d151d448_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
