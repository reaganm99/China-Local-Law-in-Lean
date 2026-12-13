import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二十一条（节选）　违反本条例第十五条第一款规定，尚不构成犯罪的，由县级以上人民政府林业行政主管部门责令补种所伐株数5倍的树木，并处以所伐林木价值3倍以上5倍以下的罚款。
处罚条件及认定核对
-/
def check_10e42e71b973_21 : Rule :=
  ⟨"违反本条例第十五条第一款规定，尚不构成犯罪的", "由县级以上人民政府林业行政主管部门责令补种所伐株数5倍的树木，并处以所伐林木价值3倍以上5倍以下的罚款", .impose⟩
theorem rule_10e42e71b973_21 (e : Evidence) :
    inspectCase check_10e42e71b973_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10e42e71b973_21.situation = .yes ∧ e.responseScope check_10e42e71b973_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10e42e71b973_21.branch e = .yes ∧
    e.record check_10e42e71b973_21.branch check_10e42e71b973_21.response = .yes :=
  documented_iff check_10e42e71b973_21 e
example : tests check_10e42e71b973_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二十二条（节选）　违反本条例第十六条第一项、第三项规定，尚不构成犯罪的，由县级以上人民政府林业行政主管部门责令停止违法行为，补种毁坏株数1倍以上3倍以下的树木，可处以毁坏林木价值1倍以上5倍以下的罚款。
责令事项及前提核对
-/
def check_10e42e71b973_22 : Rule :=
  ⟨"违反本条例第十六条第一项、第三项规定，尚不构成犯罪的", "由县级以上人民政府林业行政主管部门责令停止违法行为，补种毁坏株数1倍以上3倍以下的树木，可处以毁坏林木价值1倍以上5倍以下的罚款", .rectify⟩
theorem rule_10e42e71b973_22 (e : Evidence) :
    inspectCase check_10e42e71b973_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10e42e71b973_22.situation = .yes ∧ e.responseScope check_10e42e71b973_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10e42e71b973_22.branch e = .yes ∧
    e.record check_10e42e71b973_22.branch check_10e42e71b973_22.response = .yes :=
  documented_iff check_10e42e71b973_22 e
example : tests check_10e42e71b973_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二十三条（节选）　违反本条例第十七条第一款规定，尚不构成犯罪的，由县级以上人民政府林业行政主管部门责令停止违法行为，限期恢复原状、归还林地，处以非法改变用途或者占用林地每平方米20元以上30元以下的罚款。
责令事项及前提核对
-/
def check_10e42e71b973_23 : Rule :=
  ⟨"违反本条例第十七条第一款规定，尚不构成犯罪的", "由县级以上人民政府林业行政主管部门责令停止违法行为，限期恢复原状、归还林地，处以非法改变用途或者占用林地每平方米20元以上30元以下的罚款", .rectify⟩
theorem rule_10e42e71b973_23 (e : Evidence) :
    inspectCase check_10e42e71b973_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10e42e71b973_23.situation = .yes ∧ e.responseScope check_10e42e71b973_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10e42e71b973_23.branch e = .yes ∧
    e.record check_10e42e71b973_23.branch check_10e42e71b973_23.response = .yes :=
  documented_iff check_10e42e71b973_23 e
example : tests check_10e42e71b973_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二十四条（节选）　县级以上人民政府及其林业行政主管部门和其他有关部门的工作人员在天然林保护和管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_10e42e71b973_24 : Rule :=
  ⟨"县级以上人民政府及其林业行政主管部门和其他有关部门的工作人员在天然林保护和管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_10e42e71b973_24 (e : Evidence) :
    inspectCase check_10e42e71b973_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10e42e71b973_24.situation = .yes ∧ e.responseScope check_10e42e71b973_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10e42e71b973_24.branch e = .yes ∧
    e.record check_10e42e71b973_24.branch check_10e42e71b973_24.response = .yes :=
  documented_iff check_10e42e71b973_24 e
example : tests check_10e42e71b973_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二十五条（节选）　违反本条例规定的其他违法行为，有关法律法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_10e42e71b973_25 : Rule :=
  ⟨"违反本条例规定的其他违法行为，有关法律法规有处罚规定的", "从其规定", .refer⟩
