import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第四十九条（节选）　国家机关及其工作人员在公共图书馆管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_50741d75a530_49 : Rule :=
  ⟨"国家机关及其工作人员在公共图书馆管理工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_50741d75a530_49 (e : Evidence) :
    inspectCase check_50741d75a530_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50741d75a530_49.situation = .yes ∧ e.responseScope check_50741d75a530_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50741d75a530_49.branch e = .yes ∧
    e.record check_50741d75a530_49.branch check_50741d75a530_49.response = .yes :=
  documented_iff check_50741d75a530_49 e
example : tests check_50741d75a530_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
