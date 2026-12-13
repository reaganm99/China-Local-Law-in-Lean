import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第四十八条（节选）　违反本条例第二十二条规定的，依照《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法》、《中华人民共和国药品管理法》等有关规定进行处罚。
明示条件分句·处理依据转引核对
-/
def check_2e4d9cf7473b_48 : Rule :=
  ⟨"违反本条例第二十二条规定的", "依照《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法》、《中华人民共和国药品管理法》等有关规定进行处罚", .refer⟩
theorem rule_2e4d9cf7473b_48 (e : Evidence) :
    inspectCase check_2e4d9cf7473b_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e4d9cf7473b_48.situation = .yes ∧ e.responseScope check_2e4d9cf7473b_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e4d9cf7473b_48.branch e = .yes ∧
    e.record check_2e4d9cf7473b_48.branch check_2e4d9cf7473b_48.response = .yes :=
  documented_iff check_2e4d9cf7473b_48 e
example : tests check_2e4d9cf7473b_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第五十一条（节选）　企业违反本条例规定，无正当理由降低协商代表工资、福利待遇标准的，由县级以上人民政府人力资源和社会保障行政部门，责令企业补发其应得的工资、福利待遇。
明示条件分句·责令事项及前提核对
-/
def check_044effc70ce4_51 : Rule :=
  ⟨"企业违反本条例规定，无正当理由降低协商代表工资、福利待遇标准的", "由县级以上人民政府人力资源和社会保障行政部门，责令企业补发其应得的工资、福利待遇", .rectify⟩
theorem rule_044effc70ce4_51 (e : Evidence) :
    inspectCase check_044effc70ce4_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_044effc70ce4_51.situation = .yes ∧ e.responseScope check_044effc70ce4_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_044effc70ce4_51.branch e = .yes ∧
    e.record check_044effc70ce4_51.branch check_044effc70ce4_51.response = .yes :=
  documented_iff check_044effc70ce4_51 e
example : tests check_044effc70ce4_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第五十七条（节选）　对使用伪造、变造、买卖拖拉机、联合收割机号牌、行驶证、驾驶证、登记证书的，由县级以上农业机械安全监理机构处二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_5659c0141131_57 : Rule :=
  ⟨"对使用伪造、变造、买卖拖拉机、联合收割机号牌、行驶证、驾驶证、登记证书的", "由县级以上农业机械安全监理机构处二千元罚款", .impose⟩
theorem rule_5659c0141131_57 (e : Evidence) :
    inspectCase check_5659c0141131_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5659c0141131_57.situation = .yes ∧ e.responseScope check_5659c0141131_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5659c0141131_57.branch e = .yes ∧
    e.record check_5659c0141131_57.branch check_5659c0141131_57.response = .yes :=
  documented_iff check_5659c0141131_57 e
example : tests check_5659c0141131_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第四十二条（节选）　农村审计人员玩忽职守、滥用职权、徇私舞弊、泄露秘密的，依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_533c0384460f_42 : Rule :=
  ⟨"农村审计人员玩忽职守、滥用职权、徇私舞弊、泄露秘密的", "依法给予处分", .discipline⟩
theorem rule_533c0384460f_42 (e : Evidence) :
    inspectCase check_533c0384460f_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_533c0384460f_42.situation = .yes ∧ e.responseScope check_533c0384460f_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_533c0384460f_42.branch e = .yes ∧
    e.record check_533c0384460f_42.branch check_533c0384460f_42.response = .yes :=
  documented_iff check_533c0384460f_42 e
example : tests check_533c0384460f_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第二十七条（节选）　用人单位违反劳动保障法律、法规或者规章延长劳动者工作时间的，由劳动保障主管部门给予警告，责令限期改正，并可以按照受侵害的劳动者每人一百元以上五百元以下的标准计算，处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_83574a9fca6b_27 : Rule :=
  ⟨"用人单位违反劳动保障法律、法规或者规章延长劳动者工作时间的", "由劳动保障主管部门给予警告，责令限期改正，并可以按照受侵害的劳动者每人一百元以上五百元以下的标准计算，处以罚款", .impose⟩
theorem rule_83574a9fca6b_27 (e : Evidence) :
    inspectCase check_83574a9fca6b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83574a9fca6b_27.situation = .yes ∧ e.responseScope check_83574a9fca6b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83574a9fca6b_27.branch e = .yes ∧
    e.record check_83574a9fca6b_27.branch check_83574a9fca6b_27.response = .yes :=
  documented_iff check_83574a9fca6b_27 e