theorem rule_10e42e71b973_25 (e : Evidence) :
    inspectCase check_10e42e71b973_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10e42e71b973_25.situation = .yes ∧ e.responseScope check_10e42e71b973_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10e42e71b973_25.branch e = .yes ∧
    e.record check_10e42e71b973_25.branch check_10e42e71b973_25.response = .yes :=
  documented_iff check_10e42e71b973_25 e
example : tests check_10e42e71b973_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十四条（节选）　违反本条例第二十二条第一项规定，在幼儿园周边200米设立相关经营场所，影响幼儿园正常教学秩序和儿童身心健康的，由有关行政机关依法给予行政处罚。
处罚条件及认定核对
-/
def check_25a9e8f2d5c8_34 : Rule :=
  ⟨"违反本条例第二十二条第一项规定，在幼儿园周边200米设立相关经营场所，影响幼儿园正常教学秩序和儿童身心健康的", "由有关行政机关依法给予行政处罚", .impose⟩
theorem rule_25a9e8f2d5c8_34 (e : Evidence) :
    inspectCase check_25a9e8f2d5c8_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25a9e8f2d5c8_34.situation = .yes ∧ e.responseScope check_25a9e8f2d5c8_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25a9e8f2d5c8_34.branch e = .yes ∧
    e.record check_25a9e8f2d5c8_34.branch check_25a9e8f2d5c8_34.response = .yes :=
  documented_iff check_25a9e8f2d5c8_34 e
example : tests check_25a9e8f2d5c8_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十五条（节选）　违反本条例第二十五条配建的居民住宅区幼儿园竣工验收合格后，建设单位未将幼儿园校舍、场地等相关资料移交县（市）教育行政部门的，由有关行政机关责令限期完成移交。
责令事项及前提核对
-/
def check_25a9e8f2d5c8_35 : Rule :=
  ⟨"违反本条例第二十五条配建的居民住宅区幼儿园竣工验收合格后，建设单位未将幼儿园校舍、场地等相关资料移交县（市）教育行政部门的", "由有关行政机关责令限期完成移交", .rectify⟩
theorem rule_25a9e8f2d5c8_35 (e : Evidence) :
    inspectCase check_25a9e8f2d5c8_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25a9e8f2d5c8_35.situation = .yes ∧ e.responseScope check_25a9e8f2d5c8_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25a9e8f2d5c8_35.branch e = .yes ∧
    e.record check_25a9e8f2d5c8_35.branch check_25a9e8f2d5c8_35.response = .yes :=
  documented_iff check_25a9e8f2d5c8_35 e
example : tests check_25a9e8f2d5c8_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_25a9e8f2d5c8_36 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_25a9e8f2d5c8_36 (e : Evidence) :
    inspectCase check_25a9e8f2d5c8_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25a9e8f2d5c8_36.situation = .yes ∧ e.responseScope check_25a9e8f2d5c8_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25a9e8f2d5c8_36.branch e = .yes ∧
    e.record check_25a9e8f2d5c8_36.branch check_25a9e8f2d5c8_36.response = .yes :=
  documented_iff check_25a9e8f2d5c8_36 e
example : tests check_25a9e8f2d5c8_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第二十三条（节选）　校外托管机构及其从业人员违反本条例第十八条第二项规定的，由市场监督管理部门责令改正。
责令事项及前提核对
-/
def check_058ec2872ee9_23 : Rule :=
  ⟨"校外托管机构及其从业人员违反本条例第十八条第二项规定的", "由市场监督管理部门责令改正", .rectify⟩
theorem rule_058ec2872ee9_23 (e : Evidence) :
    inspectCase check_058ec2872ee9_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_058ec2872ee9_23.situation = .yes ∧ e.responseScope check_058ec2872ee9_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_058ec2872ee9_23.branch e = .yes ∧
    e.record check_058ec2872ee9_23.branch check_058ec2872ee9_23.response = .yes :=
  documented_iff check_058ec2872ee9_23 e
