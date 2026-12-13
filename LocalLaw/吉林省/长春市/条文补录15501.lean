import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第六十一条（节选）　违反本条例规定，按照有关法律法规应当给予行政处罚的，由发展和改革、规划和自然资源、生态环境、水务、卫生健康、市场监督管理、公安等部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_7b8391d0e3f8_61 : Rule :=
  ⟨"违反本条例规定，按照有关法律法规应当给予行政处罚的", "由发展和改革、规划和自然资源、生态环境、水务、卫生健康、市场监督管理、公安等部门依法处罚", .impose⟩
theorem rule_7b8391d0e3f8_61 (e : Evidence) :
    inspectCase check_7b8391d0e3f8_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b8391d0e3f8_61.situation = .yes ∧ e.responseScope check_7b8391d0e3f8_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b8391d0e3f8_61.branch e = .yes ∧
    e.record check_7b8391d0e3f8_61.branch check_7b8391d0e3f8_61.response = .yes :=
  documented_iff check_7b8391d0e3f8_61 e
example : tests check_7b8391d0e3f8_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第三十二条（节选）　违反本条例规定，侵占公共体育设施规划用地或者改变用途的，由国土行政主管部门、城乡规划行政主管部门依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_a12901c45cbf_32 : Rule :=
  ⟨"违反本条例规定，侵占公共体育设施规划用地或者改变用途的", "由国土行政主管部门、城乡规划行政主管部门依法予以处罚", .impose⟩
theorem rule_a12901c45cbf_32 (e : Evidence) :
    inspectCase check_a12901c45cbf_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a12901c45cbf_32.situation = .yes ∧ e.responseScope check_a12901c45cbf_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a12901c45cbf_32.branch e = .yes ∧
    e.record check_a12901c45cbf_32.branch check_a12901c45cbf_32.response = .yes :=
  documented_iff check_a12901c45cbf_32 e
example : tests check_a12901c45cbf_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第三十四条（节选）　违反本条例规定，侵占、破坏公共体育设施的，由体育行政部门责令限期改正，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_a12901c45cbf_34 : Rule :=
  ⟨"违反本条例规定，侵占、破坏公共体育设施的", "由体育行政部门责令限期改正，依法承担民事责任", .liability⟩
theorem rule_a12901c45cbf_34 (e : Evidence) :
    inspectCase check_a12901c45cbf_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a12901c45cbf_34.situation = .yes ∧ e.responseScope check_a12901c45cbf_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a12901c45cbf_34.branch e = .yes ∧
    e.record check_a12901c45cbf_34.branch check_a12901c45cbf_34.response = .yes :=
  documented_iff check_a12901c45cbf_34 e
example : tests check_a12901c45cbf_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第四十条（节选）　违反本条例第二十条第三项规定，养犬人未携带清洁用具即时清除犬只粪便，在居民住宅区以外的，由城市管理部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_f608e370159b_40 : Rule :=
  ⟨"违反本条例第二十条第三项规定，养犬人未携带清洁用具即时清除犬只粪便，在居民住宅区以外的", "由城市管理部门责令改正", .rectify⟩
theorem rule_f608e370159b_40 (e : Evidence) :
    inspectCase check_f608e370159b_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f608e370159b_40.situation = .yes ∧ e.responseScope check_f608e370159b_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f608e370159b_40.branch e = .yes ∧
    e.record check_f608e370159b_40.branch check_f608e370159b_40.response = .yes :=
  documented_iff check_f608e370159b_40 e
example : tests check_f608e370159b_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第四十九条（节选）　对使用伪造、变造、买卖实行牌证管理的农业机械的号牌、行驶证、驾驶证、登记证书、检验合格标志的，由农业机械安全监理机构处以二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9a302beea501_49 : Rule :=
  ⟨"对使用伪造、变造、买卖实行牌证管理的农业机械的号牌、行驶证、驾驶证、登记证书、检验合格标志的", "由农业机械安全监理机构处以二千元罚款", .impose⟩
