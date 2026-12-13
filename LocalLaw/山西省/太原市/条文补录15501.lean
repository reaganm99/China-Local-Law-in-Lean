import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第三十八条（节选）　违反本条例的规定，单位逾期不缴或者少缴住房公积金的，由市住房公积金管理中心责令限期缴存；
明示条件分句·责令事项及前提核对
-/
def check_9910a0d76cfa_38 : Rule :=
  ⟨"违反本条例的规定，单位逾期不缴或者少缴住房公积金的", "由市住房公积金管理中心责令限期缴存", .rectify⟩
theorem rule_9910a0d76cfa_38 (e : Evidence) :
    inspectCase check_9910a0d76cfa_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9910a0d76cfa_38.situation = .yes ∧ e.responseScope check_9910a0d76cfa_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9910a0d76cfa_38.branch e = .yes ∧
    e.record check_9910a0d76cfa_38.branch check_9910a0d76cfa_38.response = .yes :=
  documented_iff check_9910a0d76cfa_38 e
example : tests check_9910a0d76cfa_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第三十九条（节选）　违反本条例规定，挪用住房公积金的，依法追回被挪用的住房公积金，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_9910a0d76cfa_39 : Rule :=
  ⟨"违反本条例规定，挪用住房公积金的", "依法追回被挪用的住房公积金，没收违法所得", .impose⟩
theorem rule_9910a0d76cfa_39 (e : Evidence) :
    inspectCase check_9910a0d76cfa_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9910a0d76cfa_39.situation = .yes ∧ e.responseScope check_9910a0d76cfa_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9910a0d76cfa_39.branch e = .yes ∧
    e.record check_9910a0d76cfa_39.branch check_9910a0d76cfa_39.response = .yes :=
  documented_iff check_9910a0d76cfa_39 e
example : tests check_9910a0d76cfa_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第二十三条（节选）　侵占公共体育设施建设预留地或者擅自改变其用途的，由土地、规划行政主管部门依据各自职责责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_4d6bf2d4a39f_23 : Rule :=
  ⟨"侵占公共体育设施建设预留地或者擅自改变其用途的", "由土地、规划行政主管部门依据各自职责责令限期改正", .rectify⟩
theorem rule_4d6bf2d4a39f_23 (e : Evidence) :
    inspectCase check_4d6bf2d4a39f_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d6bf2d4a39f_23.situation = .yes ∧ e.responseScope check_4d6bf2d4a39f_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d6bf2d4a39f_23.branch e = .yes ∧
    e.record check_4d6bf2d4a39f_23.branch check_4d6bf2d4a39f_23.response = .yes :=
  documented_iff check_4d6bf2d4a39f_23 e
example : tests check_4d6bf2d4a39f_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第五十五条（节选）　违反本条例规定，犬只伤害他人后，养犬人不立即将受害人送至医疗机构诊治或者未先行垫付医疗费用的，由公安机关没收犬只，注销犬只登记注册，并处三千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_8d9d6755b5dc_55 : Rule :=
  ⟨"违反本条例规定，犬只伤害他人后，养犬人不立即将受害人送至医疗机构诊治或者未先行垫付医疗费用的", "由公安机关没收犬只，注销犬只登记注册，并处三千元罚款", .impose⟩
theorem rule_8d9d6755b5dc_55 (e : Evidence) :
    inspectCase check_8d9d6755b5dc_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d9d6755b5dc_55.situation = .yes ∧ e.responseScope check_8d9d6755b5dc_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d9d6755b5dc_55.branch e = .yes ∧
    e.record check_8d9d6755b5dc_55.branch check_8d9d6755b5dc_55.response = .yes :=
  documented_iff check_8d9d6755b5dc_55 e
example : tests check_8d9d6755b5dc_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第四十六条（节选）　违反治安管理规定的，由公安机关按照《中华人民共和国治安管理处罚法》的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0d7fe684ef23_46 : Rule :=
  ⟨"违反治安管理规定的", "由公安机关按照《中华人民共和国治安管理处罚法》的规定予以处罚", .impose⟩
theorem rule_0d7fe684ef23_46 (e : Evidence) :
    inspectCase check_0d7fe684ef23_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d7fe684ef23_46.situation = .yes ∧ e.responseScope check_0d7fe684ef23_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d7fe684ef23_46.branch e = .yes ∧
    e.record check_0d7fe684ef23_46.branch check_0d7fe684ef23_46.response = .yes :=
  documented_iff check_0d7fe684ef23_46 e
