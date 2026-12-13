import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十七条（节选）　引入社会资本建设运行的公共排水设施在项目特许经营期满或者项目终止后，参照本条例第十六条规定办理资产移交手续，合同双方另有约定的除外。
另有约定例外核对
-/
def check_667813961dc9_17 : Rule :=
  ⟨"引入社会资本建设运行的公共排水设施在项目特许经营期满或者项目终止后，参照本条例第十六条规定办理资产移交手续，", "合同双方另有约定", "的除外", .agreement, [], false⟩
theorem rule_667813961dc9_17 (e : Evidence) :
    review check_667813961dc9_17 e = branch check_667813961dc9_17 ↔ matched check_667813961dc9_17 e :=
  branch_iff check_667813961dc9_17 e
example : tests check_667813961dc9_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
