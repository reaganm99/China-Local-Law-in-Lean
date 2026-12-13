import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第十七条（节选）　违反本条例第十条规定，驾驶擅自加大动力、提高速度或者扩大外观尺寸等违反国家安全技术标准的电动自行车上道路行驶的，由公安机关交通管理部门处五十元罚款。
明列前提下的处罚条件及认定核对
-/
def check_9360361b7127_17 : Rule :=
  ⟨"违反本条例第十条规定，驾驶擅自加大动力、提高速度或者扩大外观尺寸等违反国家安全技术标准的电动自行车上道路行驶的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_9360361b7127_17 (e : Evidence) :
    inspectCase check_9360361b7127_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9360361b7127_17.situation = .yes ∧ e.responseScope check_9360361b7127_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9360361b7127_17.branch e = .yes ∧
    e.record check_9360361b7127_17.branch check_9360361b7127_17.response = .yes :=
  documented_iff check_9360361b7127_17 e
example : tests check_9360361b7127_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
