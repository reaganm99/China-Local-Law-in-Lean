import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第二条（节选）　自治区人民代表大会常务委员会根据自治区实际，结合全国人民代表大会常务委员会年度执法检查计划，每年选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对有关法律、法规实施情况组织执法检查。
指定主体实际经办的核对
-/
def check_f30a440b444a_2 : Rule :=
  ⟨"自治区人民代表大会常务委员会", "自治区人民代表大会常务委员会", "根据自治区实际，结合全国人民代表大会常务委员会年度执法检查计划，每年选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对有关法律、法规实施情况组织执法检查", .routine⟩
theorem rule_f30a440b444a_2 (e : Evidence) :
    completed check_f30a440b444a_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_f30a440b444a_2.scope = .yes ∧
    e.identity check_f30a440b444a_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f30a440b444a_2.office check_f30a440b444a_2.task = .yes ∧
    e.recorded check_f30a440b444a_2.office check_f30a440b444a_2.task = .yes ∧ routeCheck check_f30a440b444a_2.route e = .yes :=
  completed_iff check_f30a440b444a_2 e
example : tests check_f30a440b444a_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第六条（节选）　自治区人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会地区工作委员会具体组织实施执法检查工作。
指定主体实际经办的核对
-/
def check_f30a440b444a_6 : Rule :=
  ⟨"自治区人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会地区工作委员会具体组织", "自治区人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会地区工作委员会具体组织", "实施执法检查工作", .routine⟩
theorem rule_f30a440b444a_6 (e : Evidence) :
    completed check_f30a440b444a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f30a440b444a_6.scope = .yes ∧
    e.identity check_f30a440b444a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f30a440b444a_6.office check_f30a440b444a_6.task = .yes ∧
    e.recorded check_f30a440b444a_6.office check_f30a440b444a_6.task = .yes ∧ routeCheck check_f30a440b444a_6.route e = .yes :=
  completed_iff check_f30a440b444a_6 e
example : tests check_f30a440b444a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第四条（节选）　人大地区工作委员会主任、副主任、秘书长和委员，由自治区人民代表大会常务委员会任免。
指定主体实际经办的核对
-/
def check_0e96f363da99_4 : Rule :=
  ⟨"人大地区工作委员会主任、副主任、秘书长和委员，由", "自治区人民代表大会常务委员会", "任免", .routine⟩
theorem rule_0e96f363da99_4 (e : Evidence) :
    completed check_0e96f363da99_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0e96f363da99_4.scope = .yes ∧
    e.identity check_0e96f363da99_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0e96f363da99_4.office check_0e96f363da99_4.task = .yes ∧
    e.recorded check_0e96f363da99_4.office check_0e96f363da99_4.task = .yes ∧ routeCheck check_0e96f363da99_4.route e = .yes :=
  completed_iff check_0e96f363da99_4 e
example : tests check_0e96f363da99_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第四条（节选）　常务委员会审议议案、决定事项，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_fa0928595963_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定事项，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_fa0928595963_4 (e : Evidence) :
    completed check_fa0928595963_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa0928595963_4.scope = .yes ∧
    e.identity check_fa0928595963_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa0928595963_4.office check_fa0928595963_4.task = .yes ∧
    e.recorded check_fa0928595963_4.office check_fa0928595963_4.task = .yes ∧ routeCheck check_fa0928595963_4.route e = .yes :=
  completed_iff check_fa0928595963_4 e
example : tests check_fa0928595963_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十七条（节选）　村（居）人民调解委员会和企（事）业单位人民调解委员会根据需要可在自然村、小区、楼院和企（事）业单位内部等建立人民调解小组。
指定主体实际经办的核对
-/
def check_396b79cd5006_17 : Rule :=
  ⟨"村（居）人民调解委员会和企（事）业单位人民调解委员会", "村（居）人民调解委员会和企（事）业单位人民调解委员会", "根据需要可在自然村、小区、楼院和企（事）业单位内部等建立人民调解小组", .routine⟩
theorem rule_396b79cd5006_17 (e : Evidence) :
    completed check_396b79cd5006_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_396b79cd5006_17.scope = .yes ∧
    e.identity check_396b79cd5006_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_396b79cd5006_17.office check_396b79cd5006_17.task = .yes ∧
    e.recorded check_396b79cd5006_17.office check_396b79cd5006_17.task = .yes ∧ routeCheck check_396b79cd5006_17.route e = .yes :=
  completed_iff check_396b79cd5006_17 e
