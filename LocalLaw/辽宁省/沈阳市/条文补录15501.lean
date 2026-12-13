import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第三十七条（节选）　违反本条例的规定，挪用住房公积金的，按照国家有关规定，追回挪用的住房公积金，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_6ea5e7686920_37 : Rule :=
  ⟨"违反本条例的规定，挪用住房公积金的", "按照国家有关规定，追回挪用的住房公积金，没收违法所得", .impose⟩
theorem rule_6ea5e7686920_37 (e : Evidence) :
    inspectCase check_6ea5e7686920_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ea5e7686920_37.situation = .yes ∧ e.responseScope check_6ea5e7686920_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ea5e7686920_37.branch e = .yes ∧
    e.record check_6ea5e7686920_37.branch check_6ea5e7686920_37.response = .yes :=
  documented_iff check_6ea5e7686920_37 e
example : tests check_6ea5e7686920_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第三十七条（节选）　违反本条例第十三条第三款、第十四条、第十八条、第十九条规定，再生资源回收经营者，未按照规定向公安机关备案，回收生产性废旧金属未按照有关规定如实登记，收购禁止收购物品的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_66861cdfde92_37 : Rule :=
  ⟨"违反本条例第十三条第三款、第十四条、第十八条、第十九条规定，再生资源回收经营者，未按照规定向公安机关备案，回收生产性废旧金属未按照有关规定如实登记，收购禁止收购物品的", "由公安机关依法处罚", .impose⟩
theorem rule_66861cdfde92_37 (e : Evidence) :
    inspectCase check_66861cdfde92_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66861cdfde92_37.situation = .yes ∧ e.responseScope check_66861cdfde92_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66861cdfde92_37.branch e = .yes ∧
    e.record check_66861cdfde92_37.branch check_66861cdfde92_37.response = .yes :=
  documented_iff check_66861cdfde92_37 e
example : tests check_66861cdfde92_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三十九条（节选）　违反本条例第二十二条第一款规定，擅自将已投入使用的配建、增建停车场停止使用或者改作他用的，由公安机关交通管理部门责令限期改正，恢复原状。
明示条件分句·责令事项及前提核对
-/
def check_2429ea763ce3_39 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，擅自将已投入使用的配建、增建停车场停止使用或者改作他用的", "由公安机关交通管理部门责令限期改正，恢复原状", .rectify⟩
theorem rule_2429ea763ce3_39 (e : Evidence) :
    inspectCase check_2429ea763ce3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2429ea763ce3_39.situation = .yes ∧ e.responseScope check_2429ea763ce3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2429ea763ce3_39.branch e = .yes ∧
    e.record check_2429ea763ce3_39.branch check_2429ea763ce3_39.response = .yes :=
  documented_iff check_2429ea763ce3_39 e
example : tests check_2429ea763ce3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第四十五条（节选）　违反本条例第十九条第一款、第三十七条规定，擅自设置、损毁道路停车泊位，擅自挪移、破坏或者拆除道路停车设备、设施，在道路停车收费设备上涂划或者张贴标语、广告，悬挂招牌的，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_2429ea763ce3_45 : Rule :=
  ⟨"违反本条例第十九条第一款、第三十七条规定，擅自设置、损毁道路停车泊位，擅自挪移、破坏或者拆除道路停车设备、设施，在道路停车收费设备上涂划或者张贴标语、广告，悬挂招牌的", "依法承担民事责任", .liability⟩
theorem rule_2429ea763ce3_45 (e : Evidence) :
    inspectCase check_2429ea763ce3_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2429ea763ce3_45.situation = .yes ∧ e.responseScope check_2429ea763ce3_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2429ea763ce3_45.branch e = .yes ∧
    e.record check_2429ea763ce3_45.branch check_2429ea763ce3_45.response = .yes :=
  documented_iff check_2429ea763ce3_45 e
example : tests check_2429ea763ce3_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第三十六条（节选）　违反本条例规定，在政务数据资源共享或者开放过程中违反安全管理规定，泄露国家秘密、商业秘密和个人信息的，依照相关法律、法规的规定给予处罚。
明示条件分句·处理依据转引核对
-/
def check_b0fc2a046ba2_36 : Rule :=
  ⟨"违反本条例规定，在政务数据资源共享或者开放过程中违反安全管理规定，泄露国家秘密、商业秘密和个人信息的", "依照相关法律、法规的规定给予处罚", .refer⟩
theorem rule_b0fc2a046ba2_36 (e : Evidence) :
    inspectCase check_b0fc2a046ba2_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b0fc2a046ba2_36.situation = .yes ∧ e.responseScope check_b0fc2a046ba2_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b0fc2a046ba2_36.branch e = .yes ∧
    e.record check_b0fc2a046ba2_36.branch check_b0fc2a046ba2_36.response = .yes :=
  documented_iff check_b0fc2a046ba2_36 e
example : tests check_b0fc2a046ba2_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第三十四条（节选）　市城建管理、城市规划、环境保护、公安、工商和旅游等有关行政部门违反本条例规定，滥用职权、玩忽职守、徇私舞弊，造成严重后果的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_61f5ef844891_34 : Rule :=
  ⟨"市城建管理、城市规划、环境保护、公安、工商和旅游等有关行政部门违反本条例规定，滥用职权、玩忽职守、徇私舞弊，造成严重后果的", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_61f5ef844891_34 (e : Evidence) :
    inspectCase check_61f5ef844891_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61f5ef844891_34.situation = .yes ∧ e.responseScope check_61f5ef844891_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61f5ef844891_34.branch e = .yes ∧
    e.record check_61f5ef844891_34.branch check_61f5ef844891_34.response = .yes :=
  documented_iff check_61f5ef844891_34 e
example : tests check_61f5ef844891_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第四十四条（节选）　市和区、县（市）职业卫生监督管理部门不履行本条例规定的职责，滥用职权、玩忽职守、徇私舞弊的，依法对直接负责的主管人员和其他直接责任人员给予记大过或者降级的处分；
明示条件分句·处分对象及认定核对
-/
def check_2510e7210ace_44 : Rule :=
  ⟨"市和区、县（市）职业卫生监督管理部门不履行本条例规定的职责，滥用职权、玩忽职守、徇私舞弊的", "依法对直接负责的主管人员和其他直接责任人员给予记大过或者降级的处分", .discipline⟩
theorem rule_2510e7210ace_44 (e : Evidence) :
    inspectCase check_2510e7210ace_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2510e7210ace_44.situation = .yes ∧ e.responseScope check_2510e7210ace_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2510e7210ace_44.branch e = .yes ∧
    e.record check_2510e7210ace_44.branch check_2510e7210ace_44.response = .yes :=
  documented_iff check_2510e7210ace_44 e
example : tests check_2510e7210ace_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
