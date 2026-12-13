import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十五条（节选）　因养殖、科学研究等特殊需要采捞、收购、运输的，应当经西凉湖综合管理执法机构同意，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_d9d13e4a2565_15 : Rule :=
  ⟨"因养殖、科学研究等特殊需要采捞、收购、运输的，应当经西凉湖综合管理执法机构同意，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_d9d13e4a2565_15 (e : Evidence) :
    review check_d9d13e4a2565_15 e = branch check_d9d13e4a2565_15 ↔ matched check_d9d13e4a2565_15 e :=
  branch_iff check_d9d13e4a2565_15 e
example : tests check_d9d13e4a2565_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