theorem rule_9a302beea501_49 (e : Evidence) :
    inspectCase check_9a302beea501_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a302beea501_49.situation = .yes ∧ e.responseScope check_9a302beea501_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a302beea501_49.branch e = .yes ∧
    e.record check_9a302beea501_49.branch check_9a302beea501_49.response = .yes :=
  documented_iff check_9a302beea501_49 e
example : tests check_9a302beea501_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四十九条（节选）　违反本条例规定，不按照工程设计图纸或者施工技术标准施工的，由城乡建设主管部门依照有关规定对施工单位进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f7ea3c4dc2b8_49 : Rule :=
  ⟨"违反本条例规定，不按照工程设计图纸或者施工技术标准施工的", "由城乡建设主管部门依照有关规定对施工单位进行处罚", .impose⟩
theorem rule_f7ea3c4dc2b8_49 (e : Evidence) :
    inspectCase check_f7ea3c4dc2b8_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7ea3c4dc2b8_49.situation = .yes ∧ e.responseScope check_f7ea3c4dc2b8_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7ea3c4dc2b8_49.branch e = .yes ∧
    e.record check_f7ea3c4dc2b8_49.branch check_f7ea3c4dc2b8_49.response = .yes :=
  documented_iff check_f7ea3c4dc2b8_49 e
example : tests check_f7ea3c4dc2b8_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第六十九条（节选）　对依法应当编制城乡规划而未组织编制，或者未按法定程序编制、审批、修改城乡规划的，由上级人民政府责令改正，通报批评；
明示条件分句·责令事项及前提核对
-/
def check_5152916e18a2_69 : Rule :=
  ⟨"对依法应当编制城乡规划而未组织编制，或者未按法定程序编制、审批、修改城乡规划的", "由上级人民政府责令改正，通报批评", .rectify⟩
theorem rule_5152916e18a2_69 (e : Evidence) :
    inspectCase check_5152916e18a2_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5152916e18a2_69.situation = .yes ∧ e.responseScope check_5152916e18a2_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5152916e18a2_69.branch e = .yes ∧
    e.record check_5152916e18a2_69.branch check_5152916e18a2_69.response = .yes :=
  documented_iff check_5152916e18a2_69 e
example : tests check_5152916e18a2_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第五十四条（节选）　旅游经营者违反有关安全生产管理和消防安全管理的法律、法规或者国家标准、行业标准的，由有关主管部门依照有关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a355a167776d_54 : Rule :=
  ⟨"旅游经营者违反有关安全生产管理和消防安全管理的法律、法规或者国家标准、行业标准的", "由有关主管部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_a355a167776d_54 (e : Evidence) :
    inspectCase check_a355a167776d_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a355a167776d_54.situation = .yes ∧ e.responseScope check_a355a167776d_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a355a167776d_54.branch e = .yes ∧
    e.record check_a355a167776d_54.branch check_a355a167776d_54.response = .yes :=
  documented_iff check_a355a167776d_54 e
example : tests check_a355a167776d_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第三十八条（节选）　违反本条例第二十五条、第二十六条规定之一的，由水行政主管部门给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_16ca5008cc00_38 : Rule :=
  ⟨"违反本条例第二十五条、第二十六条规定之一的", "由水行政主管部门给予警告", .impose⟩
theorem rule_16ca5008cc00_38 (e : Evidence) :
    inspectCase check_16ca5008cc00_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16ca5008cc00_38.situation = .yes ∧ e.responseScope check_16ca5008cc00_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16ca5008cc00_38.branch e = .yes ∧
    e.record check_16ca5008cc00_38.branch check_16ca5008cc00_38.response = .yes :=
  documented_iff check_16ca5008cc00_38 e