example : tests check_396b79cd5006_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第二十六条（节选）　人民调解组织调解平等主体的自然人、法人和非法人组织之间涉及人身权利、财产权利以及其他合法权益的民间纠纷。
指定主体实际经办的核对
-/
def check_396b79cd5006_26 : Rule :=
  ⟨"人民调解组织调解平等主体的自然人、法人和非法人", "人民调解组织调解平等主体的自然人、法人和非法人", "组织之间涉及人身权利、财产权利以及其他合法权益的民间纠纷", .routine⟩
theorem rule_396b79cd5006_26 (e : Evidence) :
    completed check_396b79cd5006_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_396b79cd5006_26.scope = .yes ∧
    e.identity check_396b79cd5006_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_396b79cd5006_26.office check_396b79cd5006_26.task = .yes ∧
    e.recorded check_396b79cd5006_26.office check_396b79cd5006_26.task = .yes ∧ routeCheck check_396b79cd5006_26.route e = .yes :=
  completed_iff check_396b79cd5006_26 e
example : tests check_396b79cd5006_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第十三条（节选）　移民管理机构依法组织实施出入境边防检查、边民往来管理和边境地区的边防管理。
指定主体实际经办的核对
-/
def check_a6a525d62e0b_13 : Rule :=
  ⟨"移民管理机构", "移民管理机构", "依法组织实施出入境边防检查、边民往来管理和边境地区的边防管理", .routine⟩
theorem rule_a6a525d62e0b_13 (e : Evidence) :
    completed check_a6a525d62e0b_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_a6a525d62e0b_13.scope = .yes ∧
    e.identity check_a6a525d62e0b_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a6a525d62e0b_13.office check_a6a525d62e0b_13.task = .yes ∧
    e.recorded check_a6a525d62e0b_13.office check_a6a525d62e0b_13.task = .yes ∧ routeCheck check_a6a525d62e0b_13.route e = .yes :=
  completed_iff check_a6a525d62e0b_13 e
example : tests check_a6a525d62e0b_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第五条（节选）　自治区各级司法机关在司法活动中根据需要使用当地通用的一种语言文字或者几种语言文字，保障各民族公民使用本民族语言文字进行诉讼的权利。
指定主体实际经办的核对
-/
def check_530fdc978db8_5 : Rule :=
  ⟨"自治区各级司法机关", "自治区各级司法机关", "在司法活动中根据需要使用当地通用的一种语言文字或者几种语言文字，保障各民族公民使用本民族语言文字进行诉讼的权利", .routine⟩
theorem rule_530fdc978db8_5 (e : Evidence) :
    completed check_530fdc978db8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_530fdc978db8_5.scope = .yes ∧
    e.identity check_530fdc978db8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_530fdc978db8_5.office check_530fdc978db8_5.task = .yes ∧
    e.recorded check_530fdc978db8_5.office check_530fdc978db8_5.task = .yes ∧ routeCheck check_530fdc978db8_5.route e = .yes :=
  completed_iff check_530fdc978db8_5 e
example : tests check_530fdc978db8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第五条（节选）　工会依法对安全生产工作进行监督。
指定主体实际经办的核对
-/
def check_c565314c7ae0_5 : Rule :=
  ⟨"工会", "工会", "依法对安全生产工作进行监督", .routine⟩
theorem rule_c565314c7ae0_5 (e : Evidence) :
    completed check_c565314c7ae0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c565314c7ae0_5.scope = .yes ∧
    e.identity check_c565314c7ae0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c565314c7ae0_5.office check_c565314c7ae0_5.task = .yes ∧
    e.recorded check_c565314c7ae0_5.office check_c565314c7ae0_5.task = .yes ∧ routeCheck check_c565314c7ae0_5.route e = .yes :=
  completed_iff check_c565314c7ae0_5 e
example : tests check_c565314c7ae0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第八条（节选）　自治区、设区的市人民代表大会常务委员会主持本级人民代表大会代表的选举。
指定主体实际经办的核对
-/
def check_758e72528b0c_8 : Rule :=
  ⟨"自治区、设区的市人民代表大会常务委员会", "自治区、设区的市人民代表大会常务委员会", "主持本级人民代表大会代表的选举", .routine⟩
theorem rule_758e72528b0c_8 (e : Evidence) :
    completed check_758e72528b0c_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_758e72528b0c_8.scope = .yes ∧
    e.identity check_758e72528b0c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_758e72528b0c_8.office check_758e72528b0c_8.task = .yes ∧
    e.recorded check_758e72528b0c_8.office check_758e72528b0c_8.task = .yes ∧ routeCheck check_758e72528b0c_8.route e = .yes :=
  completed_iff check_758e72528b0c_8 e