example : tests check_83574a9fca6b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第五十条（节选）　租赁经营或者承包经营违反本条例规定招用劳动者，给劳动者造成损害的，出租人、发包人与承租人或者承包人承担连带赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_3d8c3a79e706_50 : Rule :=
  ⟨"租赁经营或者承包经营违反本条例规定招用劳动者，给劳动者造成损害的", "出租人、发包人与承租人或者承包人承担连带赔偿责任", .compensate⟩
theorem rule_3d8c3a79e706_50 (e : Evidence) :
    inspectCase check_3d8c3a79e706_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d8c3a79e706_50.situation = .yes ∧ e.responseScope check_3d8c3a79e706_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d8c3a79e706_50.branch e = .yes ∧
    e.record check_3d8c3a79e706_50.branch check_3d8c3a79e706_50.response = .yes :=
  documented_iff check_3d8c3a79e706_50 e
example : tests check_3d8c3a79e706_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第二十八条（节选）　妨碍语言文字工作部门及其他有关部门的工作人员依法执行公务的，由公安机关依照有关法律、法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_df63dd0f45c9_28 : Rule :=
  ⟨"妨碍语言文字工作部门及其他有关部门的工作人员依法执行公务的", "由公安机关依照有关法律、法规予以处罚", .impose⟩
theorem rule_df63dd0f45c9_28 (e : Evidence) :
    inspectCase check_df63dd0f45c9_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df63dd0f45c9_28.situation = .yes ∧ e.responseScope check_df63dd0f45c9_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df63dd0f45c9_28.branch e = .yes ∧
    e.record check_df63dd0f45c9_28.branch check_df63dd0f45c9_28.response = .yes :=
  documented_iff check_df63dd0f45c9_28 e
example : tests check_df63dd0f45c9_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第四十九条（节选）　对本条例第四十六条规定，由城镇饮用水水源管理机构管理和处罚的事项，没有设立饮用水水源管理机构的地方或者涉及违法行为情节严重、数额较大的，由相关主管部门按照管理职权进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_38d11e89674b_49 : Rule :=
  ⟨"对本条例第四十六条规定，由城镇饮用水水源管理机构管理和处罚的事项，没有设立饮用水水源管理机构的地方或者涉及违法行为情节严重、数额较大的", "由相关主管部门按照管理职权进行处罚", .impose⟩
theorem rule_38d11e89674b_49 (e : Evidence) :
    inspectCase check_38d11e89674b_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38d11e89674b_49.situation = .yes ∧ e.responseScope check_38d11e89674b_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38d11e89674b_49.branch e = .yes ∧
    e.record check_38d11e89674b_49.branch check_38d11e89674b_49.response = .yes :=
  documented_iff check_38d11e89674b_49 e
example : tests check_38d11e89674b_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第九十四条（节选）　行政机关、公共企事业单位以及其他数据处理者对数据安全事件情况隐瞒不报、谎报或者拖延不报的，由有关主管部门责令改正，给予通报批评；
明示条件分句·责令事项及前提核对
-/
def check_d64efb7df639_94 : Rule :=
  ⟨"行政机关、公共企事业单位以及其他数据处理者对数据安全事件情况隐瞒不报、谎报或者拖延不报的", "由有关主管部门责令改正，给予通报批评", .rectify⟩
theorem rule_d64efb7df639_94 (e : Evidence) :
    inspectCase check_d64efb7df639_94 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d64efb7df639_94.situation = .yes ∧ e.responseScope check_d64efb7df639_94.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d64efb7df639_94.branch e = .yes ∧
    e.record check_d64efb7df639_94.branch check_d64efb7df639_94.response = .yes :=
  documented_iff check_d64efb7df639_94 e
example : tests check_d64efb7df639_94 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第四十九条（节选）　对于违反矿山安全法律、法规、规程和规范造成伤亡事故的，按照法律、法规的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_6661b50fcd3a_49 : Rule :=
  ⟨"对于违反矿山安全法律、法规、规程和规范造成伤亡事故的", "按照法律、法规的规定处罚", .refer⟩
theorem rule_6661b50fcd3a_49 (e : Evidence) :
    inspectCase check_6661b50fcd3a_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6661b50fcd3a_49.situation = .yes ∧ e.responseScope check_6661b50fcd3a_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6661b50fcd3a_49.branch e = .yes ∧
    e.record check_6661b50fcd3a_49.branch check_6661b50fcd3a_49.response = .yes :=
  documented_iff check_6661b50fcd3a_49 e
