import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第六十四条（节选）　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d442be7e0010_64 : Rule :=
  ⟨"违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_d442be7e0010_64 (e : Evidence) :
    inspectCase check_d442be7e0010_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d442be7e0010_64.situation = .yes ∧ e.responseScope check_d442be7e0010_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d442be7e0010_64.branch e = .yes ∧
    e.record check_d442be7e0010_64.branch check_d442be7e0010_64.response = .yes :=
  documented_iff check_d442be7e0010_64 e
example : tests check_d442be7e0010_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第三十条（节选）　在重污染天气预警期间，违反人民政府发布的预警信息应急措施使用不符合质量标准燃煤的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_80641606b31d_30 : Rule :=
  ⟨"在重污染天气预警期间，违反人民政府发布的预警信息应急措施使用不符合质量标准燃煤的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_80641606b31d_30 (e : Evidence) :
    inspectCase check_80641606b31d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80641606b31d_30.situation = .yes ∧ e.responseScope check_80641606b31d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80641606b31d_30.branch e = .yes ∧
    e.record check_80641606b31d_30.branch check_80641606b31d_30.response = .yes :=
  documented_iff check_80641606b31d_30 e
example : tests check_80641606b31d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第三十八条（节选）　违反本条例规定，过渡期满后仍驾驶不符合国家标准的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，并处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b2dfcd624314_38 : Rule :=
  ⟨"违反本条例规定，过渡期满后仍驾驶不符合国家标准的电动自行车上道路行驶的", "由公安机关交通管理部门责令改正，并处五十元罚款", .impose⟩
theorem rule_b2dfcd624314_38 (e : Evidence) :
    inspectCase check_b2dfcd624314_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2dfcd624314_38.situation = .yes ∧ e.responseScope check_b2dfcd624314_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2dfcd624314_38.branch e = .yes ∧
    e.record check_b2dfcd624314_38.branch check_b2dfcd624314_38.response = .yes :=
  documented_iff check_b2dfcd624314_38 e
example : tests check_b2dfcd624314_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第三十九条（节选）　违反本条例规定，电动自行车所有人以欺骗等不正当手段取得电动自行车登记的，由公安机关交通管理部门收缴车辆号牌，撤销登记，并处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b2dfcd624314_39 : Rule :=
  ⟨"违反本条例规定，电动自行车所有人以欺骗等不正当手段取得电动自行车登记的", "由公安机关交通管理部门收缴车辆号牌，撤销登记，并处五十元罚款", .impose⟩
theorem rule_b2dfcd624314_39 (e : Evidence) :
    inspectCase check_b2dfcd624314_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2dfcd624314_39.situation = .yes ∧ e.responseScope check_b2dfcd624314_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2dfcd624314_39.branch e = .yes ∧
    e.record check_b2dfcd624314_39.branch check_b2dfcd624314_39.response = .yes :=
  documented_iff check_b2dfcd624314_39 e
example : tests check_b2dfcd624314_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第四十三条（节选）　违反本条例规定，电动自行车停放、充电影响消防安全的或者过失引起火灾的，由消防救援部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b2dfcd624314_43 : Rule :=
  ⟨"违反本条例规定，电动自行车停放、充电影响消防安全的或者过失引起火灾的", "由消防救援部门依法处罚", .impose⟩
theorem rule_b2dfcd624314_43 (e : Evidence) :
    inspectCase check_b2dfcd624314_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2dfcd624314_43.situation = .yes ∧ e.responseScope check_b2dfcd624314_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2dfcd624314_43.branch e = .yes ∧
    e.record check_b2dfcd624314_43.branch check_b2dfcd624314_43.response = .yes :=
  documented_iff check_b2dfcd624314_43 e
example : tests check_b2dfcd624314_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
