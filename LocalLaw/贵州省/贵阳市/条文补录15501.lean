import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第五十四条（节选）　城市轨道交通运营单位及其人员玩忽职守、违反规章制度造成城市轨道交通运营安全事故的，由有关机关或者其所在单位依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_eb030e4753ed_54 : Rule :=
  ⟨"城市轨道交通运营单位及其人员玩忽职守、违反规章制度造成城市轨道交通运营安全事故的", "由有关机关或者其所在单位依法给予处分", .discipline⟩
theorem rule_eb030e4753ed_54 (e : Evidence) :
    inspectCase check_eb030e4753ed_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb030e4753ed_54.situation = .yes ∧ e.responseScope check_eb030e4753ed_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb030e4753ed_54.branch e = .yes ∧
    e.record check_eb030e4753ed_54.branch check_eb030e4753ed_54.response = .yes :=
  documented_iff check_eb030e4753ed_54 e
example : tests check_eb030e4753ed_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第四十六条（节选）　因违法养犬被处以三次以上罚款处罚的，由公安机关没收犬只，吊销电子犬证，终身禁养。
明示条件分句·处罚条件及认定核对
-/
def check_36189ff49cb2_46 : Rule :=
  ⟨"因违法养犬被处以三次以上罚款处罚的", "由公安机关没收犬只，吊销电子犬证，终身禁养", .impose⟩
theorem rule_36189ff49cb2_46 (e : Evidence) :
    inspectCase check_36189ff49cb2_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36189ff49cb2_46.situation = .yes ∧ e.responseScope check_36189ff49cb2_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36189ff49cb2_46.branch e = .yes ∧
    e.record check_36189ff49cb2_46.branch check_36189ff49cb2_46.response = .yes :=
  documented_iff check_36189ff49cb2_46 e
example : tests check_36189ff49cb2_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第三十九条（节选）　承担市政设施养护、维修的单位，未按照技术规范和标准、未定期对市政设施进行养护、维修或者未按期保质修复竣工，拒绝接受监督、检查的，责令限期改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_4af20b95db40_39 : Rule :=
  ⟨"承担市政设施养护、维修的单位，未按照技术规范和标准、未定期对市政设施进行养护、维修或者未按期保质修复竣工，拒绝接受监督、检查的", "责令限期改正，给予警告", .impose⟩
theorem rule_4af20b95db40_39 (e : Evidence) :
    inspectCase check_4af20b95db40_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4af20b95db40_39.situation = .yes ∧ e.responseScope check_4af20b95db40_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4af20b95db40_39.branch e = .yes ∧
    e.record check_4af20b95db40_39.branch check_4af20b95db40_39.response = .yes :=
  documented_iff check_4af20b95db40_39 e
example : tests check_4af20b95db40_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第十八条（节选）　违反本办法第九条规定的，由公安机关责令停止燃放，对责任单位处以1万元以上5万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a840bd639631_18 : Rule :=
  ⟨"违反本办法第九条规定的", "由公安机关责令停止燃放，对责任单位处以1万元以上5万元以下的罚款", .impose⟩
theorem rule_a840bd639631_18 (e : Evidence) :
    inspectCase check_a840bd639631_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a840bd639631_18.situation = .yes ∧ e.responseScope check_a840bd639631_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a840bd639631_18.branch e = .yes ∧
    e.record check_a840bd639631_18.branch check_a840bd639631_18.response = .yes :=
  documented_iff check_a840bd639631_18 e
example : tests check_a840bd639631_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二十九条（节选）　综保区内的企业、其他经济组织、机构或者个人，违反有关法律、法规、规章规定应当给予行政处罚的，由管委会或者其他有关主管部门按照各自职责依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_61a23c41406f_29 : Rule :=
  ⟨"综保区内的企业、其他经济组织、机构或者个人，违反有关法律、法规、规章规定应当给予行政处罚的", "由管委会或者其他有关主管部门按照各自职责依法处罚", .impose⟩
theorem rule_61a23c41406f_29 (e : Evidence) :
    inspectCase check_61a23c41406f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61a23c41406f_29.situation = .yes ∧ e.responseScope check_61a23c41406f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61a23c41406f_29.branch e = .yes ∧
    e.record check_61a23c41406f_29.branch check_61a23c41406f_29.response = .yes :=
  documented_iff check_61a23c41406f_29 e
example : tests check_61a23c41406f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
