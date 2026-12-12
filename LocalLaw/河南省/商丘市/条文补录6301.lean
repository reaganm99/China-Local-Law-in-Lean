import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十六条（节选）　供水、供电、供气、供热等公用企事业单位，应当按照规定向社会公开服务标准、服务流程、办理时限、资费标准等信息，
明示办理依据核对
-/
def check_fb1d9cc573bc_16 : Rule :=
  ⟨"供水、供电、供气、供热等公用企事业单位，应当", false, "按照规定", "向社会公开服务标准、服务流程、办理时限、资费标准等信息", .rules, false⟩
theorem rule_fb1d9cc573bc_16 (e : Evidence) :
    review check_fb1d9cc573bc_16 e = .met ↔ observed check_fb1d9cc573bc_16 e :=
  met_iff check_fb1d9cc573bc_16 e
example : tests check_fb1d9cc573bc_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
