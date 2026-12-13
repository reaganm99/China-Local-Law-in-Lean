import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第四十一条（节选）　违反本条例规定，机动车辆擅自驶入云冈石窟景区内、未按照指示的线路行驶、未在划定的停车区域停放的，由云冈石窟保护管理机构责令改正；
明示条件分句·责令事项及前提核对
-/
def check_200a2db448db_41 : Rule :=
  ⟨"违反本条例规定，机动车辆擅自驶入云冈石窟景区内、未按照指示的线路行驶、未在划定的停车区域停放的", "由云冈石窟保护管理机构责令改正", .rectify⟩
theorem rule_200a2db448db_41 (e : Evidence) :
    inspectCase check_200a2db448db_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_200a2db448db_41.situation = .yes ∧ e.responseScope check_200a2db448db_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_200a2db448db_41.branch e = .yes ∧
    e.record check_200a2db448db_41.branch check_200a2db448db_41.response = .yes :=
  documented_iff check_200a2db448db_41 e
example : tests check_200a2db448db_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三十七条（节选）　违反路政管理规定的，由市、县（区）人民政府交通运输主管部门、公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_fdc9dd0261d6_37 : Rule :=
  ⟨"违反路政管理规定的", "由市、县（区）人民政府交通运输主管部门、公安机关依法处罚", .impose⟩
theorem rule_fdc9dd0261d6_37 (e : Evidence) :
    inspectCase check_fdc9dd0261d6_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fdc9dd0261d6_37.situation = .yes ∧ e.responseScope check_fdc9dd0261d6_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fdc9dd0261d6_37.branch e = .yes ∧
    e.record check_fdc9dd0261d6_37.branch check_fdc9dd0261d6_37.response = .yes :=
  documented_iff check_fdc9dd0261d6_37 e
example : tests check_fdc9dd0261d6_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第二十条（节选）　违反本条例规定，在限制行驶区域或者限行行驶时间上路行驶的，由公安机关交通管理部门责令改正，可并处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_cdff58aa8f4d_20 : Rule :=
  ⟨"违反本条例规定，在限制行驶区域或者限行行驶时间上路行驶的", "由公安机关交通管理部门责令改正，可并处二百元罚款", .impose⟩
theorem rule_cdff58aa8f4d_20 (e : Evidence) :
    inspectCase check_cdff58aa8f4d_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cdff58aa8f4d_20.situation = .yes ∧ e.responseScope check_cdff58aa8f4d_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cdff58aa8f4d_20.branch e = .yes ∧
    e.record check_cdff58aa8f4d_20.branch check_cdff58aa8f4d_20.response = .yes :=
  documented_iff check_cdff58aa8f4d_20 e
example : tests check_cdff58aa8f4d_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第十七条（节选）　对拒绝、阻碍殡葬管理人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚条例》第十九条规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_4282971dfe6b_17 : Rule :=
  ⟨"对拒绝、阻碍殡葬管理人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚条例》第十九条规定处罚", .impose⟩
theorem rule_4282971dfe6b_17 (e : Evidence) :
    inspectCase check_4282971dfe6b_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4282971dfe6b_17.situation = .yes ∧ e.responseScope check_4282971dfe6b_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4282971dfe6b_17.branch e = .yes ∧
    e.record check_4282971dfe6b_17.branch check_4282971dfe6b_17.response = .yes :=
  documented_iff check_4282971dfe6b_17 e
example : tests check_4282971dfe6b_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十六条（节选）　市、县（区）规划和自然资源、能源主管部门发现越层越界开采煤炭资源，其现场被破坏、无法测算破坏资源价值的，应当移送同级煤矿安监部门或者机构依照《国务院关于预防煤矿生产安全事故的特别规定》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a58592d3c24a_36 : Rule :=
  ⟨"市、县（区）规划和自然资源、能源主管部门发现越层越界开采煤炭资源，其现场被破坏、无法测算破坏资源价值的", "应当移送同级煤矿安监部门或者机构依照《国务院关于预防煤矿生产安全事故的特别规定》予以处罚", .impose⟩
theorem rule_a58592d3c24a_36 (e : Evidence) :
    inspectCase check_a58592d3c24a_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a58592d3c24a_36.situation = .yes ∧ e.responseScope check_a58592d3c24a_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a58592d3c24a_36.branch e = .yes ∧
    e.record check_a58592d3c24a_36.branch check_a58592d3c24a_36.response = .yes :=
  documented_iff check_a58592d3c24a_36 e
example : tests check_a58592d3c24a_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第三十条（节选）　违反本条例规定，驾驶电动自行车不按规定车道行驶的，由公安机关交通管理部门处三十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e5991f501558_30 : Rule :=
  ⟨"违反本条例规定，驾驶电动自行车不按规定车道行驶的", "由公安机关交通管理部门处三十元罚款", .impose⟩
theorem rule_e5991f501558_30 (e : Evidence) :
    inspectCase check_e5991f501558_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5991f501558_30.situation = .yes ∧ e.responseScope check_e5991f501558_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5991f501558_30.branch e = .yes ∧
    e.record check_e5991f501558_30.branch check_e5991f501558_30.response = .yes :=
  documented_iff check_e5991f501558_30 e
example : tests check_e5991f501558_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