example : tests check_6661b50fcd3a_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第八十九条（节选）　擅自将投入使用的公共建筑、商业街区、居住区、大（中）型建筑等的停车场，停止使用或者改作他用的，由公安机关交通管理部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_cf489207f45e_89 : Rule :=
  ⟨"擅自将投入使用的公共建筑、商业街区、居住区、大（中）型建筑等的停车场，停止使用或者改作他用的", "由公安机关交通管理部门责令限期改正", .rectify⟩
theorem rule_cf489207f45e_89 (e : Evidence) :
    inspectCase check_cf489207f45e_89 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf489207f45e_89.situation = .yes ∧ e.responseScope check_cf489207f45e_89.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf489207f45e_89.branch e = .yes ∧
    e.record check_cf489207f45e_89.branch check_cf489207f45e_89.response = .yes :=
  documented_iff check_cf489207f45e_89 e
example : tests check_cf489207f45e_89 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第五十二条（节选）　违反本条例规定，按照有关法律法规除对单位进行罚款外，还应当对单位法定代表人和直接责任人处以罚款的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_35b941641280_52 : Rule :=
  ⟨"违反本条例规定，按照有关法律法规除对单位进行罚款外，还应当对单位法定代表人和直接责任人处以罚款的", "从其规定", .refer⟩
theorem rule_35b941641280_52 (e : Evidence) :
    inspectCase check_35b941641280_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35b941641280_52.situation = .yes ∧ e.responseScope check_35b941641280_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35b941641280_52.branch e = .yes ∧
    e.record check_35b941641280_52.branch check_35b941641280_52.response = .yes :=
  documented_iff check_35b941641280_52 e
example : tests check_35b941641280_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二十八条（节选）　擅自宣传张贴诊治性病广告的，由工商行政管理部门依照《广告管理条例》的有关规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_6af593f55ae3_28 : Rule :=
  ⟨"擅自宣传张贴诊治性病广告的", "由工商行政管理部门依照《广告管理条例》的有关规定进行处罚", .impose⟩
theorem rule_6af593f55ae3_28 (e : Evidence) :
    inspectCase check_6af593f55ae3_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6af593f55ae3_28.situation = .yes ∧ e.responseScope check_6af593f55ae3_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6af593f55ae3_28.branch e = .yes ∧
    e.record check_6af593f55ae3_28.branch check_6af593f55ae3_28.response = .yes :=
  documented_iff check_6af593f55ae3_28 e
example : tests check_6af593f55ae3_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十四条（节选）　对违反本条例第十九条规定，擅自挪用事业性、行政性收费资金的，财政、审计部门应将其违法动用的资金全部没收。
明示条件分句·处罚条件及认定核对
-/
def check_bc76a49b776c_24 : Rule :=
  ⟨"对违反本条例第十九条规定，擅自挪用事业性、行政性收费资金的", "财政、审计部门应将其违法动用的资金全部没收", .impose⟩
theorem rule_bc76a49b776c_24 (e : Evidence) :
    inspectCase check_bc76a49b776c_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc76a49b776c_24.situation = .yes ∧ e.responseScope check_bc76a49b776c_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc76a49b776c_24.branch e = .yes ∧
    e.record check_bc76a49b776c_24.branch check_bc76a49b776c_24.response = .yes :=
  documented_iff check_bc76a49b776c_24 e
example : tests check_bc76a49b776c_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十七条（节选）　对冒充、谩骂、殴打执罚、收费人员，或妨碍执罚、收费人员执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处理。
明示条件分句·处罚条件及认定核对
-/
def check_bc76a49b776c_27 : Rule :=
  ⟨"对冒充、谩骂、殴打执罚、收费人员，或妨碍执罚、收费人员执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处理", .impose⟩
theorem rule_bc76a49b776c_27 (e : Evidence) :
    inspectCase check_bc76a49b776c_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc76a49b776c_27.situation = .yes ∧ e.responseScope check_bc76a49b776c_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc76a49b776c_27.branch e = .yes ∧
    e.record check_bc76a49b776c_27.branch check_bc76a49b776c_27.response = .yes :=
  documented_iff check_bc76a49b776c_27 e
