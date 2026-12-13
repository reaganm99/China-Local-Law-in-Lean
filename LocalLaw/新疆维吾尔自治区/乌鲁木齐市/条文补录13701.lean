import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第七条（节选）　违反本规定在禁止吸烟的公共场所吸烟的，由卫生行政主管机关的卫生监督员处以5至10元的罚款。
处罚条件及认定核对
-/
def check_217877640919_7 : Rule :=
  ⟨"违反本规定在禁止吸烟的公共场所吸烟的", "由卫生行政主管机关的卫生监督员处以5至10元的罚款", .impose⟩
theorem rule_217877640919_7 (e : Evidence) :
    inspectCase check_217877640919_7 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_217877640919_7.situation = .yes ∧ e.responseScope check_217877640919_7.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_217877640919_7.branch e = .yes ∧
    e.record check_217877640919_7.branch check_217877640919_7.response = .yes :=
  documented_iff check_217877640919_7 e
example : tests check_217877640919_7 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十四条（节选）　违反本条例第八条第三项、第六项、第十项的，由城市管理行政综合执法机关对其进行教育，依法予以处罚。
处罚条件及认定核对
-/
def check_e38a1a1b5c30_14 : Rule :=
  ⟨"违反本条例第八条第三项、第六项、第十项的", "由城市管理行政综合执法机关对其进行教育，依法予以处罚", .impose⟩
theorem rule_e38a1a1b5c30_14 (e : Evidence) :
    inspectCase check_e38a1a1b5c30_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38a1a1b5c30_14.situation = .yes ∧ e.responseScope check_e38a1a1b5c30_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38a1a1b5c30_14.branch e = .yes ∧
    e.record check_e38a1a1b5c30_14.branch check_e38a1a1b5c30_14.response = .yes :=
  documented_iff check_e38a1a1b5c30_14 e
example : tests check_e38a1a1b5c30_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十五条（节选）　违反本条例第八条第十二项的，由卫生行政主管部门对其进行教育，依法予以处罚。
处罚条件及认定核对
-/
def check_e38a1a1b5c30_15 : Rule :=
  ⟨"违反本条例第八条第十二项的", "由卫生行政主管部门对其进行教育，依法予以处罚", .impose⟩
theorem rule_e38a1a1b5c30_15 (e : Evidence) :
    inspectCase check_e38a1a1b5c30_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38a1a1b5c30_15.situation = .yes ∧ e.responseScope check_e38a1a1b5c30_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38a1a1b5c30_15.branch e = .yes ∧
    e.record check_e38a1a1b5c30_15.branch check_e38a1a1b5c30_15.response = .yes :=
  documented_iff check_e38a1a1b5c30_15 e
example : tests check_e38a1a1b5c30_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十九条（节选）　违反本条例规定，应当处罚的其他不文明行为，由有关行政执法部门依照法律、法规规定予以处罚。
处罚条件及认定核对
-/
def check_e38a1a1b5c30_19 : Rule :=
  ⟨"违反本条例规定", "应当处罚的其他不文明行为，由有关行政执法部门依照法律、法规规定予以处罚", .impose⟩
theorem rule_e38a1a1b5c30_19 (e : Evidence) :
    inspectCase check_e38a1a1b5c30_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38a1a1b5c30_19.situation = .yes ∧ e.responseScope check_e38a1a1b5c30_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38a1a1b5c30_19.branch e = .yes ∧
    e.record check_e38a1a1b5c30_19.branch check_e38a1a1b5c30_19.response = .yes :=
  documented_iff check_e38a1a1b5c30_19 e
example : tests check_e38a1a1b5c30_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第四十条（节选）　市人民政府未按照本规定执行的，市人大常委会责令改正；市人民政府对负有直接责任的主管人员和其他责任人员追究行政责任。
责令事项及前提核对
-/
def check_55f0e797b17b_40 : Rule :=
  ⟨"市人民政府未按照本规定执行的", "市人大常委会责令改正", .rectify⟩
theorem rule_55f0e797b17b_40 (e : Evidence) :
    inspectCase check_55f0e797b17b_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_55f0e797b17b_40.situation = .yes ∧ e.responseScope check_55f0e797b17b_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_55f0e797b17b_40.branch e = .yes ∧
    e.record check_55f0e797b17b_40.branch check_55f0e797b17b_40.response = .yes :=
  documented_iff check_55f0e797b17b_40 e
example : tests check_55f0e797b17b_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第五十四条（节选）　违反本条例规定，应当给予行政处罚的其他行为，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_59caad0b5898_54 : Rule :=
  ⟨"违反本条例规定", "应当给予行政处罚的其他行为，由有关部门依法予以处罚", .impose⟩
theorem rule_59caad0b5898_54 (e : Evidence) :
    inspectCase check_59caad0b5898_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59caad0b5898_54.situation = .yes ∧ e.responseScope check_59caad0b5898_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59caad0b5898_54.branch e = .yes ∧
    e.record check_59caad0b5898_54.branch check_59caad0b5898_54.response = .yes :=
  documented_iff check_59caad0b5898_54 e
