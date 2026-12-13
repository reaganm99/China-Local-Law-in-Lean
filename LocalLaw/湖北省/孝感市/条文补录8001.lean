import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第三十二条（节选）　决定解聘的，应当提前六十日书面通知物业服务企业，但是合同对通知期限另有约定的除外。
另有约定例外核对
-/
def check_da7643d3e17b_32 : Rule :=
  ⟨"决定解聘的，应当提前六十日书面通知物业服务企业，但是", "合同对通知期限另有约定", "的除外", .agreement, [], false⟩
theorem rule_da7643d3e17b_32 (e : Evidence) :
    review check_da7643d3e17b_32 e = branch check_da7643d3e17b_32 ↔ matched check_da7643d3e17b_32 e :=
  branch_iff check_da7643d3e17b_32 e
example : tests check_da7643d3e17b_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