example : tests check_bc76a49b776c_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第三十条（节选）　违反本条例第十条，损毁或者擅自移动文物保护设施和标志的，由县级以上人民政府文物行政部门给予警告，责令恢复原状；
明示条件分句·处罚条件及认定核对
-/
def check_79b0a8d5c013_30 : Rule :=
  ⟨"违反本条例第十条，损毁或者擅自移动文物保护设施和标志的", "由县级以上人民政府文物行政部门给予警告，责令恢复原状", .impose⟩
theorem rule_79b0a8d5c013_30 (e : Evidence) :
    inspectCase check_79b0a8d5c013_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79b0a8d5c013_30.situation = .yes ∧ e.responseScope check_79b0a8d5c013_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79b0a8d5c013_30.branch e = .yes ∧
    e.record check_79b0a8d5c013_30.branch check_79b0a8d5c013_30.response = .yes :=
  documented_iff check_79b0a8d5c013_30 e
example : tests check_79b0a8d5c013_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第三十三条（节选）　违反本条例第十一条第二款规定，行驶的机动车排放黑烟等明显可视污染物的，生态环境主管部门取证后，由公安机关交通管理部门责令限期维修，对机动车驾驶人处一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d42be48565b9_33 : Rule :=
  ⟨"违反本条例第十一条第二款规定，行驶的机动车排放黑烟等明显可视污染物的", "生态环境主管部门取证后，由公安机关交通管理部门责令限期维修，对机动车驾驶人处一百元罚款", .impose⟩
theorem rule_d42be48565b9_33 (e : Evidence) :
    inspectCase check_d42be48565b9_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d42be48565b9_33.situation = .yes ∧ e.responseScope check_d42be48565b9_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d42be48565b9_33.branch e = .yes ∧
    e.record check_d42be48565b9_33.branch check_d42be48565b9_33.response = .yes :=
  documented_iff check_d42be48565b9_33 e
example : tests check_d42be48565b9_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第五十一条（节选）　村民选举委员会不主持工作移交或者上一届村民委员会不办理移交手续的，由乡、民族乡、镇的人民政府责令改正；
明示条件分句·责令事项及前提核对
-/
def check_7844bf58a150_51 : Rule :=
  ⟨"村民选举委员会不主持工作移交或者上一届村民委员会不办理移交手续的", "由乡、民族乡、镇的人民政府责令改正", .rectify⟩
theorem rule_7844bf58a150_51 (e : Evidence) :
    inspectCase check_7844bf58a150_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7844bf58a150_51.situation = .yes ∧ e.responseScope check_7844bf58a150_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7844bf58a150_51.branch e = .yes ∧
    e.record check_7844bf58a150_51.branch check_7844bf58a150_51.response = .yes :=
  documented_iff check_7844bf58a150_51 e
example : tests check_7844bf58a150_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十七条（节选）　从事母婴保健工作的人员违反本条例规定，出具虚假医学证明或者进行胎儿性别鉴定的，由医疗保健机构或者卫生行政部门给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_ef929c25537b_37 : Rule :=
  ⟨"从事母婴保健工作的人员违反本条例规定，出具虚假医学证明或者进行胎儿性别鉴定的", "由医疗保健机构或者卫生行政部门给予行政处分", .discipline⟩
theorem rule_ef929c25537b_37 (e : Evidence) :
    inspectCase check_ef929c25537b_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef929c25537b_37.situation = .yes ∧ e.responseScope check_ef929c25537b_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef929c25537b_37.branch e = .yes ∧
    e.record check_ef929c25537b_37.branch check_ef929c25537b_37.response = .yes :=
  documented_iff check_ef929c25537b_37 e
example : tests check_ef929c25537b_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第五十六条（节选）　网络运营者违反本条例规定，未履行管理责任的，由网信、电信、公安、国家安全、新闻出版、广播电视等有关部门按照职责责令改正；
明示条件分句·责令事项及前提核对
-/
def check_a981f432ac65_56 : Rule :=
  ⟨"网络运营者违反本条例规定，未履行管理责任的", "由网信、电信、公安、国家安全、新闻出版、广播电视等有关部门按照职责责令改正", .rectify⟩
theorem rule_a981f432ac65_56 (e : Evidence) :
    inspectCase check_a981f432ac65_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a981f432ac65_56.situation = .yes ∧ e.responseScope check_a981f432ac65_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a981f432ac65_56.branch e = .yes ∧
    e.record check_a981f432ac65_56.branch check_a981f432ac65_56.response = .yes :=
  documented_iff check_a981f432ac65_56 e
