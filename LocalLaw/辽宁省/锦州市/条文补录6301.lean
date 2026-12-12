import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十六条（节选）　发生森林火灾，市、县（市、区）人民政府森林防火指挥机构应当按照规定立即启动森林火灾应急预案，
明示办理依据核对
-/
def check_05dff3cf953a_16 : Rule :=
  ⟨"发生森林火灾，市、县（市、区）人民政府森林防火指挥机构应当", false, "按照规定", "立即启动森林火灾应急预案", .rules, false⟩
theorem rule_05dff3cf953a_16 (e : Evidence) :
    review check_05dff3cf953a_16 e = .met ↔ observed check_05dff3cf953a_16 e :=
  met_iff check_05dff3cf953a_16 e
example : tests check_05dff3cf953a_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
