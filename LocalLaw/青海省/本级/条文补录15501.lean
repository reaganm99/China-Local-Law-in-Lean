import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第四十二条（节选）　违反本条例规定，企业无正当理由降低协商代表工资、福利待遇的，由县级以上人民政府人力资源和社会保障主管部门责令企业补发协商代表应得的工资，恢复其应有的福利待遇。
明示条件分句·责令事项及前提核对
-/
def check_2e4dd505878b_42 : Rule :=
  ⟨"违反本条例规定，企业无正当理由降低协商代表工资、福利待遇的", "由县级以上人民政府人力资源和社会保障主管部门责令企业补发协商代表应得的工资，恢复其应有的福利待遇", .rectify⟩
theorem rule_2e4dd505878b_42 (e : Evidence) :
    inspectCase check_2e4dd505878b_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e4dd505878b_42.situation = .yes ∧ e.responseScope check_2e4dd505878b_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e4dd505878b_42.branch e = .yes ∧
    e.record check_2e4dd505878b_42.branch check_2e4dd505878b_42.response = .yes :=
  documented_iff check_2e4dd505878b_42 e
example : tests check_2e4dd505878b_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第四十四条（节选）　协商代表违反本条例规定，泄露在工资集体协商过程中知悉的企业商业秘密的，依法承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_2e4dd505878b_44 : Rule :=
  ⟨"协商代表违反本条例规定，泄露在工资集体协商过程中知悉的企业商业秘密的", "依法承担相应的法律责任", .liability⟩
theorem rule_2e4dd505878b_44 (e : Evidence) :
    inspectCase check_2e4dd505878b_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e4dd505878b_44.situation = .yes ∧ e.responseScope check_2e4dd505878b_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e4dd505878b_44.branch e = .yes ∧
    e.record check_2e4dd505878b_44.branch check_2e4dd505878b_44.response = .yes :=
  documented_iff check_2e4dd505878b_44 e
example : tests check_2e4dd505878b_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第四十二条（节选）　辅警履行职责侵犯公民、法人或者其他组织合法权益造成损害的，由辅警所在的公安机关依法予以赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_8259e09b21f0_42 : Rule :=
  ⟨"辅警履行职责侵犯公民、法人或者其他组织合法权益造成损害的", "由辅警所在的公安机关依法予以赔偿", .compensate⟩
theorem rule_8259e09b21f0_42 (e : Evidence) :
    inspectCase check_8259e09b21f0_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8259e09b21f0_42.situation = .yes ∧ e.responseScope check_8259e09b21f0_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8259e09b21f0_42.branch e = .yes ∧
    e.record check_8259e09b21f0_42.branch check_8259e09b21f0_42.response = .yes :=
  documented_iff check_8259e09b21f0_42 e
example : tests check_8259e09b21f0_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第三十二条（节选）　因农业机械维修质量不合格或者农业机械事故造成人身伤害或者财产损失的，依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_1da674b2f354_32 : Rule :=
  ⟨"因农业机械维修质量不合格或者农业机械事故造成人身伤害或者财产损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_1da674b2f354_32 (e : Evidence) :
    inspectCase check_1da674b2f354_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1da674b2f354_32.situation = .yes ∧ e.responseScope check_1da674b2f354_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1da674b2f354_32.branch e = .yes ∧
    e.record check_1da674b2f354_32.branch check_1da674b2f354_32.response = .yes :=
  documented_iff check_1da674b2f354_32 e
example : tests check_1da674b2f354_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第二十六条（节选）　人力资源社会保障部门、劳动保障监察机构及其工作人员违法行使职权，侵犯用人单位或者劳动者合法权益的，依法承担赔偿责任。
明示条件分句·追责前提及认定核对
-/
def check_8f6298c8bfef_26 : Rule :=
  ⟨"人力资源社会保障部门、劳动保障监察机构及其工作人员违法行使职权，侵犯用人单位或者劳动者合法权益的", "依法承担赔偿责任", .liability⟩
theorem rule_8f6298c8bfef_26 (e : Evidence) :
    inspectCase check_8f6298c8bfef_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f6298c8bfef_26.situation = .yes ∧ e.responseScope check_8f6298c8bfef_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f6298c8bfef_26.branch e = .yes ∧
    e.record check_8f6298c8bfef_26.branch check_8f6298c8bfef_26.response = .yes :=
  documented_iff check_8f6298c8bfef_26 e