example : tests check_758e72528b0c_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十条（节选）　遇到所投选票是否有效的疑难问题时，由选区的选举大会主持人和监票人共同研究决定。
指定主体实际经办的核对
-/
def check_758e72528b0c_50 : Rule :=
  ⟨"遇到所投选票是否有效的疑难问题时，由", "选区的选举大会", "主持人和监票人共同研究决定", .routine⟩
theorem rule_758e72528b0c_50 (e : Evidence) :
    completed check_758e72528b0c_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_758e72528b0c_50.scope = .yes ∧
    e.identity check_758e72528b0c_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_758e72528b0c_50.office check_758e72528b0c_50.task = .yes ∧
    e.recorded check_758e72528b0c_50.office check_758e72528b0c_50.task = .yes ∧ routeCheck check_758e72528b0c_50.route e = .yes :=
  completed_iff check_758e72528b0c_50 e
example : tests check_758e72528b0c_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第五条（节选）　人大常委会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_f88e84215aea_5 : Rule :=
  ⟨"人大常委会", "人大常委会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_f88e84215aea_5 (e : Evidence) :
    completed check_f88e84215aea_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_f88e84215aea_5.scope = .yes ∧
    e.identity check_f88e84215aea_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f88e84215aea_5.office check_f88e84215aea_5.task = .yes ∧
    e.recorded check_f88e84215aea_5.office check_f88e84215aea_5.task = .yes ∧ routeCheck check_f88e84215aea_5.route e = .yes :=
  completed_iff check_f88e84215aea_5 e
example : tests check_f88e84215aea_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十三条（节选）　乡（镇）人民政府领导辖区内的母婴保健工作。
指定主体实际经办的核对
-/
def check_2d3f842df26e_13 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "领导辖区内的母婴保健工作", .routine⟩
theorem rule_2d3f842df26e_13 (e : Evidence) :
    completed check_2d3f842df26e_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d3f842df26e_13.scope = .yes ∧
    e.identity check_2d3f842df26e_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d3f842df26e_13.office check_2d3f842df26e_13.task = .yes ∧
    e.recorded check_2d3f842df26e_13.office check_2d3f842df26e_13.task = .yes ∧ routeCheck check_2d3f842df26e_13.route e = .yes :=
  completed_iff check_2d3f842df26e_13 e
example : tests check_2d3f842df26e_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三条（节选）　自治区劳动行政主管部门对全区矿山安全工作实施统一监督。
指定主体实际经办的核对
-/
def check_6dd67b2d6b66_3 : Rule :=
  ⟨"自治区劳动行政主管部门", "自治区劳动行政主管部门", "对全区矿山安全工作实施统一监督", .routine⟩
theorem rule_6dd67b2d6b66_3 (e : Evidence) :
    completed check_6dd67b2d6b66_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_6dd67b2d6b66_3.scope = .yes ∧
    e.identity check_6dd67b2d6b66_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6dd67b2d6b66_3.office check_6dd67b2d6b66_3.task = .yes ∧
    e.recorded check_6dd67b2d6b66_3.office check_6dd67b2d6b66_3.task = .yes ∧ routeCheck check_6dd67b2d6b66_3.route e = .yes :=
  completed_iff check_6dd67b2d6b66_3 e
example : tests check_6dd67b2d6b66_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三十九条（节选）　自治区人民政府负责管理地震工作的部门负责审定自治区行政区域内建设工程的地震安全性评价报告，确定抗震设防要求。
指定主体实际经办的核对
-/
def check_c8a4fd7ea7a5_39 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "负责管理地震工作的部门负责审定自治区行政区域内建设工程的地震安全性评价报告，确定抗震设防要求", .routine⟩
theorem rule_c8a4fd7ea7a5_39 (e : Evidence) :
    completed check_c8a4fd7ea7a5_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_c8a4fd7ea7a5_39.scope = .yes ∧
    e.identity check_c8a4fd7ea7a5_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c8a4fd7ea7a5_39.office check_c8a4fd7ea7a5_39.task = .yes ∧
    e.recorded check_c8a4fd7ea7a5_39.office check_c8a4fd7ea7a5_39.task = .yes ∧ routeCheck check_c8a4fd7ea7a5_39.route e = .yes :=
  completed_iff check_c8a4fd7ea7a5_39 e