example : tests check_058ec2872ee9_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_058ec2872ee9_25 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_058ec2872ee9_25 (e : Evidence) :
    inspectCase check_058ec2872ee9_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_058ec2872ee9_25.situation = .yes ∧ e.responseScope check_058ec2872ee9_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_058ec2872ee9_25.branch e = .yes ∧
    e.record check_058ec2872ee9_25.branch check_058ec2872ee9_25.response = .yes :=
  documented_iff check_058ec2872ee9_25 e
example : tests check_058ec2872ee9_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十六条（节选）　因开发建设造成生态环境破坏和地质灾害的，建设单位应当依法承担治理和赔偿责任。
赔偿和致损归属核对
-/
def check_8afa5423811a_16 : Rule :=
  ⟨"因开发建设造成生态环境破坏和地质灾害的", "建设单位应当依法承担治理和赔偿责任", .compensate⟩
theorem rule_8afa5423811a_16 (e : Evidence) :
    inspectCase check_8afa5423811a_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8afa5423811a_16.situation = .yes ∧ e.responseScope check_8afa5423811a_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8afa5423811a_16.branch e = .yes ∧
    e.record check_8afa5423811a_16.branch check_8afa5423811a_16.response = .yes :=
  documented_iff check_8afa5423811a_16 e
example : tests check_8afa5423811a_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十三条（节选）　国家机关及其工作人员违反本条例第十条规定或者批准、引进法律、法规禁止的项目，由上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；对违法违规批准、引进的项目，按有关法律法规予以处理。
责令事项及前提核对
-/
def check_8afa5423811a_33 : Rule :=
  ⟨"国家机关及其工作人员违反本条例第十条规定或者批准、引进法律、法规禁止的项目", "由上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_8afa5423811a_33 (e : Evidence) :
    inspectCase check_8afa5423811a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8afa5423811a_33.situation = .yes ∧ e.responseScope check_8afa5423811a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8afa5423811a_33.branch e = .yes ∧
    e.record check_8afa5423811a_33.branch check_8afa5423811a_33.response = .yes :=
  documented_iff check_8afa5423811a_33 e
example : tests check_8afa5423811a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十七条（节选）　违反本条例第二十九条第一项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，并处一万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_8afa5423811a_37 : Rule :=
  ⟨"违反本条例第二十九条第一项规定的", "由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，并处一万元以上三万元以下罚款", .rectify⟩
theorem rule_8afa5423811a_37 (e : Evidence) :
    inspectCase check_8afa5423811a_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8afa5423811a_37.situation = .yes ∧ e.responseScope check_8afa5423811a_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8afa5423811a_37.branch e = .yes ∧
    e.record check_8afa5423811a_37.branch check_8afa5423811a_37.response = .yes :=
  documented_iff check_8afa5423811a_37 e
example : tests check_8afa5423811a_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_8afa5423811a_40 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_8afa5423811a_40 (e : Evidence) :
    inspectCase check_8afa5423811a_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8afa5423811a_40.situation = .yes ∧ e.responseScope check_8afa5423811a_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8afa5423811a_40.branch e = .yes ∧
    e.record check_8afa5423811a_40.branch check_8afa5423811a_40.response = .yes :=
  documented_iff check_8afa5423811a_40 e
example : tests check_8afa5423811a_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第二十九条（节选）　国家有关单位及工作人员在水书文化保护工作中滥用职权、徇私舞弊、玩忽职守，尚不构成犯罪的，依法给予处分；造成水书文化遗产实物、资料损毁、流失的，依法赔偿。
处分对象及认定核对
-/
def check_73beec086c2f_29 : Rule :=
  ⟨"国家有关单位及工作人员在水书文化保护工作中滥用职权、徇私舞弊、玩忽职守，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_73beec086c2f_29 (e : Evidence) :
    inspectCase check_73beec086c2f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73beec086c2f_29.situation = .yes ∧ e.responseScope check_73beec086c2f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73beec086c2f_29.branch e = .yes ∧
    e.record check_73beec086c2f_29.branch check_73beec086c2f_29.response = .yes :=
  documented_iff check_73beec086c2f_29 e