example : tests check_8f6298c8bfef_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第七十一条（节选）　各级人民政府及其有关部门违反相关法律和本条例规定，在履行相关职责中有玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予警告、记过、记大过或者降级处分；
明示条件分句·处罚条件及认定核对
-/
def check_725980c6b219_71 : Rule :=
  ⟨"各级人民政府及其有关部门违反相关法律和本条例规定，在履行相关职责中有玩忽职守、滥用职权、徇私舞弊行为的", "对直接负责的主管人员和其他直接责任人员依法给予警告、记过、记大过或者降级处分", .impose⟩
theorem rule_725980c6b219_71 (e : Evidence) :
    inspectCase check_725980c6b219_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_725980c6b219_71.situation = .yes ∧ e.responseScope check_725980c6b219_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_725980c6b219_71.branch e = .yes ∧
    e.record check_725980c6b219_71.branch check_725980c6b219_71.response = .yes :=
  documented_iff check_725980c6b219_71 e
example : tests check_725980c6b219_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第三十八条（节选）　单位或者个人违反本条例规定造成地方病病（疫）情扩大或者传播、流行，对公众健康造成危害的，依照有关法律法规进行处理；
明示条件分句·处理依据转引核对
-/
def check_1a5f89e11c3b_38 : Rule :=
  ⟨"单位或者个人违反本条例规定造成地方病病（疫）情扩大或者传播、流行，对公众健康造成危害的", "依照有关法律法规进行处理", .refer⟩
theorem rule_1a5f89e11c3b_38 (e : Evidence) :
    inspectCase check_1a5f89e11c3b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a5f89e11c3b_38.situation = .yes ∧ e.responseScope check_1a5f89e11c3b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a5f89e11c3b_38.branch e = .yes ∧
    e.record check_1a5f89e11c3b_38.branch check_1a5f89e11c3b_38.response = .yes :=
  documented_iff check_1a5f89e11c3b_38 e
example : tests check_1a5f89e11c3b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第三十九条（节选）　卫生及有关行政管理部门的工作人员在地方病防治工作中不履行职责，玩忽职守、失职、渎职，造成地方病病（疫）情扩大或者传播、流行，对公众健康造成危害的，依照有关法律法规给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_1a5f89e11c3b_39 : Rule :=
  ⟨"卫生及有关行政管理部门的工作人员在地方病防治工作中不履行职责，玩忽职守、失职、渎职，造成地方病病（疫）情扩大或者传播、流行，对公众健康造成危害的", "依照有关法律法规给予行政处分", .discipline⟩
theorem rule_1a5f89e11c3b_39 (e : Evidence) :
    inspectCase check_1a5f89e11c3b_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a5f89e11c3b_39.situation = .yes ∧ e.responseScope check_1a5f89e11c3b_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a5f89e11c3b_39.branch e = .yes ∧
    e.record check_1a5f89e11c3b_39.branch check_1a5f89e11c3b_39.response = .yes :=
  documented_iff check_1a5f89e11c3b_39 e
example : tests check_1a5f89e11c3b_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第四十条（节选）　违反本条例规定，将验收不合格的房屋交付使用的，由县级以上房产行政主管部门责令限期返修，并处交付使用房屋总造价百分之二以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_fbe7b8f32a14_40 : Rule :=
  ⟨"违反本条例规定，将验收不合格的房屋交付使用的", "由县级以上房产行政主管部门责令限期返修，并处交付使用房屋总造价百分之二以下的罚款", .impose⟩
theorem rule_fbe7b8f32a14_40 (e : Evidence) :
    inspectCase check_fbe7b8f32a14_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbe7b8f32a14_40.situation = .yes ∧ e.responseScope check_fbe7b8f32a14_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbe7b8f32a14_40.branch e = .yes ∧
    e.record check_fbe7b8f32a14_40.branch check_fbe7b8f32a14_40.response = .yes :=
  documented_iff check_fbe7b8f32a14_40 e
example : tests check_fbe7b8f32a14_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第三十三条（节选）　从事母婴保健技术服务的人员出具虚假医学证明文件的，依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_6fb228e6e27c_33 : Rule :=
  ⟨"从事母婴保健技术服务的人员出具虚假医学证明文件的", "依法给予处分", .discipline⟩