example : tests check_c8a4fd7ea7a5_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第十九条（节选）　各级平安建设组织协调机构建立健全矛盾纠纷多元化解机制，组织相关部门制定矛盾纠纷化解专项治理工作方案，开展矛盾纠纷排查和专项治理，充分发挥公证、调解、仲裁、行政裁决、行政复议、诉讼等作用，促进矛盾纠纷及时有效化解。
指定主体实际经办的核对
-/
def check_80f33d97f99c_19 : Rule :=
  ⟨"各级平安建设组织", "各级平安建设组织", "协调机构建立健全矛盾纠纷多元化解机制，组织相关部门制定矛盾纠纷化解专项治理工作方案，开展矛盾纠纷排查和专项治理，充分发挥公证、调解、仲裁、行政裁决、行政复议、诉讼等作用，促进矛盾纠纷及时有效化解", .routine⟩
theorem rule_80f33d97f99c_19 (e : Evidence) :
    completed check_80f33d97f99c_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_80f33d97f99c_19.scope = .yes ∧
    e.identity check_80f33d97f99c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_80f33d97f99c_19.office check_80f33d97f99c_19.task = .yes ∧
    e.recorded check_80f33d97f99c_19.office check_80f33d97f99c_19.task = .yes ∧ routeCheck check_80f33d97f99c_19.route e = .yes :=
  completed_iff check_80f33d97f99c_19 e
example : tests check_80f33d97f99c_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十二条（节选）　工程造价咨询机构根据委托对建筑工程造价的确定与控制提供专业服务，按照工程建设标准范围和定额，真实、准确、客观、公正地出具工程造价成果文件。
指定主体实际经办的核对
-/
def check_06ac4c5cfcec_32 : Rule :=
  ⟨"工程造价咨询机构", "工程造价咨询机构", "根据委托对建筑工程造价的确定与控制提供专业服务，按照工程建设标准范围和定额，真实、准确、客观、公正地出具工程造价成果文件", .routine⟩
theorem rule_06ac4c5cfcec_32 (e : Evidence) :
    completed check_06ac4c5cfcec_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_06ac4c5cfcec_32.scope = .yes ∧
    e.identity check_06ac4c5cfcec_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_06ac4c5cfcec_32.office check_06ac4c5cfcec_32.task = .yes ∧
    e.recorded check_06ac4c5cfcec_32.office check_06ac4c5cfcec_32.task = .yes ∧ routeCheck check_06ac4c5cfcec_32.route e = .yes :=
  completed_iff check_06ac4c5cfcec_32 e
example : tests check_06ac4c5cfcec_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十三条（节选）　自治区人民政府住房和城乡建设主管部门会同有关部门制定、发布自治区建筑工程项目基价、人工、材料消耗和费用定额，并根据市场价格变化情况，适时发布材料价格信息。
指定主体共同办理的核对
-/
def check_06ac4c5cfcec_33 : Rule :=
  ⟨"自治区人民政府住房和城乡建设主管部门", "自治区人民政府住房和城乡建设主管部门", "会同有关部门制定、发布自治区建筑工程项目基价、人工、材料消耗和费用定额，并根据市场价格变化情况，适时发布材料价格信息", .coordination⟩
theorem rule_06ac4c5cfcec_33 (e : Evidence) :
    completed check_06ac4c5cfcec_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_06ac4c5cfcec_33.scope = .yes ∧
    e.identity check_06ac4c5cfcec_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_06ac4c5cfcec_33.office check_06ac4c5cfcec_33.task = .yes ∧
    e.recorded check_06ac4c5cfcec_33.office check_06ac4c5cfcec_33.task = .yes ∧ routeCheck check_06ac4c5cfcec_33.route e = .yes :=
  completed_iff check_06ac4c5cfcec_33 e
example : tests check_06ac4c5cfcec_33 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第二十七条（节选）　直接分管安全生产工作的负责人依法对本单位的建设工程安全生产工作具体负责。
指定主体实际经办的核对
-/
def check_0fc350cb0dbe_27 : Rule :=
  ⟨"直接分管安全生产工作的负责人", "直接分管安全生产工作的负责人", "依法对本单位的建设工程安全生产工作具体负责", .routine⟩
theorem rule_0fc350cb0dbe_27 (e : Evidence) :
    completed check_0fc350cb0dbe_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_0fc350cb0dbe_27.scope = .yes ∧
    e.identity check_0fc350cb0dbe_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0fc350cb0dbe_27.office check_0fc350cb0dbe_27.task = .yes ∧
    e.recorded check_0fc350cb0dbe_27.office check_0fc350cb0dbe_27.task = .yes ∧ routeCheck check_0fc350cb0dbe_27.route e = .yes :=
  completed_iff check_0fc350cb0dbe_27 e
