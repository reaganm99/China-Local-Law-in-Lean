import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第三十八条（节选）　相关主管部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_edc6d03ca419_38 : Rule :=
  ⟨"相关主管部门及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_edc6d03ca419_38 (e : Evidence) :
    inspectCase check_edc6d03ca419_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edc6d03ca419_38.situation = .yes ∧ e.responseScope check_edc6d03ca419_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edc6d03ca419_38.branch e = .yes ∧
    e.record check_edc6d03ca419_38.branch check_edc6d03ca419_38.response = .yes :=
  documented_iff check_edc6d03ca419_38 e
example : tests check_edc6d03ca419_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第二十七条（节选）　旅游主管部门和有关部门的工作人员在履行监督管理职责中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_8aa33b648334_27 : Rule :=
  ⟨"旅游主管部门和有关部门的工作人员在履行监督管理职责中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_8aa33b648334_27 (e : Evidence) :
    inspectCase check_8aa33b648334_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8aa33b648334_27.situation = .yes ∧ e.responseScope check_8aa33b648334_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8aa33b648334_27.branch e = .yes ∧
    e.record check_8aa33b648334_27.branch check_8aa33b648334_27.response = .yes :=
  documented_iff check_8aa33b648334_27 e
example : tests check_8aa33b648334_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