theorem rule_6fb228e6e27c_33 (e : Evidence) :
    inspectCase check_6fb228e6e27c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6fb228e6e27c_33.situation = .yes ∧ e.responseScope check_6fb228e6e27c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6fb228e6e27c_33.branch e = .yes ∧
    e.record check_6fb228e6e27c_33.branch check_6fb228e6e27c_33.response = .yes :=
  documented_iff check_6fb228e6e27c_33 e
example : tests check_6fb228e6e27c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十六条（节选）　领取养殖使用证的单位和个人，无正当理由使用水面荒芜满一年的，由发证机构责令限期开发利用；
明示条件分句·责令事项及前提核对
-/
def check_a0f29f0a6fec_16 : Rule :=
  ⟨"领取养殖使用证的单位和个人，无正当理由使用水面荒芜满一年的", "由发证机构责令限期开发利用", .rectify⟩
theorem rule_a0f29f0a6fec_16 (e : Evidence) :
    inspectCase check_a0f29f0a6fec_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0f29f0a6fec_16.situation = .yes ∧ e.responseScope check_a0f29f0a6fec_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0f29f0a6fec_16.branch e = .yes ∧
    e.record check_a0f29f0a6fec_16.branch check_a0f29f0a6fec_16.response = .yes :=
  documented_iff check_a0f29f0a6fec_16 e
example : tests check_a0f29f0a6fec_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十二条（节选）　违反本办法规定，超过核定的载畜量放牧的，由县级以上人民政府林业草原主管部门或者草原监督管理机构责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_d4ff5d87c899_62 : Rule :=
  ⟨"违反本办法规定，超过核定的载畜量放牧的", "由县级以上人民政府林业草原主管部门或者草原监督管理机构责令限期改正", .rectify⟩
theorem rule_d4ff5d87c899_62 (e : Evidence) :
    inspectCase check_d4ff5d87c899_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4ff5d87c899_62.situation = .yes ∧ e.responseScope check_d4ff5d87c899_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4ff5d87c899_62.branch e = .yes ∧
    e.record check_d4ff5d87c899_62.branch check_d4ff5d87c899_62.response = .yes :=
  documented_iff check_d4ff5d87c899_62 e
example : tests check_d4ff5d87c899_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第七十一条（节选）　公路客运车辆违反规定载货和货运机动车违反规定载客的，由公安机关交通管理部门扣留机动车至违法状态消除，对机动车驾驶人处以五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_066e86fbdc3a_71 : Rule :=
  ⟨"公路客运车辆违反规定载货和货运机动车违反规定载客的", "由公安机关交通管理部门扣留机动车至违法状态消除，对机动车驾驶人处以五百元罚款", .impose⟩
theorem rule_066e86fbdc3a_71 (e : Evidence) :
    inspectCase check_066e86fbdc3a_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_066e86fbdc3a_71.situation = .yes ∧ e.responseScope check_066e86fbdc3a_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_066e86fbdc3a_71.branch e = .yes ∧
    e.record check_066e86fbdc3a_71.branch check_066e86fbdc3a_71.response = .yes :=
  documented_iff check_066e86fbdc3a_71 e
example : tests check_066e86fbdc3a_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第三十一条（节选）　野生动物行政主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级主管机关给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_af9bf155eacf_31 : Rule :=
  ⟨"野生动物行政主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "由所在单位或者上级主管机关给予行政处分", .discipline⟩
theorem rule_af9bf155eacf_31 (e : Evidence) :
    inspectCase check_af9bf155eacf_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af9bf155eacf_31.situation = .yes ∧ e.responseScope check_af9bf155eacf_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af9bf155eacf_31.branch e = .yes ∧
    e.record check_af9bf155eacf_31.branch check_af9bf155eacf_31.response = .yes :=
  documented_iff check_af9bf155eacf_31 e
example : tests check_af9bf155eacf_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二十六条（节选）　设置发布户外广告，违反城市规划、市容环卫、城建、交通、消防安全、园林绿化等法律、法规的，分别由有关行政管理部门依据有关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0466b24a3275_26 : Rule :=
  ⟨"设置发布户外广告，违反城市规划、市容环卫、城建、交通、消防安全、园林绿化等法律、法规的", "分别由有关行政管理部门依据有关法律、法规的规定处罚", .impose⟩
