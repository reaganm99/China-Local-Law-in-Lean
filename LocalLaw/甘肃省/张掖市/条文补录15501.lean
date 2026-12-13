import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第五十一条（节选）　违反本条例第十二条第一款规定，未经批准擅自占用、挖掘城市道路的，由城市管理综合执法部门责令限期改正，恢复原状，可以并处二万元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_36941edfa4e5_51 : Rule :=
  ⟨"违反本条例第十二条第一款规定，未经批准擅自占用、挖掘城市道路的", "由城市管理综合执法部门责令限期改正，恢复原状，可以并处二万元罚款", .impose⟩
theorem rule_36941edfa4e5_51 (e : Evidence) :
    inspectCase check_36941edfa4e5_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36941edfa4e5_51.situation = .yes ∧ e.responseScope check_36941edfa4e5_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36941edfa4e5_51.branch e = .yes ∧
    e.record check_36941edfa4e5_51.branch check_36941edfa4e5_51.response = .yes :=
  documented_iff check_36941edfa4e5_51 e
example : tests check_36941edfa4e5_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第六十条（节选）　违反本条例第二十九条第二款规定，影响公交车通行的，由公安机关交通管理部门对驾驶人处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_36941edfa4e5_60 : Rule :=
  ⟨"违反本条例第二十九条第二款规定，影响公交车通行的", "由公安机关交通管理部门对驾驶人处二百元罚款", .impose⟩
theorem rule_36941edfa4e5_60 (e : Evidence) :
    inspectCase check_36941edfa4e5_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36941edfa4e5_60.situation = .yes ∧ e.responseScope check_36941edfa4e5_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36941edfa4e5_60.branch e = .yes ∧
    e.record check_36941edfa4e5_60.branch check_36941edfa4e5_60.response = .yes :=
  documented_iff check_36941edfa4e5_60 e
example : tests check_36941edfa4e5_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第六十一条（节选）　违反本条例第四十条规定，属于机动车的电动车所有人、管理人未按规定购买相关责任保险的，由公安机关交通管理部门扣留车辆至依照规定投保后，并处依照规定投保最低责任限额应缴纳的保险费的二倍罚款。
明示条件分句·处罚条件及认定核对
-/
def check_36941edfa4e5_61 : Rule :=
  ⟨"违反本条例第四十条规定，属于机动车的电动车所有人、管理人未按规定购买相关责任保险的", "由公安机关交通管理部门扣留车辆至依照规定投保后，并处依照规定投保最低责任限额应缴纳的保险费的二倍罚款", .impose⟩
theorem rule_36941edfa4e5_61 (e : Evidence) :
    inspectCase check_36941edfa4e5_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36941edfa4e5_61.situation = .yes ∧ e.responseScope check_36941edfa4e5_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36941edfa4e5_61.branch e = .yes ∧
    e.record check_36941edfa4e5_61.branch check_36941edfa4e5_61.response = .yes :=
  documented_iff check_36941edfa4e5_61 e
example : tests check_36941edfa4e5_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第六十二条（节选）　违反本条例第四十二条规定，不按规定车道行驶的，由公安机关交通管理部门对属于非机动车的电动车驾驶人处五十元罚款，对属于机动车的电动车驾驶人处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_36941edfa4e5_62 : Rule :=
  ⟨"违反本条例第四十二条规定，不按规定车道行驶的", "由公安机关交通管理部门对属于非机动车的电动车驾驶人处五十元罚款，对属于机动车的电动车驾驶人处二百元罚款", .impose⟩
theorem rule_36941edfa4e5_62 (e : Evidence) :
    inspectCase check_36941edfa4e5_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36941edfa4e5_62.situation = .yes ∧ e.responseScope check_36941edfa4e5_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36941edfa4e5_62.branch e = .yes ∧
    e.record check_36941edfa4e5_62.branch check_36941edfa4e5_62.response = .yes :=
  documented_iff check_36941edfa4e5_62 e
example : tests check_36941edfa4e5_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第六十六条（节选）　违反本条例第四十九条规定，擅自向社会发布重污染天气预报预警信息，构成违反治安管理行为的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_6f8457095d3f_66 : Rule :=
  ⟨"违反本条例第四十九条规定，擅自向社会发布重污染天气预报预警信息，构成违反治安管理行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_6f8457095d3f_66 (e : Evidence) :
    inspectCase check_6f8457095d3f_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f8457095d3f_66.situation = .yes ∧ e.responseScope check_6f8457095d3f_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f8457095d3f_66.branch e = .yes ∧
    e.record check_6f8457095d3f_66.branch check_6f8457095d3f_66.response = .yes :=
  documented_iff check_6f8457095d3f_66 e
example : tests check_6f8457095d3f_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
