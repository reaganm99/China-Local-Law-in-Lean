import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第四十五条（节选）　违反本条例第三十九条第一款第一项至第三项有关规定，未规范停车的，由公安机关交通管理部门责令改正，处一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ca3aba27e2bb_45 : Rule :=
  ⟨"违反本条例第三十九条第一款第一项至第三项有关规定，未规范停车的", "由公安机关交通管理部门责令改正，处一百元罚款", .impose⟩
theorem rule_ca3aba27e2bb_45 (e : Evidence) :
    inspectCase check_ca3aba27e2bb_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ca3aba27e2bb_45.situation = .yes ∧ e.responseScope check_ca3aba27e2bb_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ca3aba27e2bb_45.branch e = .yes ∧
    e.record check_ca3aba27e2bb_45.branch check_ca3aba27e2bb_45.response = .yes :=
  documented_iff check_ca3aba27e2bb_45 e
example : tests check_ca3aba27e2bb_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第四十七条（节选）　城市管理、自然资源、住房和城乡建设、公安机关交通管理、发展和改革、市场监督管理、消防救援、人防等部门及其工作人员，在机动车停车场规划、建设、经营和管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_ca3aba27e2bb_47 : Rule :=
  ⟨"城市管理、自然资源、住房和城乡建设、公安机关交通管理、发展和改革、市场监督管理、消防救援、人防等部门及其工作人员，在机动车停车场规划、建设、经营和管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的", "依法给予处分", .discipline⟩
theorem rule_ca3aba27e2bb_47 (e : Evidence) :
    inspectCase check_ca3aba27e2bb_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ca3aba27e2bb_47.situation = .yes ∧ e.responseScope check_ca3aba27e2bb_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ca3aba27e2bb_47.branch e = .yes ∧
    e.record check_ca3aba27e2bb_47.branch check_ca3aba27e2bb_47.response = .yes :=
  documented_iff check_ca3aba27e2bb_47 e
example : tests check_ca3aba27e2bb_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
