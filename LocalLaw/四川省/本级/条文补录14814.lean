import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第四十一条（节选）　县级以上渔业行政主管部门和其所属的渔政监督管理机构及其渔政检查人员有不履行法定职责、玩忽职守、滥用职权、徇私舞弊行为的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9fa4ccb2e777_41 : Rule :=
  ⟨"县级以上渔业行政主管部门和其所属的渔政监督管理机构及其渔政检查人员有不履行法定职责、玩忽职守、滥用职权、徇私舞弊行为的", "依法给予行政处分", .discipline⟩
theorem rule_9fa4ccb2e777_41 (e : Evidence) :
    inspectCase check_9fa4ccb2e777_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fa4ccb2e777_41.situation = .yes ∧ e.responseScope check_9fa4ccb2e777_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fa4ccb2e777_41.branch e = .yes ∧
    e.record check_9fa4ccb2e777_41.branch check_9fa4ccb2e777_41.response = .yes :=
  documented_iff check_9fa4ccb2e777_41 e
example : tests check_9fa4ccb2e777_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第十八条（节选）　违反本条例规定，对检举、控告者打击报复，妨碍查处机关执行公务，贪污、挪用、私分向企业收取财物的，由有关机关依法给予行政处分、行政处罚；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_7cfa0f38d60f_18 : Rule :=
  ⟨"违反本条例规定，对检举、控告者打击报复，妨碍查处机关执行公务，贪污、挪用、私分向企业收取财物的", "由有关机关依法给予行政处分、行政处罚", .discipline⟩
theorem rule_7cfa0f38d60f_18 (e : Evidence) :
    inspectCase check_7cfa0f38d60f_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cfa0f38d60f_18.situation = .yes ∧ e.responseScope check_7cfa0f38d60f_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cfa0f38d60f_18.branch e = .yes ∧
    e.record check_7cfa0f38d60f_18.branch check_7cfa0f38d60f_18.response = .yes :=
  documented_iff check_7cfa0f38d60f_18 e
example : tests check_7cfa0f38d60f_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第六十条（节选）　违反本条例第四十二条第二款规定，损坏、非法占用或者处置扶贫开发项目设施、设备和资产的，由县级人民政府农村扶贫开发行政主管部门或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法赔偿损失。
责令事项及前提核对
-/
def check_e3cbfb10407a_60 : Rule :=
  ⟨"违反本条例第四十二条第二款规定，损坏、非法占用或者处置扶贫开发项目设施、设备和资产的", "由县级人民政府农村扶贫开发行政主管部门或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_e3cbfb10407a_60 (e : Evidence) :
    inspectCase check_e3cbfb10407a_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3cbfb10407a_60.situation = .yes ∧ e.responseScope check_e3cbfb10407a_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3cbfb10407a_60.branch e = .yes ∧
    e.record check_e3cbfb10407a_60.branch check_e3cbfb10407a_60.response = .yes :=
  documented_iff check_e3cbfb10407a_60 e
example : tests check_e3cbfb10407a_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第八十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_8797dac80494_89 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_8797dac80494_89 (e : Evidence) :
    inspectCase check_8797dac80494_89 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8797dac80494_89.situation = .yes ∧ e.responseScope check_8797dac80494_89.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8797dac80494_89.branch e = .yes ∧
    e.record check_8797dac80494_89.branch check_8797dac80494_89.response = .yes :=
  documented_iff check_8797dac80494_89 e
example : tests check_8797dac80494_89 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第二十七条（节选）　价格鉴证机构及其价格鉴证人员、办案机关及其工作人员违反本条例规定，给当事人造成损失的，应根据其过错依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_c5d6f5f885ee_27 : Rule :=
  ⟨"价格鉴证机构及其价格鉴证人员、办案机关及其工作人员违反本条例规定，给当事人造成损失的", "应根据其过错依法承担赔偿责任", .compensate⟩
theorem rule_c5d6f5f885ee_27 (e : Evidence) :
    inspectCase check_c5d6f5f885ee_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c5d6f5f885ee_27.situation = .yes ∧ e.responseScope check_c5d6f5f885ee_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c5d6f5f885ee_27.branch e = .yes ∧
    e.record check_c5d6f5f885ee_27.branch check_c5d6f5f885ee_27.response = .yes :=
  documented_iff check_c5d6f5f885ee_27 e
example : tests check_c5d6f5f885ee_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第四十六条（节选）　违反本条例第三十七条规定，拒不缴纳、拖延缴纳或者拖欠水费的，由县级以上地方人民政府水行政主管部门责令限期缴纳；逾期不缴纳的，从滞纳之日起按日加收滞纳部分千分之二的滞纳金，并处应缴或者补缴水费一倍以上五倍以下的罚款。
责令事项及前提核对
-/
def check_5cd03b01ac95_46 : Rule :=
  ⟨"违反本条例第三十七条规定，拒不缴纳、拖延缴纳或者拖欠水费的", "由县级以上地方人民政府水行政主管部门责令限期缴纳", .rectify⟩
theorem rule_5cd03b01ac95_46 (e : Evidence) :
    inspectCase check_5cd03b01ac95_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5cd03b01ac95_46.situation = .yes ∧ e.responseScope check_5cd03b01ac95_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5cd03b01ac95_46.branch e = .yes ∧
    e.record check_5cd03b01ac95_46.branch check_5cd03b01ac95_46.response = .yes :=
  documented_iff check_5cd03b01ac95_46 e
example : tests check_5cd03b01ac95_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
