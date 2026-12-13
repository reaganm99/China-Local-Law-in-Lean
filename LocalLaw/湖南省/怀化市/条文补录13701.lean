import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第二十四条（节选）　违反本条例第九条第一项规定，行人闯红灯、翻越交通护栏、乱穿马路的，依照《中华人民共和国道路交通安全法》等规定进行处理。
处理依据转引核对
-/
def check_14cdf8b422bc_24 : Rule :=
  ⟨"违反本条例第九条第一项规定，行人闯红灯、翻越交通护栏、乱穿马路的", "依照《中华人民共和国道路交通安全法》等规定进行处理", .refer⟩
theorem rule_14cdf8b422bc_24 (e : Evidence) :
    inspectCase check_14cdf8b422bc_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14cdf8b422bc_24.situation = .yes ∧ e.responseScope check_14cdf8b422bc_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14cdf8b422bc_24.branch e = .yes ∧
    e.record check_14cdf8b422bc_24.branch check_14cdf8b422bc_24.response = .yes :=
  documented_iff check_14cdf8b422bc_24 e
example : tests check_14cdf8b422bc_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
