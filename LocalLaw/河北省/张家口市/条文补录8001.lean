import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规另有规定的，按照其规定执行。
另有规定援引核对
-/
def check_6bddf5aebdfd_44 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规另有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_6bddf5aebdfd_44 (e : Evidence) :
    review check_6bddf5aebdfd_44 e = branch check_6bddf5aebdfd_44 ↔ matched check_6bddf5aebdfd_44 e :=
  branch_iff check_6bddf5aebdfd_44 e
example : tests check_6bddf5aebdfd_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