example : tests check_0fc350cb0dbe_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第二十六条（节选）　自治区人民政府根据本条例的原则精神，制定南北山绿化管护的具体办法。
指定主体实际经办的核对
-/
def check_c480ad08e44b_26 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "根据本条例的原则精神，制定南北山绿化管护的具体办法", .routine⟩
theorem rule_c480ad08e44b_26 (e : Evidence) :
    completed check_c480ad08e44b_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_c480ad08e44b_26.scope = .yes ∧
    e.identity check_c480ad08e44b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c480ad08e44b_26.office check_c480ad08e44b_26.task = .yes ∧
    e.recorded check_c480ad08e44b_26.office check_c480ad08e44b_26.task = .yes ∧ routeCheck check_c480ad08e44b_26.route e = .yes :=
  completed_iff check_c480ad08e44b_26 e
example : tests check_c480ad08e44b_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第十一条（节选）　各级人民政府或者有关部门对在流动人口服务管理工作中作出显著成绩的单位、个人，以及对当地社会稳定和经济社会发展作出突出贡献的流动人口给予表彰、奖励。
指定主体实际经办的核对
-/
def check_485bb695aa8b_11 : Rule :=
  ⟨"各级人民政府或者有关部门", "各级人民政府或者有关部门", "对在流动人口服务管理工作中作出显著成绩的单位、个人，以及对当地社会稳定和经济社会发展作出突出贡献的流动人口给予表彰、奖励", .routine⟩
theorem rule_485bb695aa8b_11 (e : Evidence) :
    completed check_485bb695aa8b_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_485bb695aa8b_11.scope = .yes ∧
    e.identity check_485bb695aa8b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_485bb695aa8b_11.office check_485bb695aa8b_11.task = .yes ∧
    e.recorded check_485bb695aa8b_11.office check_485bb695aa8b_11.task = .yes ∧ routeCheck check_485bb695aa8b_11.route e = .yes :=
  completed_iff check_485bb695aa8b_11 e
example : tests check_485bb695aa8b_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第十七条（节选）　市场监督管理部门依法为从事生产经营活动的流动人口提供注册登记等服务，维护流动人口在生产经营活动中的合法权益。
指定主体实际经办的核对
-/
def check_485bb695aa8b_17 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "依法为从事生产经营活动的流动人口提供注册登记等服务，维护流动人口在生产经营活动中的合法权益", .routine⟩
theorem rule_485bb695aa8b_17 (e : Evidence) :
    completed check_485bb695aa8b_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_485bb695aa8b_17.scope = .yes ∧
    e.identity check_485bb695aa8b_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_485bb695aa8b_17.office check_485bb695aa8b_17.task = .yes ∧
    e.recorded check_485bb695aa8b_17.office check_485bb695aa8b_17.task = .yes ∧ routeCheck check_485bb695aa8b_17.route e = .yes :=
  completed_iff check_485bb695aa8b_17 e
example : tests check_485bb695aa8b_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四十四条（节选）　各级人民政府对农牧区集体矿山企业和个体采矿者，一律实行当地乡镇集体企业和个体工商户的现行优惠政策。
指定主体实际经办的核对
-/
def check_94352a7cabee_44 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对农牧区集体矿山企业和个体采矿者，一律实行当地乡镇集体企业和个体工商户的现行优惠政策", .routine⟩
theorem rule_94352a7cabee_44 (e : Evidence) :
    completed check_94352a7cabee_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_94352a7cabee_44.scope = .yes ∧
    e.identity check_94352a7cabee_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94352a7cabee_44.office check_94352a7cabee_44.task = .yes ∧
    e.recorded check_94352a7cabee_44.office check_94352a7cabee_44.task = .yes ∧ routeCheck check_94352a7cabee_44.route e = .yes :=
  completed_iff check_94352a7cabee_44 e
example : tests check_94352a7cabee_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三条（节选）　各级人民政府按照统筹规划、条块结合、分层负责、联合建设的方针，制定邮电通信事业的发展规划，加快邮电通信设施的建设和更新改造，不断提高邮电通信能力。
指定主体实际经办的核对
-/
def check_c351da1cef2c_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "按照统筹规划、条块结合、分层负责、联合建设的方针，制定邮电通信事业的发展规划，加快邮电通信设施的建设和更新改造，不断提高邮电通信能力", .routine⟩
theorem rule_c351da1cef2c_3 (e : Evidence) :
    completed check_c351da1cef2c_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_c351da1cef2c_3.scope = .yes ∧
    e.identity check_c351da1cef2c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c351da1cef2c_3.office check_c351da1cef2c_3.task = .yes ∧
    e.recorded check_c351da1cef2c_3.office check_c351da1cef2c_3.task = .yes ∧ routeCheck check_c351da1cef2c_3.route e = .yes :=
  completed_iff check_c351da1cef2c_3 e
example : tests check_c351da1cef2c_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