example : tests check_a981f432ac65_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第三十三条（节选）　水能资源开发利用项目未经验收或者验收不合格即投入运行的，责令改正，没收违法所得，处工程合同价款百分之二以上百分之四以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_a85a2dc4d327_33 : Rule :=
  ⟨"水能资源开发利用项目未经验收或者验收不合格即投入运行的", "责令改正，没收违法所得，处工程合同价款百分之二以上百分之四以下的罚款", .impose⟩
theorem rule_a85a2dc4d327_33 (e : Evidence) :
    inspectCase check_a85a2dc4d327_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a85a2dc4d327_33.situation = .yes ∧ e.responseScope check_a85a2dc4d327_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a85a2dc4d327_33.branch e = .yes ∧
    e.record check_a85a2dc4d327_33.branch check_a85a2dc4d327_33.response = .yes :=
  documented_iff check_a85a2dc4d327_33 e
example : tests check_a85a2dc4d327_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第四十七条（节选）　违反本条例第三十八条规定，未向测绘地理信息主管部门备案的，由县级以上人民政府测绘地理信息主管部门给予警告，责令改正。
明示条件分句·处罚条件及认定核对
-/
def check_6d08c8f9923f_47 : Rule :=
  ⟨"违反本条例第三十八条规定，未向测绘地理信息主管部门备案的", "由县级以上人民政府测绘地理信息主管部门给予警告，责令改正", .impose⟩
theorem rule_6d08c8f9923f_47 (e : Evidence) :
    inspectCase check_6d08c8f9923f_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d08c8f9923f_47.situation = .yes ∧ e.responseScope check_6d08c8f9923f_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d08c8f9923f_47.branch e = .yes ∧
    e.record check_6d08c8f9923f_47.branch check_6d08c8f9923f_47.response = .yes :=
  documented_iff check_6d08c8f9923f_47 e
example : tests check_6d08c8f9923f_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三十三条（节选）　消费者在商品交易市场、展销会、租赁柜台购买商品或者接受服务，受到人身、财产损害的，商品交易市场经营者、展销会举办者、柜台出租者有协助消费者获得赔偿的义务。
明示条件分句·赔偿和致损归属核对
-/
def check_e9cd50e8c94a_33 : Rule :=
  ⟨"消费者在商品交易市场、展销会、租赁柜台购买商品或者接受服务，受到人身、财产损害的", "商品交易市场经营者、展销会举办者、柜台出租者有协助消费者获得赔偿的义务", .compensate⟩
theorem rule_e9cd50e8c94a_33 (e : Evidence) :
    inspectCase check_e9cd50e8c94a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9cd50e8c94a_33.situation = .yes ∧ e.responseScope check_e9cd50e8c94a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9cd50e8c94a_33.branch e = .yes ∧
    e.record check_e9cd50e8c94a_33.branch check_e9cd50e8c94a_33.response = .yes :=
  documented_iff check_e9cd50e8c94a_33 e
example : tests check_e9cd50e8c94a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十八条（节选）　违反本条例第八条五项之一的、第十五条三款之一的、第十六条规定的，由民族事务管理部门会同有关部门给予警告，并责令改正。
明示条件分句·处罚条件及认定核对
-/
def check_218f4dce1bfa_18 : Rule :=
  ⟨"违反本条例第八条五项之一的、第十五条三款之一的、第十六条规定的", "由民族事务管理部门会同有关部门给予警告，并责令改正", .impose⟩
theorem rule_218f4dce1bfa_18 (e : Evidence) :
    inspectCase check_218f4dce1bfa_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_218f4dce1bfa_18.situation = .yes ∧ e.responseScope check_218f4dce1bfa_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_218f4dce1bfa_18.branch e = .yes ∧
    e.record check_218f4dce1bfa_18.branch check_218f4dce1bfa_18.response = .yes :=
  documented_iff check_218f4dce1bfa_18 e
example : tests check_218f4dce1bfa_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第五十条（节选）　违反本条例第三十七条规定，非法出售、收购、运输、携带或者以其它方式经营利用重点保护水生野生动物及其产品的，由市场监督主管部门或者渔业行政主管部门没收实物和违法所得，可以并处相当于实物价值十倍以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_cd30c5ab4628_50 : Rule :=
  ⟨"违反本条例第三十七条规定，非法出售、收购、运输、携带或者以其它方式经营利用重点保护水生野生动物及其产品的", "由市场监督主管部门或者渔业行政主管部门没收实物和违法所得，可以并处相当于实物价值十倍以下罚款", .impose⟩
