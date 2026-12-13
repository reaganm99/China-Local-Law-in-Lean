import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第二十七条（节选）　公安、交通运输、城市管理等相关部门及其工作人员在文明行为促进活动中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_2555d66fe92e_27 : Rule :=
  ⟨"公安、交通运输、城市管理等相关部门及其工作人员在文明行为促进活动中滥用职权、徇私舞弊、玩忽职守的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_2555d66fe92e_27 (e : Evidence) :
    inspectCase check_2555d66fe92e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2555d66fe92e_27.situation = .yes ∧ e.responseScope check_2555d66fe92e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2555d66fe92e_27.branch e = .yes ∧
    e.record check_2555d66fe92e_27.branch check_2555d66fe92e_27.response = .yes :=
  documented_iff check_2555d66fe92e_27 e
example : tests check_2555d66fe92e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第二十四条（节选）　违反本条例第六条第一项规定，驾驶拼装的电动车上道路行驶的，由公安机关交通管理部门责令改正，处五十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_4128eb28702e_24 : Rule :=
  ⟨"违反本条例第六条第一项规定，驾驶拼装的电动车上道路行驶的", "由公安机关交通管理部门责令改正，处五十元罚款", .impose⟩
theorem rule_4128eb28702e_24 (e : Evidence) :
    inspectCase check_4128eb28702e_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4128eb28702e_24.situation = .yes ∧ e.responseScope check_4128eb28702e_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4128eb28702e_24.branch e = .yes ∧
    e.record check_4128eb28702e_24.branch check_4128eb28702e_24.response = .yes :=
  documented_iff check_4128eb28702e_24 e
example : tests check_4128eb28702e_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第二十五条（节选）　违反本条例第七条第一款规定，驾驶未经登记的电动自行车上道路行驶的，由公安机关交通管理部门责令补办登记手续，并处三十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_4128eb28702e_25 : Rule :=
  ⟨"违反本条例第七条第一款规定，驾驶未经登记的电动自行车上道路行驶的", "由公安机关交通管理部门责令补办登记手续，并处三十元罚款", .impose⟩
theorem rule_4128eb28702e_25 (e : Evidence) :
    inspectCase check_4128eb28702e_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4128eb28702e_25.situation = .yes ∧ e.responseScope check_4128eb28702e_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4128eb28702e_25.branch e = .yes ∧
    e.record check_4128eb28702e_25.branch check_4128eb28702e_25.response = .yes :=
  documented_iff check_4128eb28702e_25 e
example : tests check_4128eb28702e_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第二十六条（节选）　违反本条例第十二条第一款和第二款规定，不按照规定悬挂电动车号牌、临时通行标志或者故意遮挡、污损电动车号牌、临时通行标志的，由公安机关交通管理部门责令改正，处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4128eb28702e_26 : Rule :=
  ⟨"违反本条例第十二条第一款和第二款规定，不按照规定悬挂电动车号牌、临时通行标志或者故意遮挡、污损电动车号牌、临时通行标志的", "由公安机关交通管理部门责令改正，处二十元罚款", .impose⟩
theorem rule_4128eb28702e_26 (e : Evidence) :
    inspectCase check_4128eb28702e_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4128eb28702e_26.situation = .yes ∧ e.responseScope check_4128eb28702e_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4128eb28702e_26.branch e = .yes ∧
    e.record check_4128eb28702e_26.branch check_4128eb28702e_26.response = .yes :=
  documented_iff check_4128eb28702e_26 e
example : tests check_4128eb28702e_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