theorem rule_0466b24a3275_26 (e : Evidence) :
    inspectCase check_0466b24a3275_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0466b24a3275_26.situation = .yes ∧ e.responseScope check_0466b24a3275_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0466b24a3275_26.branch e = .yes ∧
    e.record check_0466b24a3275_26.branch check_0466b24a3275_26.response = .yes :=
  documented_iff check_0466b24a3275_26 e
example : tests check_0466b24a3275_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第五十五条（节选）　学校、幼儿园、婴幼儿照护服务等机构及其教职员工违反本条例规定的，由公安、教育行政、卫生健康、市场监督管理等部门按照职责分工责令改正；
明示条件分句·责令事项及前提核对
-/
def check_d6fcc620bbf9_55 : Rule :=
  ⟨"学校、幼儿园、婴幼儿照护服务等机构及其教职员工违反本条例规定的", "由公安、教育行政、卫生健康、市场监督管理等部门按照职责分工责令改正", .rectify⟩
theorem rule_d6fcc620bbf9_55 (e : Evidence) :
    inspectCase check_d6fcc620bbf9_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6fcc620bbf9_55.situation = .yes ∧ e.responseScope check_d6fcc620bbf9_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6fcc620bbf9_55.branch e = .yes ∧
    e.record check_d6fcc620bbf9_55.branch check_d6fcc620bbf9_55.response = .yes :=
  documented_iff check_d6fcc620bbf9_55 e
example : tests check_d6fcc620bbf9_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第五十六条（节选）　违反本条例规定，向未成年人提供文身服务或者医疗美容服务的，由市场监督管理或者卫生健康主管部门依照国家有关规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_d6fcc620bbf9_56 : Rule :=
  ⟨"违反本条例规定，向未成年人提供文身服务或者医疗美容服务的", "由市场监督管理或者卫生健康主管部门依照国家有关规定予以处理", .refer⟩
theorem rule_d6fcc620bbf9_56 (e : Evidence) :
    inspectCase check_d6fcc620bbf9_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6fcc620bbf9_56.situation = .yes ∧ e.responseScope check_d6fcc620bbf9_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6fcc620bbf9_56.branch e = .yes ∧
    e.record check_d6fcc620bbf9_56.branch check_d6fcc620bbf9_56.response = .yes :=
  documented_iff check_d6fcc620bbf9_56 e
example : tests check_d6fcc620bbf9_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第十三条（节选）　拒不改正的，对个体工商户处以100元---300元的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_f4a70640f0d7_13 : Rule :=
  ⟨"拒不改正的", "对个体工商户处以100元---300元的罚款", .impose⟩
theorem rule_f4a70640f0d7_13 (e : Evidence) :
    inspectCase check_f4a70640f0d7_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4a70640f0d7_13.situation = .yes ∧ e.responseScope check_f4a70640f0d7_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4a70640f0d7_13.branch e = .yes ∧
    e.record check_f4a70640f0d7_13.branch check_f4a70640f0d7_13.response = .yes :=
  documented_iff check_f4a70640f0d7_13 e
example : tests check_f4a70640f0d7_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十六条（节选）　超越批准的矿区范围采矿的，责令退回本矿区范围内开采、赔偿损失，没收越界开采的矿产品和违法所得，可以并处违法所得百分之三十以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_06a1ef19c08b_56 : Rule :=
  ⟨"超越批准的矿区范围采矿的", "责令退回本矿区范围内开采、赔偿损失，没收越界开采的矿产品和违法所得，可以并处违法所得百分之三十以下的罚款", .impose⟩
theorem rule_06a1ef19c08b_56 (e : Evidence) :
    inspectCase check_06a1ef19c08b_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06a1ef19c08b_56.situation = .yes ∧ e.responseScope check_06a1ef19c08b_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06a1ef19c08b_56.branch e = .yes ∧
    e.record check_06a1ef19c08b_56.branch check_06a1ef19c08b_56.response = .yes :=
  documented_iff check_06a1ef19c08b_56 e
