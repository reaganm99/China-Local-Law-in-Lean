import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第十五条（节选）　市、县级红军文物保护单位的建设控制地带的划定，分别由市、县级人民政府文物行政主管部门会同住房和城乡建设、自然资源和规划行政主管部门拟定方案，经省人民政府批准后，分别由市、县级人民政府文物行政主管部门会同住房和城乡建设、自然资源和规划行政主管部门划定并公布。
指定事件之后的办理记录
-/
def check_05d6aa0fa83f_15 : Rule :=
  ⟨"市、县级红军文物保护单位的建设控制地带的划定，分别由市、县级人民政府文物行政主管部门会同住房和城乡建设、自然资源和规划行政主管部门拟定方案，经省人民政府批准", "分别由市、县级人民政府文物行政主管部门会同住房和城乡建设、自然资源和规划行政主管部门划定并公布", .after⟩
theorem rule_05d6aa0fa83f_15 (e : Evidence) :
    recordedInPhase check_05d6aa0fa83f_15 e = true ↔ e.sameCase = true ∧
    e.context check_05d6aa0fa83f_15.anchor = .yes ∧ e.occurrence check_05d6aa0fa83f_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_05d6aa0fa83f_15.mode e = true :=
  timing_iff check_05d6aa0fa83f_15 e
example : tests check_05d6aa0fa83f_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
