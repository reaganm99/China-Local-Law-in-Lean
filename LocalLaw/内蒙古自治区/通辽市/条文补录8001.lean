import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第四十五条（节选）　本条例规定的行政处罚职权，由市、旗县级城市市容和环境卫生主管部门实施，本条例另有规定的除外；
另有规定例外核对
-/
def check_a49dbf7bc2f6_45 : Rule :=
  ⟨"本条例规定的行政处罚职权，由市、旗县级城市市容和环境卫生主管部门实施，", "本条例另有规定", "的除外", .current, [], false⟩
theorem rule_a49dbf7bc2f6_45 (e : Evidence) :
    review check_a49dbf7bc2f6_45 e = branch check_a49dbf7bc2f6_45 ↔ matched check_a49dbf7bc2f6_45 e :=
  branch_iff check_a49dbf7bc2f6_45 e
example : tests check_a49dbf7bc2f6_45 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted] := by rfl

end LocalLaw.Supplement
