import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十七条（节选）　法律、行政法规另有规定的从其规定。
另有规定援引核对
-/
def check_ad12079c27ff_17 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的从其规定", .law, [.administrative], true⟩
theorem rule_ad12079c27ff_17 (e : Evidence) :
    review check_ad12079c27ff_17 e = branch check_ad12079c27ff_17 ↔ matched check_ad12079c27ff_17 e :=
  branch_iff check_ad12079c27ff_17 e
example : tests check_ad12079c27ff_17 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