example : tests check_06a1ef19c08b_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第三十四条（节选）　县级以上人民政府有关部门和社会科学界联合会不依法履行社会科学普及职责的，由同级人民政府责令限期整改，对有关负责人和直接责任人依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_5d4de8d3b67a_34 : Rule :=
  ⟨"县级以上人民政府有关部门和社会科学界联合会不依法履行社会科学普及职责的", "由同级人民政府责令限期整改，对有关负责人和直接责任人依法给予处分", .discipline⟩
theorem rule_5d4de8d3b67a_34 (e : Evidence) :
    inspectCase check_5d4de8d3b67a_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d4de8d3b67a_34.situation = .yes ∧ e.responseScope check_5d4de8d3b67a_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d4de8d3b67a_34.branch e = .yes ∧
    e.record check_5d4de8d3b67a_34.branch check_5d4de8d3b67a_34.response = .yes :=
  documented_iff check_5d4de8d3b67a_34 e
example : tests check_5d4de8d3b67a_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第二十三条（节选）　违反本条例规定，在野外观察、拍摄野生动物惊扰其正常栖息的，由县级以上人民政府野生动物保护主管部门责令停止违法行为并予以警告；
明示条件分句·处罚条件及认定核对
-/
def check_3080f840915f_23 : Rule :=
  ⟨"违反本条例规定，在野外观察、拍摄野生动物惊扰其正常栖息的", "由县级以上人民政府野生动物保护主管部门责令停止违法行为并予以警告", .impose⟩
theorem rule_3080f840915f_23 (e : Evidence) :
    inspectCase check_3080f840915f_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3080f840915f_23.situation = .yes ∧ e.responseScope check_3080f840915f_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3080f840915f_23.branch e = .yes ∧
    e.record check_3080f840915f_23.branch check_3080f840915f_23.response = .yes :=
  documented_iff check_3080f840915f_23 e
example : tests check_3080f840915f_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第四十九条（节选）　违反本条例规定，制造、散布地震谣言，扰乱社会正常秩序的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_53400582515a_49 : Rule :=
  ⟨"违反本条例规定，制造、散布地震谣言，扰乱社会正常秩序的", "由公安机关依法给予处罚", .impose⟩
theorem rule_53400582515a_49 (e : Evidence) :
    inspectCase check_53400582515a_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_53400582515a_49.situation = .yes ∧ e.responseScope check_53400582515a_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_53400582515a_49.branch e = .yes ∧
    e.record check_53400582515a_49.branch check_53400582515a_49.response = .yes :=
  documented_iff check_53400582515a_49 e
example : tests check_53400582515a_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第二十四条（节选）　违反本条例规定的，由监察、审计机关和财政等部门依照国务院《财政违法行为处罚处分条例》等法规的规定处理。
明示条件分句·处罚条件及认定核对
-/
def check_a90a90ede142_24 : Rule :=
  ⟨"违反本条例规定的", "由监察、审计机关和财政等部门依照国务院《财政违法行为处罚处分条例》等法规的规定处理", .impose⟩
theorem rule_a90a90ede142_24 (e : Evidence) :
    inspectCase check_a90a90ede142_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a90a90ede142_24.situation = .yes ∧ e.responseScope check_a90a90ede142_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a90a90ede142_24.branch e = .yes ∧
    e.record check_a90a90ede142_24.branch check_a90a90ede142_24.response = .yes :=
  documented_iff check_a90a90ede142_24 e
example : tests check_a90a90ede142_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第五十一条（节选）　违反本条例规定，省人民政府交通运输主管部门、公安机关、高速公路经营者等有关部门及其工作人员在高速公路管理过程中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_32250ed8d37c_51 : Rule :=
  ⟨"违反本条例规定，省人民政府交通运输主管部门、公安机关、高速公路经营者等有关部门及其工作人员在高速公路管理过程中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_32250ed8d37c_51 (e : Evidence) :
    inspectCase check_32250ed8d37c_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32250ed8d37c_51.situation = .yes ∧ e.responseScope check_32250ed8d37c_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32250ed8d37c_51.branch e = .yes ∧
    e.record check_32250ed8d37c_51.branch check_32250ed8d37c_51.response = .yes :=
  documented_iff check_32250ed8d37c_51 e
example : tests check_32250ed8d37c_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
