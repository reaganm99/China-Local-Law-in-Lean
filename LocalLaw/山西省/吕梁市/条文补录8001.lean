import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第三十九条（节选）　决定另聘的，按照本条例第三十条的规定进行，在合同期限届满前六十日书面通知原物业服务人，合同另有约定的除外。
另有约定例外核对
-/
def check_704841aea4cf_39 : Rule :=
  ⟨"决定另聘的，按照本条例第三十条的规定进行，在合同期限届满前六十日书面通知原物业服务人，", "合同另有约定", "的除外", .agreement, [], false⟩
theorem rule_704841aea4cf_39 (e : Evidence) :
    review check_704841aea4cf_39 e = branch check_704841aea4cf_39 ↔ matched check_704841aea4cf_39 e :=
  branch_iff check_704841aea4cf_39 e
example : tests check_704841aea4cf_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