example : tests check_16ca5008cc00_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十八条（节选）　违反本条例第十四条规定，轨道交通建设单位、运营单位未经市人民政府批准擅自在轨道交通用地范围和空间内进行综合开发活动，或者综合开发未优先建设轨道交通运营配套设施，统筹安排公共交通枢纽、交通换乘设施、公共步行空间等公共配套设施的，由市轨道交通建设、交通运输主管部门、市国有资产监督管理机构依照职权予以警告，责令限期改正，并依法追究主管人员和其他直接责任人员的责任。
明示条件分句·处罚条件及认定核对
-/
def check_2ed894ca30c5_48 : Rule :=
  ⟨"违反本条例第十四条规定，轨道交通建设单位、运营单位未经市人民政府批准擅自在轨道交通用地范围和空间内进行综合开发活动，或者综合开发未优先建设轨道交通运营配套设施，统筹安排公共交通枢纽、交通换乘设施、公共步行空间等公共配套设施的", "由市轨道交通建设、交通运输主管部门、市国有资产监督管理机构依照职权予以警告，责令限期改正，并依法追究主管人员和其他直接责任人员的责任", .impose⟩
theorem rule_2ed894ca30c5_48 (e : Evidence) :
    inspectCase check_2ed894ca30c5_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ed894ca30c5_48.situation = .yes ∧ e.responseScope check_2ed894ca30c5_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ed894ca30c5_48.branch e = .yes ∧
    e.record check_2ed894ca30c5_48.branch check_2ed894ca30c5_48.response = .yes :=
  documented_iff check_2ed894ca30c5_48 e
example : tests check_2ed894ca30c5_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第三十九条（节选）　违反本条例第十三条规定，在野生动物主要生息、繁衍场所堆积、倾倒污染物的，由野生动物保护主管部门责令其停止破坏行为，限期恢复原状，并处以相当于恢复原状所需费用三倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0c94c44f86b9_39 : Rule :=
  ⟨"违反本条例第十三条规定，在野生动物主要生息、繁衍场所堆积、倾倒污染物的", "由野生动物保护主管部门责令其停止破坏行为，限期恢复原状，并处以相当于恢复原状所需费用三倍以下的罚款", .impose⟩
theorem rule_0c94c44f86b9_39 (e : Evidence) :
    inspectCase check_0c94c44f86b9_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c94c44f86b9_39.situation = .yes ∧ e.responseScope check_0c94c44f86b9_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c94c44f86b9_39.branch e = .yes ∧
    e.record check_0c94c44f86b9_39.branch check_0c94c44f86b9_39.response = .yes :=
  documented_iff check_0c94c44f86b9_39 e
example : tests check_0c94c44f86b9_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十五条（节选）　学校、幼儿园、医疗卫生机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未及时向公安机关报案，造成严重后果的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_b285b05dbf89_35 : Rule :=
  ⟨"学校、幼儿园、医疗卫生机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未及时向公安机关报案，造成严重后果的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_b285b05dbf89_35 (e : Evidence) :
    inspectCase check_b285b05dbf89_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b285b05dbf89_35.situation = .yes ∧ e.responseScope check_b285b05dbf89_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b285b05dbf89_35.branch e = .yes ∧
    e.record check_b285b05dbf89_35.branch check_b285b05dbf89_35.response = .yes :=
  documented_iff check_b285b05dbf89_35 e
example : tests check_b285b05dbf89_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第四十一条（节选）　对造成一般或者较大水污染事故的，按照水污染事故造成的直接损失的百分之二十计算罚款；
明示条件分句·处罚条件及认定核对
-/
def check_5c11ad1a5271_41 : Rule :=
  ⟨"对造成一般或者较大水污染事故的", "按照水污染事故造成的直接损失的百分之二十计算罚款", .impose⟩
theorem rule_5c11ad1a5271_41 (e : Evidence) :
    inspectCase check_5c11ad1a5271_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c11ad1a5271_41.situation = .yes ∧ e.responseScope check_5c11ad1a5271_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c11ad1a5271_41.branch e = .yes ∧
    e.record check_5c11ad1a5271_41.branch check_5c11ad1a5271_41.response = .yes :=
  documented_iff check_5c11ad1a5271_41 e
example : tests check_5c11ad1a5271_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