theorem rule_cd30c5ab4628_50 (e : Evidence) :
    inspectCase check_cd30c5ab4628_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd30c5ab4628_50.situation = .yes ∧ e.responseScope check_cd30c5ab4628_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd30c5ab4628_50.branch e = .yes ∧
    e.record check_cd30c5ab4628_50.branch check_cd30c5ab4628_50.response = .yes :=
  documented_iff check_cd30c5ab4628_50 e
example : tests check_cd30c5ab4628_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第八十条（节选）　违反本条例第四十三条第二款的规定，受委托的环境影响评价机构、环境监测机构以及从事环境监测设备和防治污染设施维护、运营的机构，在有关环境服务活动中弄虚作假，对造成的环境污染和生态破坏负有责任的，除依照有关法律法规规定予以处罚外，还应当与造成环境污染和生态破坏的其他责任者承担连带责任。
明示条件分句·处罚条件及认定核对
-/
def check_e8d0998cc9fc_80 : Rule :=
  ⟨"违反本条例第四十三条第二款的规定，受委托的环境影响评价机构、环境监测机构以及从事环境监测设备和防治污染设施维护、运营的机构，在有关环境服务活动中弄虚作假，对造成的环境污染和生态破坏负有责任的", "除依照有关法律法规规定予以处罚外，还应当与造成环境污染和生态破坏的其他责任者承担连带责任", .impose⟩
theorem rule_e8d0998cc9fc_80 (e : Evidence) :
    inspectCase check_e8d0998cc9fc_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8d0998cc9fc_80.situation = .yes ∧ e.responseScope check_e8d0998cc9fc_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8d0998cc9fc_80.branch e = .yes ∧
    e.record check_e8d0998cc9fc_80.branch check_e8d0998cc9fc_80.response = .yes :=
  documented_iff check_e8d0998cc9fc_80 e
example : tests check_e8d0998cc9fc_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第四十五条（节选）　违反本条例第二十八条规定，非法收购废旧电力设施器材设备的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d70b7ebaa6e2_45 : Rule :=
  ⟨"违反本条例第二十八条规定，非法收购废旧电力设施器材设备的", "由公安机关依法处罚", .impose⟩
theorem rule_d70b7ebaa6e2_45 (e : Evidence) :
    inspectCase check_d70b7ebaa6e2_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d70b7ebaa6e2_45.situation = .yes ∧ e.responseScope check_d70b7ebaa6e2_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d70b7ebaa6e2_45.branch e = .yes ∧
    e.record check_d70b7ebaa6e2_45.branch check_d70b7ebaa6e2_45.response = .yes :=
  documented_iff check_d70b7ebaa6e2_45 e
example : tests check_d70b7ebaa6e2_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第二十五条（节选）　妨碍自然保护区管理人员执行公务的，由公安机关依据《中华人民共和国治安管理处罚条例》的规定给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_28637dc7c46c_25 : Rule :=
  ⟨"妨碍自然保护区管理人员执行公务的", "由公安机关依据《中华人民共和国治安管理处罚条例》的规定给予处罚", .impose⟩
theorem rule_28637dc7c46c_25 (e : Evidence) :
    inspectCase check_28637dc7c46c_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_28637dc7c46c_25.situation = .yes ∧ e.responseScope check_28637dc7c46c_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_28637dc7c46c_25.branch e = .yes ∧
    e.record check_28637dc7c46c_25.branch check_28637dc7c46c_25.response = .yes :=
  documented_iff check_28637dc7c46c_25 e
example : tests check_28637dc7c46c_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第五十二条（节选）　违反本条例第二十二条第一款规定，医疗机构设置药房或者药柜不符合药品购进、验收、保管、储存规定的，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_2ec210b2fe84_52 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，医疗机构设置药房或者药柜不符合药品购进、验收、保管、储存规定的", "责令限期改正", .rectify⟩
theorem rule_2ec210b2fe84_52 (e : Evidence) :
    inspectCase check_2ec210b2fe84_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ec210b2fe84_52.situation = .yes ∧ e.responseScope check_2ec210b2fe84_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ec210b2fe84_52.branch e = .yes ∧
    e.record check_2ec210b2fe84_52.branch check_2ec210b2fe84_52.response = .yes :=
  documented_iff check_2ec210b2fe84_52 e