example : tests check_0d7fe684ef23_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第四十九条（节选）　违反本条例第九条规定，给他人造成损害的，应当承担相应的法律责任；
明示条件分句·追责前提及认定核对
-/
def check_e25811167d23_49 : Rule :=
  ⟨"违反本条例第九条规定，给他人造成损害的", "应当承担相应的法律责任", .liability⟩
theorem rule_e25811167d23_49 (e : Evidence) :
    inspectCase check_e25811167d23_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e25811167d23_49.situation = .yes ∧ e.responseScope check_e25811167d23_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e25811167d23_49.branch e = .yes ∧
    e.record check_e25811167d23_49.branch check_e25811167d23_49.response = .yes :=
  documented_iff check_e25811167d23_49 e
example : tests check_e25811167d23_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第四十四条（节选）　客运出租汽车经营者、驾驶员违反治安管理相关规定的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_3d90e3285a65_44 : Rule :=
  ⟨"客运出租汽车经营者、驾驶员违反治安管理相关规定的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚", .impose⟩
theorem rule_3d90e3285a65_44 (e : Evidence) :
    inspectCase check_3d90e3285a65_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d90e3285a65_44.situation = .yes ∧ e.responseScope check_3d90e3285a65_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d90e3285a65_44.branch e = .yes ∧
    e.record check_3d90e3285a65_44.branch check_3d90e3285a65_44.response = .yes :=
  documented_iff check_3d90e3285a65_44 e
example : tests check_3d90e3285a65_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第四十五条（节选）　违反本条例规定，其行为违反《中华人民共和国治安管理处罚法》的，依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_79e935a19015_45 : Rule :=
  ⟨"违反本条例规定，其行为违反《中华人民共和国治安管理处罚法》的", "依法予以处罚", .impose⟩
theorem rule_79e935a19015_45 (e : Evidence) :
    inspectCase check_79e935a19015_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79e935a19015_45.situation = .yes ∧ e.responseScope check_79e935a19015_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79e935a19015_45.branch e = .yes ∧
    e.record check_79e935a19015_45.branch check_79e935a19015_45.response = .yes :=
  documented_iff check_79e935a19015_45 e
example : tests check_79e935a19015_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第四十条（节选）　贪污、挪用特困救助资金的，依法追究其法律责任。
明示条件分句·追责前提及认定核对
-/
def check_8a3ff8ccc4bd_40 : Rule :=
  ⟨"贪污、挪用特困救助资金的", "依法追究其法律责任", .liability⟩
theorem rule_8a3ff8ccc4bd_40 (e : Evidence) :
    inspectCase check_8a3ff8ccc4bd_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a3ff8ccc4bd_40.situation = .yes ∧ e.responseScope check_8a3ff8ccc4bd_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a3ff8ccc4bd_40.branch e = .yes ∧
    e.record check_8a3ff8ccc4bd_40.branch check_8a3ff8ccc4bd_40.response = .yes :=
  documented_iff check_8a3ff8ccc4bd_40 e
example : tests check_8a3ff8ccc4bd_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第七十条（节选）　违反本条例规定，擅自改变已注册登记的机动车外形和技术数据的，由公安机关交通管理部门责令恢复原状，并处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_58a46af76686_70 : Rule :=
  ⟨"违反本条例规定，擅自改变已注册登记的机动车外形和技术数据的", "由公安机关交通管理部门责令恢复原状，并处五百元罚款", .impose⟩
theorem rule_58a46af76686_70 (e : Evidence) :
    inspectCase check_58a46af76686_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_58a46af76686_70.situation = .yes ∧ e.responseScope check_58a46af76686_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_58a46af76686_70.branch e = .yes ∧
    e.record check_58a46af76686_70.branch check_58a46af76686_70.response = .yes :=
  documented_iff check_58a46af76686_70 e
example : tests check_58a46af76686_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第七十三条（节选）　违反本条例规定，机动车驾驶培训教练员饮酒后在道路上教练学员驾驶机动车的，由公安机关交通管理部门处一千元罚款，暂扣六个月机动车驾驶证；
明示条件分句·处罚条件及认定核对
-/
def check_58a46af76686_73 : Rule :=
  ⟨"违反本条例规定，机动车驾驶培训教练员饮酒后在道路上教练学员驾驶机动车的", "由公安机关交通管理部门处一千元罚款，暂扣六个月机动车驾驶证", .impose⟩
theorem rule_58a46af76686_73 (e : Evidence) :
    inspectCase check_58a46af76686_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_58a46af76686_73.situation = .yes ∧ e.responseScope check_58a46af76686_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_58a46af76686_73.branch e = .yes ∧
    e.record check_58a46af76686_73.branch check_58a46af76686_73.response = .yes :=
  documented_iff check_58a46af76686_73 e
example : tests check_58a46af76686_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
