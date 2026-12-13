import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第二十四条（节选）　违反本条例第十七条规定的，分别由文化、公安、工商、建设等行政管理部门依照有关法律法规的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_9ad8c88dbd6b_24 : Rule :=
  ⟨"违反本条例第十七条规定的", "分别由文化、公安、工商、建设等行政管理部门依照有关法律法规的规定予以处罚", .impose⟩
theorem rule_9ad8c88dbd6b_24 (e : Evidence) :
    inspectCase check_9ad8c88dbd6b_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ad8c88dbd6b_24.situation = .yes ∧ e.responseScope check_9ad8c88dbd6b_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ad8c88dbd6b_24.branch e = .yes ∧
    e.record check_9ad8c88dbd6b_24.branch check_9ad8c88dbd6b_24.response = .yes :=
  documented_iff check_9ad8c88dbd6b_24 e
example : tests check_9ad8c88dbd6b_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第十八条（节选）　种子生产者提供的自交系达不到国家质量标准或技术指导不当，造成生产基地的农户或经济组织经济损失的，应依照合同约定或有关法律法规予以赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_0fd3b75f2297_18 : Rule :=
  ⟨"种子生产者提供的自交系达不到国家质量标准或技术指导不当，造成生产基地的农户或经济组织经济损失的", "应依照合同约定或有关法律法规予以赔偿", .compensate⟩
theorem rule_0fd3b75f2297_18 (e : Evidence) :
    inspectCase check_0fd3b75f2297_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fd3b75f2297_18.situation = .yes ∧ e.responseScope check_0fd3b75f2297_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fd3b75f2297_18.branch e = .yes ∧
    e.record check_0fd3b75f2297_18.branch check_0fd3b75f2297_18.response = .yes :=
  documented_iff check_0fd3b75f2297_18 e
example : tests check_0fd3b75f2297_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第二十一条（节选）　无正当理由不参加统一组织的法律知识学习考试的，由其所在单位或者上级主管机关给予批评教育，责令改正。
明示条件分句·责令事项及前提核对
-/
def check_745bc3093c10_21 : Rule :=
  ⟨"无正当理由不参加统一组织的法律知识学习考试的", "由其所在单位或者上级主管机关给予批评教育，责令改正", .rectify⟩
theorem rule_745bc3093c10_21 (e : Evidence) :
    inspectCase check_745bc3093c10_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_745bc3093c10_21.situation = .yes ∧ e.responseScope check_745bc3093c10_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_745bc3093c10_21.branch e = .yes ∧
    e.record check_745bc3093c10_21.branch check_745bc3093c10_21.response = .yes :=
  documented_iff check_745bc3093c10_21 e
example : tests check_745bc3093c10_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二十八条（节选）　违反本办法规定，法律、法规已有处罚规定的，按照法律、法规规定处罚。
明示条件分句·处理依据转引核对
-/
def check_5a6081d19124_28 : Rule :=
  ⟨"违反本办法规定，法律、法规已有处罚规定的", "按照法律、法规规定处罚", .refer⟩
theorem rule_5a6081d19124_28 (e : Evidence) :
    inspectCase check_5a6081d19124_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a6081d19124_28.situation = .yes ∧ e.responseScope check_5a6081d19124_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a6081d19124_28.branch e = .yes ∧
    e.record check_5a6081d19124_28.branch check_5a6081d19124_28.response = .yes :=
  documented_iff check_5a6081d19124_28 e
example : tests check_5a6081d19124_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第五十二条（节选）　违反本条例第十七条规定的，由公安机关交通管理部门责令恢复原状，并处警告或者三百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_1a070ede4f66_52 : Rule :=
  ⟨"违反本条例第十七条规定的", "由公安机关交通管理部门责令恢复原状，并处警告或者三百元以下罚款", .impose⟩
theorem rule_1a070ede4f66_52 (e : Evidence) :
    inspectCase check_1a070ede4f66_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a070ede4f66_52.situation = .yes ∧ e.responseScope check_1a070ede4f66_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a070ede4f66_52.branch e = .yes ∧
    e.record check_1a070ede4f66_52.branch check_1a070ede4f66_52.response = .yes :=
  documented_iff check_1a070ede4f66_52 e
example : tests check_1a070ede4f66_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第五十四条（节选）　违反本条例第十九条、第二十四条、第二十五条、第二十六条、第二十七条规定的，由公安机关交通管理部门责令改正，并处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_1a070ede4f66_54 : Rule :=
  ⟨"违反本条例第十九条、第二十四条、第二十五条、第二十六条、第二十七条规定的", "由公安机关交通管理部门责令改正，并处二百元罚款", .impose⟩
