import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第四十五条（节选）　县级以上人民政府林业行政主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_3449659e2555_45 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_3449659e2555_45 (e : Evidence) :
    inspectCase check_3449659e2555_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3449659e2555_45.situation = .yes ∧ e.responseScope check_3449659e2555_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3449659e2555_45.branch e = .yes ∧
    e.record check_3449659e2555_45.branch check_3449659e2555_45.response = .yes :=
  documented_iff check_3449659e2555_45 e
example : tests check_3449659e2555_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