example : tests check_59caad0b5898_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第四十四条（节选）　违反本条例，应当给予行政处罚的其他行为，依照有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_c566d4a0ec6d_44 : Rule :=
  ⟨"违反本条例", "应当给予行政处罚的其他行为，依照有关法律法规予以处罚", .impose⟩
theorem rule_c566d4a0ec6d_44 (e : Evidence) :
    inspectCase check_c566d4a0ec6d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c566d4a0ec6d_44.situation = .yes ∧ e.responseScope check_c566d4a0ec6d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c566d4a0ec6d_44.branch e = .yes ∧
    e.record check_c566d4a0ec6d_44.branch check_c566d4a0ec6d_44.response = .yes :=
  documented_iff check_c566d4a0ec6d_44 e
example : tests check_c566d4a0ec6d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第二十二条（节选）　对违反城市道路规划、建设、养护、维修的违法行为，依照国务院《城市道路管理条例》的规定处罚。
处理依据转引核对
-/
def check_5263dfcf94ea_22 : Rule :=
  ⟨"对违反城市道路规划、建设、养护、维修的违法行为", "依照国务院《城市道路管理条例》的规定处罚", .refer⟩
theorem rule_5263dfcf94ea_22 (e : Evidence) :
    inspectCase check_5263dfcf94ea_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5263dfcf94ea_22.situation = .yes ∧ e.responseScope check_5263dfcf94ea_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5263dfcf94ea_22.branch e = .yes ∧
    e.record check_5263dfcf94ea_22.branch check_5263dfcf94ea_22.response = .yes :=
  documented_iff check_5263dfcf94ea_22 e
example : tests check_5263dfcf94ea_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第三十一条（节选）　违反本条例规定，机动车和非道路移动机械所有人或者使用人拒绝监督抽测的，由环境保护行政主管部门予以责令改正，并可以对个人处一千元罚款，对单位处二万元罚款。
责令事项及前提核对
-/
def check_bb0aee8de5a2_31 : Rule :=
  ⟨"违反本条例规定，机动车和非道路移动机械所有人或者使用人拒绝监督抽测的", "由环境保护行政主管部门予以责令改正，并可以对个人处一千元罚款，对单位处二万元罚款", .rectify⟩
theorem rule_bb0aee8de5a2_31 (e : Evidence) :
    inspectCase check_bb0aee8de5a2_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb0aee8de5a2_31.situation = .yes ∧ e.responseScope check_bb0aee8de5a2_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb0aee8de5a2_31.branch e = .yes ∧
    e.record check_bb0aee8de5a2_31.branch check_bb0aee8de5a2_31.response = .yes :=
  documented_iff check_bb0aee8de5a2_31 e
example : tests check_bb0aee8de5a2_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第三十四条（节选）　违反本条例规定，应当给予行政处罚的其他行为，由各有关行政主管部门依照法律、法规规定予以处罚。
处罚条件及认定核对
-/
def check_bb0aee8de5a2_34 : Rule :=
  ⟨"违反本条例规定", "应当给予行政处罚的其他行为，由各有关行政主管部门依照法律、法规规定予以处罚", .impose⟩
theorem rule_bb0aee8de5a2_34 (e : Evidence) :
    inspectCase check_bb0aee8de5a2_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb0aee8de5a2_34.situation = .yes ∧ e.responseScope check_bb0aee8de5a2_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb0aee8de5a2_34.branch e = .yes ∧
    e.record check_bb0aee8de5a2_34.branch check_bb0aee8de5a2_34.response = .yes :=
  documented_iff check_bb0aee8de5a2_34 e
example : tests check_bb0aee8de5a2_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第四十三条（节选）　违反本条例规定，应当给予处罚的其他行为，由有关行政部门依照法律、法规规定予以处罚。
处罚条件及认定核对
-/
def check_6ecc7719b904_43 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，由有关行政部门依照法律、法规规定予以处罚", .impose⟩
theorem rule_6ecc7719b904_43 (e : Evidence) :
    inspectCase check_6ecc7719b904_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ecc7719b904_43.situation = .yes ∧ e.responseScope check_6ecc7719b904_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ecc7719b904_43.branch e = .yes ∧
    e.record check_6ecc7719b904_43.branch check_6ecc7719b904_43.response = .yes :=
  documented_iff check_6ecc7719b904_43 e
example : tests check_6ecc7719b904_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第二十八条（节选）　违反本条例规定，应当给予处罚的其他行为，由有关行政部门依照法律、法规规定予以处罚。
处罚条件及认定核对
-/
def check_eb4dafc7cff9_28 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，由有关行政部门依照法律、法规规定予以处罚", .impose⟩
theorem rule_eb4dafc7cff9_28 (e : Evidence) :
    inspectCase check_eb4dafc7cff9_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb4dafc7cff9_28.situation = .yes ∧ e.responseScope check_eb4dafc7cff9_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb4dafc7cff9_28.branch e = .yes ∧
    e.record check_eb4dafc7cff9_28.branch check_eb4dafc7cff9_28.response = .yes :=
  documented_iff check_eb4dafc7cff9_28 e
example : tests check_eb4dafc7cff9_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
