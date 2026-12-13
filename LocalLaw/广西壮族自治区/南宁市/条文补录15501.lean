import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第二十六条（节选）　违反本条例第十四条规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3e0acf13b01c_26 : Rule :=
  ⟨"违反本条例第十四条规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_3e0acf13b01c_26 (e : Evidence) :
    inspectCase check_3e0acf13b01c_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e0acf13b01c_26.situation = .yes ∧ e.responseScope check_3e0acf13b01c_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e0acf13b01c_26.branch e = .yes ∧
    e.record check_3e0acf13b01c_26.branch check_3e0acf13b01c_26.response = .yes :=
  documented_iff check_3e0acf13b01c_26 e
example : tests check_3e0acf13b01c_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十九条（节选）　违反本条例第二十三条第六项、第七项规定，行经人行横道遇行人正在通过时未停车让行，或者从人行横道通过路口、路段时未主动避让行人的，由公安机关交通管理部门责令改正，处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_35a80e532b79_39 : Rule :=
  ⟨"违反本条例第二十三条第六项、第七项规定，行经人行横道遇行人正在通过时未停车让行，或者从人行横道通过路口、路段时未主动避让行人的", "由公安机关交通管理部门责令改正，处二十元罚款", .impose⟩
theorem rule_35a80e532b79_39 (e : Evidence) :
    inspectCase check_35a80e532b79_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35a80e532b79_39.situation = .yes ∧ e.responseScope check_35a80e532b79_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35a80e532b79_39.branch e = .yes ∧
    e.record check_35a80e532b79_39.branch check_35a80e532b79_39.response = .yes :=
  documented_iff check_35a80e532b79_39 e
example : tests check_35a80e532b79_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第四十条（节选）　违反本条例第二十一条第二款、第三款规定，过渡期满或者号牌已被注销仍继续上道路行驶的，由公安机关交通管理部门对驾驶人处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_35a80e532b79_40 : Rule :=
  ⟨"违反本条例第二十一条第二款、第三款规定，过渡期满或者号牌已被注销仍继续上道路行驶的", "由公安机关交通管理部门对驾驶人处五十元罚款", .impose⟩
theorem rule_35a80e532b79_40 (e : Evidence) :
    inspectCase check_35a80e532b79_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35a80e532b79_40.situation = .yes ∧ e.responseScope check_35a80e532b79_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35a80e532b79_40.branch e = .yes ∧
    e.record check_35a80e532b79_40.branch check_35a80e532b79_40.response = .yes :=
  documented_iff check_35a80e532b79_40 e
example : tests check_35a80e532b79_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第四十二条（节选）　违反本条例第二十五条第二款规定，电动自行车驾驶人或者乘坐人未佩戴安全头盔的，由公安机关交通管理部门对电动自行车驾驶人或者乘坐人处警告或者二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_35a80e532b79_42 : Rule :=
  ⟨"违反本条例第二十五条第二款规定，电动自行车驾驶人或者乘坐人未佩戴安全头盔的", "由公安机关交通管理部门对电动自行车驾驶人或者乘坐人处警告或者二十元罚款", .impose⟩
theorem rule_35a80e532b79_42 (e : Evidence) :
    inspectCase check_35a80e532b79_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35a80e532b79_42.situation = .yes ∧ e.responseScope check_35a80e532b79_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35a80e532b79_42.branch e = .yes ∧
    e.record check_35a80e532b79_42.branch check_35a80e532b79_42.response = .yes :=
  documented_iff check_35a80e532b79_42 e
example : tests check_35a80e532b79_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