example : tests check_2ec210b2fe84_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第五十六条（节选）　药品经营企业、医疗机构未违反《中华人民共和国药品管理法》以及相关行政法规的有关规定，并有充分证据证明其不知道所销售或者使用的药品是假药、劣药的，应当没收其销售或者使用的假药、劣药和违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_2ec210b2fe84_56 : Rule :=
  ⟨"药品经营企业、医疗机构未违反《中华人民共和国药品管理法》以及相关行政法规的有关规定，并有充分证据证明其不知道所销售或者使用的药品是假药、劣药的", "应当没收其销售或者使用的假药、劣药和违法所得", .impose⟩
theorem rule_2ec210b2fe84_56 (e : Evidence) :
    inspectCase check_2ec210b2fe84_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ec210b2fe84_56.situation = .yes ∧ e.responseScope check_2ec210b2fe84_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ec210b2fe84_56.branch e = .yes ∧
    e.record check_2ec210b2fe84_56.branch check_2ec210b2fe84_56.response = .yes :=
  documented_iff check_2ec210b2fe84_56 e
example : tests check_2ec210b2fe84_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第二十九条（节选）　违反本条例第十二条第三款规定，未经批准在边境前沿地带修建永久性建筑物或者修建有碍边境管理的建筑物、构筑物或者其他设施的，依照《中华人民共和国陆地国界法》、《中华人民共和国治安管理处罚法》有关规定进行处罚。
明示条件分句·处理依据转引核对
-/
def check_002ece5ef011_29 : Rule :=
  ⟨"违反本条例第十二条第三款规定，未经批准在边境前沿地带修建永久性建筑物或者修建有碍边境管理的建筑物、构筑物或者其他设施的", "依照《中华人民共和国陆地国界法》、《中华人民共和国治安管理处罚法》有关规定进行处罚", .refer⟩
theorem rule_002ece5ef011_29 (e : Evidence) :
    inspectCase check_002ece5ef011_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_002ece5ef011_29.situation = .yes ∧ e.responseScope check_002ece5ef011_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_002ece5ef011_29.branch e = .yes ∧
    e.record check_002ece5ef011_29.branch check_002ece5ef011_29.response = .yes :=
  documented_iff check_002ece5ef011_29 e
example : tests check_002ece5ef011_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第八十一条（节选）　违反本条例第三十四条第二款规定，建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目的，由所在地的市、县（市）人民政府责令关闭。
明示条件分句·责令事项及前提核对
-/
def check_219ff7648ca9_81 : Rule :=
  ⟨"违反本条例第三十四条第二款规定，建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目的", "由所在地的市、县（市）人民政府责令关闭", .rectify⟩
theorem rule_219ff7648ca9_81 (e : Evidence) :
    inspectCase check_219ff7648ca9_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_219ff7648ca9_81.situation = .yes ∧ e.responseScope check_219ff7648ca9_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_219ff7648ca9_81.branch e = .yes ∧
    e.record check_219ff7648ca9_81.branch check_219ff7648ca9_81.response = .yes :=
  documented_iff check_219ff7648ca9_81 e
example : tests check_219ff7648ca9_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四十六条（节选）　违反本条例第二十条规定，驾驶机动车通过铁路道口、上跨铁路桥梁或者下穿铁路桥梁、涵洞的道路未遵守限载、限速、限高、限宽、限长等规定的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_72b5d14dd88c_46 : Rule :=
  ⟨"违反本条例第二十条规定，驾驶机动车通过铁路道口、上跨铁路桥梁或者下穿铁路桥梁、涵洞的道路未遵守限载、限速、限高、限宽、限长等规定的", "由公安机关依法处罚", .impose⟩
theorem rule_72b5d14dd88c_46 (e : Evidence) :
    inspectCase check_72b5d14dd88c_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72b5d14dd88c_46.situation = .yes ∧ e.responseScope check_72b5d14dd88c_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72b5d14dd88c_46.branch e = .yes ∧
    e.record check_72b5d14dd88c_46.branch check_72b5d14dd88c_46.response = .yes :=
  documented_iff check_72b5d14dd88c_46 e
example : tests check_72b5d14dd88c_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第二十四条（节选）　各级人民政府、陆生野生动物保护主管部门和其他负有陆生野生动物保护监督管理职责的部门及其工作人员滥用职权玩忽职守、徇私舞弊、弄虚作假的，由有权机关依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_47e0ed5558c2_24 : Rule :=
  ⟨"各级人民政府、陆生野生动物保护主管部门和其他负有陆生野生动物保护监督管理职责的部门及其工作人员滥用职权玩忽职守、徇私舞弊、弄虚作假的", "由有权机关依法给予处分", .discipline⟩
