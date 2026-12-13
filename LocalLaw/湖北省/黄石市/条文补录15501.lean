import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第三十六条（节选）　违反本条例第二十二条第一款规定，携犬进入禁止进入场所的，由公安机关责令改正，处50元以上200元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_10b47653f684_36 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，携犬进入禁止进入场所的", "由公安机关责令改正，处50元以上200元以下罚款", .impose⟩
theorem rule_10b47653f684_36 (e : Evidence) :
    inspectCase check_10b47653f684_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10b47653f684_36.situation = .yes ∧ e.responseScope check_10b47653f684_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10b47653f684_36.branch e = .yes ∧
    e.record check_10b47653f684_36.branch check_10b47653f684_36.response = .yes :=
  documented_iff check_10b47653f684_36 e
example : tests check_10b47653f684_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第三十二条（节选）　违反本条例第十二条规定，驾驶未登记上牌的电动自行车上道路行驶的，由公安机关交通管理部门处警告或者50元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0f57e5f208ac_32 : Rule :=
  ⟨"违反本条例第十二条规定，驾驶未登记上牌的电动自行车上道路行驶的", "由公安机关交通管理部门处警告或者50元罚款", .impose⟩
theorem rule_0f57e5f208ac_32 (e : Evidence) :
    inspectCase check_0f57e5f208ac_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f57e5f208ac_32.situation = .yes ∧ e.responseScope check_0f57e5f208ac_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f57e5f208ac_32.branch e = .yes ∧
    e.record check_0f57e5f208ac_32.branch check_0f57e5f208ac_32.response = .yes :=
  documented_iff check_0f57e5f208ac_32 e
example : tests check_0f57e5f208ac_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第三十三条（节选）　违反本条例第十五条规定，驾驶未办理临时通行号牌的电动自行车上道路行驶的，由公安机关交通管理部门处警告或者50元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0f57e5f208ac_33 : Rule :=
  ⟨"违反本条例第十五条规定，驾驶未办理临时通行号牌的电动自行车上道路行驶的", "由公安机关交通管理部门处警告或者50元罚款", .impose⟩
theorem rule_0f57e5f208ac_33 (e : Evidence) :
    inspectCase check_0f57e5f208ac_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f57e5f208ac_33.situation = .yes ∧ e.responseScope check_0f57e5f208ac_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f57e5f208ac_33.branch e = .yes ∧
    e.record check_0f57e5f208ac_33.branch check_0f57e5f208ac_33.response = .yes :=
  documented_iff check_0f57e5f208ac_33 e
example : tests check_0f57e5f208ac_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第三十五条（节选）　违反本条例第二十四条第一项、第三项规定，电动自行车驾乘人员未按照规定佩戴安全头盔或者驾驶电动自行车超速行驶的，由公安机关交通管理部门处警告或者20元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0f57e5f208ac_35 : Rule :=
  ⟨"违反本条例第二十四条第一项、第三项规定，电动自行车驾乘人员未按照规定佩戴安全头盔或者驾驶电动自行车超速行驶的", "由公安机关交通管理部门处警告或者20元罚款", .impose⟩
theorem rule_0f57e5f208ac_35 (e : Evidence) :
    inspectCase check_0f57e5f208ac_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f57e5f208ac_35.situation = .yes ∧ e.responseScope check_0f57e5f208ac_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f57e5f208ac_35.branch e = .yes ∧
    e.record check_0f57e5f208ac_35.branch check_0f57e5f208ac_35.response = .yes :=
  documented_iff check_0f57e5f208ac_35 e
example : tests check_0f57e5f208ac_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
