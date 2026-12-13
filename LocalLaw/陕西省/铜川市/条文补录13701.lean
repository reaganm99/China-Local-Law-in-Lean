import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第五十五条（节选）　有关行政主管部门及其工作人员违反本条例规定，未履行生活垃圾分类管理相应职责，玩忽职守、滥用职权、徇私舞弊的，依法给予政务处分。
处分对象及认定核对
-/
def check_b3e9e3a88205_55 : Rule :=
  ⟨"有关行政主管部门及其工作人员违反本条例规定，未履行生活垃圾分类管理相应职责，玩忽职守、滥用职权、徇私舞弊的", "依法给予政务处分", .discipline⟩
theorem rule_b3e9e3a88205_55 (e : Evidence) :
    inspectCase check_b3e9e3a88205_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3e9e3a88205_55.situation = .yes ∧ e.responseScope check_b3e9e3a88205_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3e9e3a88205_55.branch e = .yes ∧
    e.record check_b3e9e3a88205_55.branch check_b3e9e3a88205_55.response = .yes :=
  documented_iff check_b3e9e3a88205_55 e
example : tests check_b3e9e3a88205_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