theorem rule_47e0ed5558c2_24 (e : Evidence) :
    inspectCase check_47e0ed5558c2_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47e0ed5558c2_24.situation = .yes ∧ e.responseScope check_47e0ed5558c2_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47e0ed5558c2_24.branch e = .yes ∧
    e.record check_47e0ed5558c2_24.branch check_47e0ed5558c2_24.response = .yes :=
  documented_iff check_47e0ed5558c2_24 e
example : tests check_47e0ed5558c2_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第三十五条（节选）　违反本条例第二十八条规定，未按要求设立卫生防护区的，由县级以上人民政府地质矿产行政主管部门责令其限期改正；
明示条件分句·责令事项及前提核对
-/
def check_c29aecaf7aab_35 : Rule :=
  ⟨"违反本条例第二十八条规定，未按要求设立卫生防护区的", "由县级以上人民政府地质矿产行政主管部门责令其限期改正", .rectify⟩
theorem rule_c29aecaf7aab_35 (e : Evidence) :
    inspectCase check_c29aecaf7aab_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c29aecaf7aab_35.situation = .yes ∧ e.responseScope check_c29aecaf7aab_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c29aecaf7aab_35.branch e = .yes ∧
    e.record check_c29aecaf7aab_35.branch check_c29aecaf7aab_35.response = .yes :=
  documented_iff check_c29aecaf7aab_35 e
example : tests check_c29aecaf7aab_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三十九条（节选）　违反本条例第六条第二款和第二十七条规定，未按规定报送路况数据、路网信息的，由省人民政府交通运输主管部门责令补报并给予警告。
明示条件分句·处罚条件及认定核对
-/
def check_b7611b55c640_39 : Rule :=
  ⟨"违反本条例第六条第二款和第二十七条规定，未按规定报送路况数据、路网信息的", "由省人民政府交通运输主管部门责令补报并给予警告", .impose⟩
theorem rule_b7611b55c640_39 (e : Evidence) :
    inspectCase check_b7611b55c640_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7611b55c640_39.situation = .yes ∧ e.responseScope check_b7611b55c640_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7611b55c640_39.branch e = .yes ∧
    e.record check_b7611b55c640_39.branch check_b7611b55c640_39.response = .yes :=
  documented_iff check_b7611b55c640_39 e
example : tests check_b7611b55c640_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第四十三条（节选）　违反本条例第二十二条第二款规定，收费单位拒绝加入高速公路收费网络或者严重违反收费业务规范的，由省人民政府交通运输主管部门责令改正并给予警告。
明示条件分句·处罚条件及认定核对
-/
def check_b7611b55c640_43 : Rule :=
  ⟨"违反本条例第二十二条第二款规定，收费单位拒绝加入高速公路收费网络或者严重违反收费业务规范的", "由省人民政府交通运输主管部门责令改正并给予警告", .impose⟩
theorem rule_b7611b55c640_43 (e : Evidence) :
    inspectCase check_b7611b55c640_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7611b55c640_43.situation = .yes ∧ e.responseScope check_b7611b55c640_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7611b55c640_43.branch e = .yes ∧
    e.record check_b7611b55c640_43.branch check_b7611b55c640_43.response = .yes :=
  documented_iff check_b7611b55c640_43 e
example : tests check_b7611b55c640_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第四十七条（节选）　违反本条例第十九条第一款第五项规定，在保护区内树木、岩石上刻划、涂污的，由保护区管理机构处以警告或者二百元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9c86af92abd7_47 : Rule :=
  ⟨"违反本条例第十九条第一款第五项规定，在保护区内树木、岩石上刻划、涂污的", "由保护区管理机构处以警告或者二百元以下的罚款", .impose⟩
theorem rule_9c86af92abd7_47 (e : Evidence) :
    inspectCase check_9c86af92abd7_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c86af92abd7_47.situation = .yes ∧ e.responseScope check_9c86af92abd7_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c86af92abd7_47.branch e = .yes ∧
    e.record check_9c86af92abd7_47.branch check_9c86af92abd7_47.response = .yes :=
  documented_iff check_9c86af92abd7_47 e
example : tests check_9c86af92abd7_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
