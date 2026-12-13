import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第三十七条（节选）　热用户应当于每年11月10日之前向供热单位或者供热单位公告委托的收费机构足额缴纳热费，双方对交费时间和方式另有约定的，从其约定。
另有约定援引核对
-/
def check_f0c5a083d1f8_37 : Rule :=
  ⟨"热用户应当于每年11月10日之前向供热单位或者供热单位公告委托的收费机构足额缴纳热费，", "双方对交费时间和方式另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_f0c5a083d1f8_37 (e : Evidence) :
    review check_f0c5a083d1f8_37 e = branch check_f0c5a083d1f8_37 ↔ matched check_f0c5a083d1f8_37 e :=
  branch_iff check_f0c5a083d1f8_37 e
example : tests check_f0c5a083d1f8_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
