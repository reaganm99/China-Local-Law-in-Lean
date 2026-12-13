import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第六十六条（节选）　机动车上道路行驶超过规定时速百分之五十以下的，处200元罚款；
明列前提下的处罚条件及认定核对
-/
def check_01492ff1935c_66 : Rule :=
  ⟨"机动车上道路行驶超过规定时速百分之五十以下的", "处200元罚款", .impose⟩
theorem rule_01492ff1935c_66 (e : Evidence) :
    inspectCase check_01492ff1935c_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01492ff1935c_66.situation = .yes ∧ e.responseScope check_01492ff1935c_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01492ff1935c_66.branch e = .yes ∧
    e.record check_01492ff1935c_66.branch check_01492ff1935c_66.response = .yes :=
  documented_iff check_01492ff1935c_66 e
example : tests check_01492ff1935c_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