theorem rule_1a070ede4f66_54 (e : Evidence) :
    inspectCase check_1a070ede4f66_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a070ede4f66_54.situation = .yes ∧ e.responseScope check_1a070ede4f66_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a070ede4f66_54.branch e = .yes ∧
    e.record check_1a070ede4f66_54.branch check_1a070ede4f66_54.response = .yes :=
  documented_iff check_1a070ede4f66_54 e
example : tests check_1a070ede4f66_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第五十六条（节选）　违反本条例第三十八条规定，当事人对事实及成因无争议又未即行撤离现场，造成交通堵塞的，由公安机关交通管理部门处以二百元罚款，可以并处暂扣一个月机动车驾驶证。
明示条件分句·处罚条件及认定核对
-/
def check_1a070ede4f66_56 : Rule :=
  ⟨"违反本条例第三十八条规定，当事人对事实及成因无争议又未即行撤离现场，造成交通堵塞的", "由公安机关交通管理部门处以二百元罚款，可以并处暂扣一个月机动车驾驶证", .impose⟩
theorem rule_1a070ede4f66_56 (e : Evidence) :
    inspectCase check_1a070ede4f66_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a070ede4f66_56.situation = .yes ∧ e.responseScope check_1a070ede4f66_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a070ede4f66_56.branch e = .yes ∧
    e.record check_1a070ede4f66_56.branch check_1a070ede4f66_56.response = .yes :=
  documented_iff check_1a070ede4f66_56 e
example : tests check_1a070ede4f66_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第五十八条（节选）　公安机关交通管理部门和其他相关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_1a070ede4f66_58 : Rule :=
  ⟨"公安机关交通管理部门和其他相关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_1a070ede4f66_58 (e : Evidence) :
    inspectCase check_1a070ede4f66_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a070ede4f66_58.situation = .yes ∧ e.responseScope check_1a070ede4f66_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a070ede4f66_58.branch e = .yes ∧
    e.record check_1a070ede4f66_58.branch check_1a070ede4f66_58.response = .yes :=
  documented_iff check_1a070ede4f66_58 e
example : tests check_1a070ede4f66_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十六条（节选）　给其他热用户或者热经营企业造成损失的，热用户依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_1a591a385af0_36 : Rule :=
  ⟨"给其他热用户或者热经营企业造成损失的", "热用户依法承担赔偿责任", .compensate⟩
theorem rule_1a591a385af0_36 (e : Evidence) :
    inspectCase check_1a591a385af0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a591a385af0_36.situation = .yes ∧ e.responseScope check_1a591a385af0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a591a385af0_36.branch e = .yes ∧
    e.record check_1a591a385af0_36.branch check_1a591a385af0_36.response = .yes :=
  documented_iff check_1a591a385af0_36 e
example : tests check_1a591a385af0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四十九条（节选）　违反本条例第三十五条规定，有关单位和个人在供热设施安全保护范围内实施危害供热设施安全行为的，由供热行政主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_1a591a385af0_49 : Rule :=
  ⟨"违反本条例第三十五条规定，有关单位和个人在供热设施安全保护范围内实施危害供热设施安全行为的", "由供热行政主管部门责令限期改正", .rectify⟩
theorem rule_1a591a385af0_49 (e : Evidence) :
    inspectCase check_1a591a385af0_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a591a385af0_49.situation = .yes ∧ e.responseScope check_1a591a385af0_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a591a385af0_49.branch e = .yes ∧
    e.record check_1a591a385af0_49.branch check_1a591a385af0_49.response = .yes :=
  documented_iff check_1a591a385af0_49 e
example : tests check_1a591a385af0_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二十八条（节选）　在举行集会、游行、示威过程中，破坏公私财物或者侵害他人身体造成伤亡的，除依法予以处罚外，还应当承担赔偿责任。
明示条件分句·处罚条件及认定核对
-/
def check_75a7336ad78d_28 : Rule :=
  ⟨"在举行集会、游行、示威过程中，破坏公私财物或者侵害他人身体造成伤亡的", "除依法予以处罚外，还应当承担赔偿责任", .impose⟩
theorem rule_75a7336ad78d_28 (e : Evidence) :
    inspectCase check_75a7336ad78d_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75a7336ad78d_28.situation = .yes ∧ e.responseScope check_75a7336ad78d_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75a7336ad78d_28.branch e = .yes ∧
    e.record check_75a7336ad78d_28.branch check_75a7336ad78d_28.response = .yes :=
  documented_iff check_75a7336ad78d_28 e
example : tests check_75a7336ad78d_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