example : tests check_73beec086c2f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_73beec086c2f_30 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_73beec086c2f_30 (e : Evidence) :
    inspectCase check_73beec086c2f_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73beec086c2f_30.situation = .yes ∧ e.responseScope check_73beec086c2f_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73beec086c2f_30.branch e = .yes ∧
    e.record check_73beec086c2f_30.branch check_73beec086c2f_30.response = .yes :=
  documented_iff check_73beec086c2f_30 e
example : tests check_73beec086c2f_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第三十七条（节选）　违反本条例第十九条第一项至第五项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，排除障碍或者采取其他补救措施，可处五千元以上五万元以下罚款。
责令事项及前提核对
-/
def check_045539edf29e_37 : Rule :=
  ⟨"违反本条例第十九条第一项至第五项规定的", "由县级以上人民政府水行政主管部门责令停止违法行为，排除障碍或者采取其他补救措施，可处五千元以上五万元以下罚款", .rectify⟩
theorem rule_045539edf29e_37 (e : Evidence) :
    inspectCase check_045539edf29e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_045539edf29e_37.situation = .yes ∧ e.responseScope check_045539edf29e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_045539edf29e_37.branch e = .yes ∧
    e.record check_045539edf29e_37.branch check_045539edf29e_37.response = .yes :=
  documented_iff check_045539edf29e_37 e
example : tests check_045539edf29e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第四十条（节选）　违反本条例第三十四条第二款规定，在涟江流域利用船舶及浮动设施经营餐饮业、娱乐业的，由县级人民政府水行政主管部门责令停止违法行为，可处五千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_045539edf29e_40 : Rule :=
  ⟨"违反本条例第三十四条第二款规定，在涟江流域利用船舶及浮动设施经营餐饮业、娱乐业的", "由县级人民政府水行政主管部门责令停止违法行为，可处五千元以上三万元以下罚款", .rectify⟩
theorem rule_045539edf29e_40 (e : Evidence) :
    inspectCase check_045539edf29e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_045539edf29e_40.situation = .yes ∧ e.responseScope check_045539edf29e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_045539edf29e_40.branch e = .yes ∧
    e.record check_045539edf29e_40.branch check_045539edf29e_40.response = .yes :=
  documented_iff check_045539edf29e_40 e
example : tests check_045539edf29e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第四十一条（节选）　违反本条例第三十六条第二款规定的，由县级人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报县级人民政府责令拆除或者关闭。
责令事项及前提核对
-/
def check_045539edf29e_41 : Rule :=
  ⟨"违反本条例第三十六条第二款规定的", "由县级人民政府生态环境主管部门责令停止违法行为", .rectify⟩
theorem rule_045539edf29e_41 (e : Evidence) :
    inspectCase check_045539edf29e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_045539edf29e_41.situation = .yes ∧ e.responseScope check_045539edf29e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_045539edf29e_41.branch e = .yes ∧
    e.record check_045539edf29e_41.branch check_045539edf29e_41.response = .yes :=
  documented_iff check_045539edf29e_41 e
example : tests check_045539edf29e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第四十二条（节选）　国家机关及其工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_045539edf29e_42 : Rule :=
  ⟨"国家机关及其工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_045539edf29e_42 (e : Evidence) :
    inspectCase check_045539edf29e_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_045539edf29e_42.situation = .yes ∧ e.responseScope check_045539edf29e_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_045539edf29e_42.branch e = .yes ∧
    e.record check_045539edf29e_42.branch check_045539edf29e_42.response = .yes :=
  documented_iff check_045539edf29e_42 e
example : tests check_045539edf29e_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_045539edf29e_43 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_045539edf29e_43 (e : Evidence) :
    inspectCase check_045539edf29e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_045539edf29e_43.situation = .yes ∧ e.responseScope check_045539edf29e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_045539edf29e_43.branch e = .yes ∧
    e.record check_045539edf29e_43.branch check_045539edf29e_43.response = .yes :=
  documented_iff check_045539edf29e_43 e
example : tests check_045539edf29e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
