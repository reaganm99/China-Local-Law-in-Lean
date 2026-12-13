import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三十八条（节选）　除法律、法规另有规定外，政务服务部门办理政务服务事项不得收取任何费用。
另有规定例外核对
-/
def check_6e673c210492_38 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，政务服务部门办理政务服务事项不得收取任何费用", .law, [.regulation], false⟩
theorem rule_6e673c210492_38 (e : Evidence) :
    review check_6e673c210492_38 e = branch check_6e673c210492_38 ↔ matched check_6e673c210492_38 e :=
  branch_iff check_6e673c210492_38 e
example : tests check_6e673c210492_38 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
