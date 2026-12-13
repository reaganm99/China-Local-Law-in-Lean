import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四十四条（节选）　违反本条例第二十一条第三项规定，以手持方式使用电话、观看视频等妨碍安全驾驶的，由公安机关交通管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b8255bb92e67_44 : Rule :=
  ⟨"违反本条例第二十一条第三项规定，以手持方式使用电话、观看视频等妨碍安全驾驶的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_b8255bb92e67_44 (e : Evidence) :
    inspectCase check_b8255bb92e67_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8255bb92e67_44.situation = .yes ∧ e.responseScope check_b8255bb92e67_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8255bb92e67_44.branch e = .yes ∧
    e.record check_b8255bb92e67_44.branch check_b8255bb92e67_44.response = .yes :=
  documented_iff check_b8255bb92e67_44 e
example : tests check_b8255bb92e67_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四十五条（节选）　违反本条例第二十二条第一项规定，不按照规定安装号牌，未保持号牌清晰、完整或者故意遮挡、污损号牌的，由公安机关交通管理部门责令改正，并处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b8255bb92e67_45 : Rule :=
  ⟨"违反本条例第二十二条第一项规定，不按照规定安装号牌，未保持号牌清晰、完整或者故意遮挡、污损号牌的", "由公安机关交通管理部门责令改正，并处二十元罚款", .impose⟩
theorem rule_b8255bb92e67_45 (e : Evidence) :
    inspectCase check_b8255bb92e67_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8255bb92e67_45.situation = .yes ∧ e.responseScope check_b8255bb92e67_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8255bb92e67_45.branch e = .yes ∧
    e.record check_b8255bb92e67_45.branch check_b8255bb92e67_45.response = .yes :=
  documented_iff check_b8255bb92e67_45 e
example : tests check_b8255bb92e67_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四十七条（节选）　违反本条例第三十一条第二款规定，城市公交车不按照规定进出站点或者在站点以外路段上下乘客的，由公安机关交通管理部门处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b8255bb92e67_47 : Rule :=
  ⟨"违反本条例第三十一条第二款规定，城市公交车不按照规定进出站点或者在站点以外路段上下乘客的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_b8255bb92e67_47 (e : Evidence) :
    inspectCase check_b8255bb92e67_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8255bb92e67_47.situation = .yes ∧ e.responseScope check_b8255bb92e67_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8255bb92e67_47.branch e = .yes ∧
    e.record check_b8255bb92e67_47.branch check_b8255bb92e67_47.response = .yes :=
  documented_iff check_b8255bb92e67_47 e
example : tests check_b8255bb92e67_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四十八条（节选）　违反本条例第三十二条第一款规定，其他车辆占用巡游出租车临时停靠点违法停车的，由公安机关交通管理部门处一百五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b8255bb92e67_48 : Rule :=
  ⟨"违反本条例第三十二条第一款规定，其他车辆占用巡游出租车临时停靠点违法停车的", "由公安机关交通管理部门处一百五十元罚款", .impose⟩
theorem rule_b8255bb92e67_48 (e : Evidence) :
    inspectCase check_b8255bb92e67_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8255bb92e67_48.situation = .yes ∧ e.responseScope check_b8255bb92e67_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8255bb92e67_48.branch e = .yes ∧
    e.record check_b8255bb92e67_48.branch check_b8255bb92e67_48.response = .yes :=
  documented_iff check_b8255bb92e67_48 e
example : tests check_b8255bb92e67_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四十九条（节选）　违反本条例第三十九条第一项规定，在车行道上兜售物品或者发放物品、索要财物的，由公安机关交通管理部门处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b8255bb92e67_49 : Rule :=
  ⟨"违反本条例第三十九条第一项规定，在车行道上兜售物品或者发放物品、索要财物的", "由公安机关交通管理部门处二十元罚款", .impose⟩
theorem rule_b8255bb92e67_49 (e : Evidence) :
    inspectCase check_b8255bb92e67_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8255bb92e67_49.situation = .yes ∧ e.responseScope check_b8255bb92e67_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8255bb92e67_49.branch e = .yes ∧
    e.record check_b8255bb92e67_49.branch check_b8255bb92e67_49.response = .yes :=
  documented_iff check_b8255bb92e67_49 e
example : tests check_b8255bb92e67_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第四十六条（节选）　违反第二十二条第一款其他规定的，依照《中华人民共和国治安管理处罚法》的相关规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_d3719e2a9378_46 : Rule :=
  ⟨"违反第二十二条第一款其他规定的", "依照《中华人民共和国治安管理处罚法》的相关规定予以处罚", .refer⟩
theorem rule_d3719e2a9378_46 (e : Evidence) :
    inspectCase check_d3719e2a9378_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3719e2a9378_46.situation = .yes ∧ e.responseScope check_d3719e2a9378_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3719e2a9378_46.branch e = .yes ∧
    e.record check_d3719e2a9378_46.branch check_d3719e2a9378_46.response = .yes :=
  documented_iff check_d3719e2a9378_46 e
example : tests check_d3719e2a9378_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第四十八条（节选）　违反本条例第二十四条规定的，依照《中华人民共和国野生动物保护法》的相关规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_d3719e2a9378_48 : Rule :=
  ⟨"违反本条例第二十四条规定的", "依照《中华人民共和国野生动物保护法》的相关规定予以处罚", .refer⟩
theorem rule_d3719e2a9378_48 (e : Evidence) :
    inspectCase check_d3719e2a9378_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3719e2a9378_48.situation = .yes ∧ e.responseScope check_d3719e2a9378_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3719e2a9378_48.branch e = .yes ∧
    e.record check_d3719e2a9378_48.branch check_d3719e2a9378_48.response = .yes :=
  documented_iff check_d3719e2a9378_48 e
example : tests check_d3719e2a9378_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
