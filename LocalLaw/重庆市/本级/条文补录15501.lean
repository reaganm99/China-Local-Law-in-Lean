import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第五十六条（节选）　中医诊所有违反本条例第十九条第一款规定行为的，由区县（自治县）中医药主管部门按照《中华人民共和国中医药法》和国家卫生健康主管部门有关中医诊所备案的规定处理。
明示条件分句·处理依据转引核对
-/
def check_d630eb2dfddc_56 : Rule :=
  ⟨"中医诊所有违反本条例第十九条第一款规定行为的", "由区县（自治县）中医药主管部门按照《中华人民共和国中医药法》和国家卫生健康主管部门有关中医诊所备案的规定处理", .refer⟩
theorem rule_d630eb2dfddc_56 (e : Evidence) :
    inspectCase check_d630eb2dfddc_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d630eb2dfddc_56.situation = .yes ∧ e.responseScope check_d630eb2dfddc_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d630eb2dfddc_56.branch e = .yes ∧
    e.record check_d630eb2dfddc_56.branch check_d630eb2dfddc_56.response = .yes :=
  documented_iff check_d630eb2dfddc_56 e
example : tests check_d630eb2dfddc_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第十九条（节选）　违反本条例规定，在禁止吸烟公共场所吸烟的，由相关监督管理部门责令改正，可以处五十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_7f803890da3c_19 : Rule :=
  ⟨"违反本条例规定，在禁止吸烟公共场所吸烟的", "由相关监督管理部门责令改正，可以处五十元罚款", .impose⟩
theorem rule_7f803890da3c_19 (e : Evidence) :
    inspectCase check_7f803890da3c_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f803890da3c_19.situation = .yes ∧ e.responseScope check_7f803890da3c_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f803890da3c_19.branch e = .yes ∧
    e.record check_7f803890da3c_19.branch check_7f803890da3c_19.response = .yes :=
  documented_iff check_7f803890da3c_19 e
example : tests check_7f803890da3c_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第三十七条（节选）　违反本条例规定应当予以处罚的行为，法律、法规已有规定的，由公安、农业农村、城市管理等部门依照相关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_94ba3c592b64_37 : Rule :=
  ⟨"违反本条例规定应当予以处罚的行为，法律、法规已有规定的", "由公安、农业农村、城市管理等部门依照相关规定予以处罚", .impose⟩
theorem rule_94ba3c592b64_37 (e : Evidence) :
    inspectCase check_94ba3c592b64_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94ba3c592b64_37.situation = .yes ∧ e.responseScope check_94ba3c592b64_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94ba3c592b64_37.branch e = .yes ∧
    e.record check_94ba3c592b64_37.branch check_94ba3c592b64_37.response = .yes :=
  documented_iff check_94ba3c592b64_37 e
example : tests check_94ba3c592b64_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第四十二条（节选）　用工单位违法延长被派遣劳动者工作时间的，由人力资源社会保障主管部门给予警告，责令限期改正，并可以按照受侵害被派遣劳动者每人一百元以上五百元以下的标准计算，处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4a656ddb1a62_42 : Rule :=
  ⟨"用工单位违法延长被派遣劳动者工作时间的", "由人力资源社会保障主管部门给予警告，责令限期改正，并可以按照受侵害被派遣劳动者每人一百元以上五百元以下的标准计算，处以罚款", .impose⟩
theorem rule_4a656ddb1a62_42 (e : Evidence) :
    inspectCase check_4a656ddb1a62_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a656ddb1a62_42.situation = .yes ∧ e.responseScope check_4a656ddb1a62_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a656ddb1a62_42.branch e = .yes ∧
    e.record check_4a656ddb1a62_42.branch check_4a656ddb1a62_42.response = .yes :=
  documented_iff check_4a656ddb1a62_42 e
example : tests check_4a656ddb1a62_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第五十条（节选）　房屋征收范围确定并公布后，被征收人采取新建、扩建、改建房屋，改变土地房屋用途，或者伪造变造设施设备铭牌等方式骗取征收补偿费用的，依法没收违法所得。
明示条件分句·处罚条件及认定核对
-/
def check_5ece454ddfa6_50 : Rule :=
  ⟨"房屋征收范围确定并公布后，被征收人采取新建、扩建、改建房屋，改变土地房屋用途，或者伪造变造设施设备铭牌等方式骗取征收补偿费用的", "依法没收违法所得", .impose⟩
theorem rule_5ece454ddfa6_50 (e : Evidence) :
    inspectCase check_5ece454ddfa6_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ece454ddfa6_50.situation = .yes ∧ e.responseScope check_5ece454ddfa6_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ece454ddfa6_50.branch e = .yes ∧
    e.record check_5ece454ddfa6_50.branch check_5ece454ddfa6_50.response = .yes :=
  documented_iff check_5ece454ddfa6_50 e
example : tests check_5ece454ddfa6_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第五十一条（节选）　房地产价格评估机构违反本条例第二十八条第一款第一项至第五项规定的，由市住房城乡建设主管部门予以警告，可以责令停业一个月以上六个月以下；
明示条件分句·处罚条件及认定核对
-/
def check_5ece454ddfa6_51 : Rule :=
  ⟨"房地产价格评估机构违反本条例第二十八条第一款第一项至第五项规定的", "由市住房城乡建设主管部门予以警告，可以责令停业一个月以上六个月以下", .impose⟩
theorem rule_5ece454ddfa6_51 (e : Evidence) :
    inspectCase check_5ece454ddfa6_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ece454ddfa6_51.situation = .yes ∧ e.responseScope check_5ece454ddfa6_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ece454ddfa6_51.branch e = .yes ∧
    e.record check_5ece454ddfa6_51.branch check_5ece454ddfa6_51.response = .yes :=
  documented_iff check_5ece454ddfa6_51 e
example : tests check_5ece454ddfa6_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第五十三条（节选）　地质灾害危险性评估单位和地质灾害治理项目勘查、设计、施工及监理单位弄虚作假，或者降低工程质量的，由规划自然资源主管部门或者其他有关部门依照法律、法规规定处理。
明示条件分句·处理依据转引核对
-/
def check_f7dc296989df_53 : Rule :=
  ⟨"地质灾害危险性评估单位和地质灾害治理项目勘查、设计、施工及监理单位弄虚作假，或者降低工程质量的", "由规划自然资源主管部门或者其他有关部门依照法律、法规规定处理", .refer⟩
theorem rule_f7dc296989df_53 (e : Evidence) :
    inspectCase check_f7dc296989df_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7dc296989df_53.situation = .yes ∧ e.responseScope check_f7dc296989df_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7dc296989df_53.branch e = .yes ∧
    e.record check_f7dc296989df_53.branch check_f7dc296989df_53.response = .yes :=
  documented_iff check_f7dc296989df_53 e
example : tests check_f7dc296989df_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第六十三条（节选）　出租人、承租人违反本条例第三十三条、第三十四条和第三十五条规定的，由公安、住房城乡建设、市场监管、税务等部门按照相关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_5ac1555f3637_63 : Rule :=
  ⟨"出租人、承租人违反本条例第三十三条、第三十四条和第三十五条规定的", "由公安、住房城乡建设、市场监管、税务等部门按照相关规定予以处罚", .impose⟩
theorem rule_5ac1555f3637_63 (e : Evidence) :
    inspectCase check_5ac1555f3637_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ac1555f3637_63.situation = .yes ∧ e.responseScope check_5ac1555f3637_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ac1555f3637_63.branch e = .yes ∧
    e.record check_5ac1555f3637_63.branch check_5ac1555f3637_63.response = .yes :=
  documented_iff check_5ac1555f3637_63 e
example : tests check_5ac1555f3637_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第四十四条（节选）　基层法律服务工作者因违反本条例规定，在受到行政处罚后一年内又发生应当给予行政处罚情形的，区县（自治县）司法行政部门可以给予停止执业三个月以上一年以下的处罚；
明示条件分句·处罚条件及认定核对
-/
def check_6ddbca4bca15_44 : Rule :=
  ⟨"基层法律服务工作者因违反本条例规定，在受到行政处罚后一年内又发生应当给予行政处罚情形的", "区县（自治县）司法行政部门可以给予停止执业三个月以上一年以下的处罚", .impose⟩
theorem rule_6ddbca4bca15_44 (e : Evidence) :
    inspectCase check_6ddbca4bca15_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ddbca4bca15_44.situation = .yes ∧ e.responseScope check_6ddbca4bca15_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ddbca4bca15_44.branch e = .yes ∧
    e.record check_6ddbca4bca15_44.branch check_6ddbca4bca15_44.response = .yes :=
  documented_iff check_6ddbca4bca15_44 e
example : tests check_6ddbca4bca15_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第七十三条（节选）　违反本条例规定，机动车进入禁止或者限制行驶区域行驶的，由公安机关交通管理部门依法进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_01c5111672d9_73 : Rule :=
  ⟨"违反本条例规定，机动车进入禁止或者限制行驶区域行驶的", "由公安机关交通管理部门依法进行处罚", .impose⟩
theorem rule_01c5111672d9_73 (e : Evidence) :
    inspectCase check_01c5111672d9_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01c5111672d9_73.situation = .yes ∧ e.responseScope check_01c5111672d9_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01c5111672d9_73.branch e = .yes ∧
    e.record check_01c5111672d9_73.branch check_01c5111672d9_73.response = .yes :=
  documented_iff check_01c5111672d9_73 e
example : tests check_01c5111672d9_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第六十一条（节选）　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位违反本条例第五十二条第三款规定，未在工作场所醒目位置公示安全生产举报奖励制度的，由负有安全生产监督管理职责的部门责令限期改正。
明示条件分句·责令事项及前提核对
-/
def check_a76a38920ba6_61 : Rule :=
  ⟨"矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位违反本条例第五十二条第三款规定，未在工作场所醒目位置公示安全生产举报奖励制度的", "由负有安全生产监督管理职责的部门责令限期改正", .rectify⟩
theorem rule_a76a38920ba6_61 (e : Evidence) :
    inspectCase check_a76a38920ba6_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a76a38920ba6_61.situation = .yes ∧ e.responseScope check_a76a38920ba6_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a76a38920ba6_61.branch e = .yes ∧
    e.record check_a76a38920ba6_61.branch check_a76a38920ba6_61.response = .yes :=
  documented_iff check_a76a38920ba6_61 e
example : tests check_a76a38920ba6_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第三十七条（节选）　农业技术推广行政部门及其工作人员违法行使职权，侵犯公民、法人和其他组织权益造成损失的，应依法承担责任。
明示条件分句·追责前提及认定核对
-/
def check_103868b70616_37 : Rule :=
  ⟨"农业技术推广行政部门及其工作人员违法行使职权，侵犯公民、法人和其他组织权益造成损失的", "应依法承担责任", .liability⟩
theorem rule_103868b70616_37 (e : Evidence) :
    inspectCase check_103868b70616_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_103868b70616_37.situation = .yes ∧ e.responseScope check_103868b70616_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_103868b70616_37.branch e = .yes ∧
    e.record check_103868b70616_37.branch check_103868b70616_37.response = .yes :=
  documented_iff check_103868b70616_37 e
example : tests check_103868b70616_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第三十二条（节选）　农民专业合作社及其管理人员采取弄虚作假、隐瞒真实情况等方式，套取国家财政补助的，由有关部门追回，并依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_e7d876fb22de_32 : Rule :=
  ⟨"农民专业合作社及其管理人员采取弄虚作假、隐瞒真实情况等方式，套取国家财政补助的", "由有关部门追回，并依法追究法律责任", .liability⟩
theorem rule_e7d876fb22de_32 (e : Evidence) :
    inspectCase check_e7d876fb22de_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7d876fb22de_32.situation = .yes ∧ e.responseScope check_e7d876fb22de_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7d876fb22de_32.branch e = .yes ∧
    e.record check_e7d876fb22de_32.branch check_e7d876fb22de_32.response = .yes :=
  documented_iff check_e7d876fb22de_32 e
example : tests check_e7d876fb22de_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第六十一条（节选）　对赔偿义务机关应当追偿而拒不追偿的，由有关财政部门报请同级监察机关依法追究赔偿义务机关负责人的责任。
明示条件分句·追责前提及认定核对
-/
def check_c9128369c006_61 : Rule :=
  ⟨"对赔偿义务机关应当追偿而拒不追偿的", "由有关财政部门报请同级监察机关依法追究赔偿义务机关负责人的责任", .liability⟩
theorem rule_c9128369c006_61 (e : Evidence) :
    inspectCase check_c9128369c006_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9128369c006_61.situation = .yes ∧ e.responseScope check_c9128369c006_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9128369c006_61.branch e = .yes ∧
    e.record check_c9128369c006_61.branch check_c9128369c006_61.response = .yes :=
  documented_iff check_c9128369c006_61 e
example : tests check_c9128369c006_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第六十三条（节选）　国家机关及其工作人员采取威胁利诱手段，迫使赔偿请求人放弃或者部分放弃国家赔偿权利，或者在国家赔偿工作中滥用职权、玩忽职守、徇私舞弊、贪污受贿的，依法给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_c9128369c006_63 : Rule :=
  ⟨"国家机关及其工作人员采取威胁利诱手段，迫使赔偿请求人放弃或者部分放弃国家赔偿权利，或者在国家赔偿工作中滥用职权、玩忽职守、徇私舞弊、贪污受贿的", "依法给予行政处分", .discipline⟩
theorem rule_c9128369c006_63 (e : Evidence) :
    inspectCase check_c9128369c006_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9128369c006_63.situation = .yes ∧ e.responseScope check_c9128369c006_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9128369c006_63.branch e = .yes ∧
    e.record check_c9128369c006_63.branch check_c9128369c006_63.response = .yes :=
  documented_iff check_c9128369c006_63 e
example : tests check_c9128369c006_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第四十二条（节选）　母婴保健工作人员违反规定，出具有关虚假医学证明或者进行胎儿性别鉴定的，由其所在医疗保健机构或卫生行政部门给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_e957d3c4857e_42 : Rule :=
  ⟨"母婴保健工作人员违反规定，出具有关虚假医学证明或者进行胎儿性别鉴定的", "由其所在医疗保健机构或卫生行政部门给予行政处分", .discipline⟩
theorem rule_e957d3c4857e_42 (e : Evidence) :
    inspectCase check_e957d3c4857e_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e957d3c4857e_42.situation = .yes ∧ e.responseScope check_e957d3c4857e_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e957d3c4857e_42.branch e = .yes ∧
    e.record check_e957d3c4857e_42.branch check_e957d3c4857e_42.response = .yes :=
  documented_iff check_e957d3c4857e_42 e
example : tests check_e957d3c4857e_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第六十三条（节选）　按照规定标准获得安置补偿后，擅自返迁或要求再次补偿的，由移民行政部门会同有关部门依据职责，给予警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_540e00300e52_63 : Rule :=
  ⟨"按照规定标准获得安置补偿后，擅自返迁或要求再次补偿的", "由移民行政部门会同有关部门依据职责，给予警告，责令限期改正", .impose⟩
theorem rule_540e00300e52_63 (e : Evidence) :
    inspectCase check_540e00300e52_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_540e00300e52_63.situation = .yes ∧ e.responseScope check_540e00300e52_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_540e00300e52_63.branch e = .yes ∧
    e.record check_540e00300e52_63.branch check_540e00300e52_63.response = .yes :=
  documented_iff check_540e00300e52_63 e
example : tests check_540e00300e52_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十八条（节选）　重大活动承办单位、突发事件应对单位违反本条例规定，未完成档案移交的，由档案主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_c2fc4ef72123_48 : Rule :=
  ⟨"重大活动承办单位、突发事件应对单位违反本条例规定，未完成档案移交的", "由档案主管部门责令限期改正", .rectify⟩
theorem rule_c2fc4ef72123_48 (e : Evidence) :
    inspectCase check_c2fc4ef72123_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c2fc4ef72123_48.situation = .yes ∧ e.responseScope check_c2fc4ef72123_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c2fc4ef72123_48.branch e = .yes ∧
    e.record check_c2fc4ef72123_48.branch check_c2fc4ef72123_48.response = .yes :=
  documented_iff check_c2fc4ef72123_48 e
example : tests check_c2fc4ef72123_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第四十九条（节选）　违反本条例规定，胁迫、诱骗或者教唆残疾人从事违法活动的，按照其胁迫、诱骗或者教唆的行为处罚；
明示条件分句·处理依据转引核对
-/
def check_f2bf49c1e2d0_49 : Rule :=
  ⟨"违反本条例规定，胁迫、诱骗或者教唆残疾人从事违法活动的", "按照其胁迫、诱骗或者教唆的行为处罚", .refer⟩
theorem rule_f2bf49c1e2d0_49 (e : Evidence) :
    inspectCase check_f2bf49c1e2d0_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2bf49c1e2d0_49.situation = .yes ∧ e.responseScope check_f2bf49c1e2d0_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2bf49c1e2d0_49.branch e = .yes ∧
    e.record check_f2bf49c1e2d0_49.branch check_f2bf49c1e2d0_49.response = .yes :=
  documented_iff check_f2bf49c1e2d0_49 e
example : tests check_f2bf49c1e2d0_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十四条（节选）　违反本条例规定，机场管理机构、航空运输企业以及其他驻场单位未履行相关运营、安全环境保护义务的，依照《中华人民共和国民用航空法》、《民用机场管理条例》等法律、行政法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_aeaff8dfa986_54 : Rule :=
  ⟨"违反本条例规定，机场管理机构、航空运输企业以及其他驻场单位未履行相关运营、安全环境保护义务的", "依照《中华人民共和国民用航空法》、《民用机场管理条例》等法律、行政法规的规定处理", .refer⟩
theorem rule_aeaff8dfa986_54 (e : Evidence) :
    inspectCase check_aeaff8dfa986_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aeaff8dfa986_54.situation = .yes ∧ e.responseScope check_aeaff8dfa986_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aeaff8dfa986_54.branch e = .yes ∧
    e.record check_aeaff8dfa986_54.branch check_aeaff8dfa986_54.response = .yes :=
  documented_iff check_aeaff8dfa986_54 e
example : tests check_aeaff8dfa986_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十一条（节选）　河道管理范围内已修建的工程，经技术鉴定不符合防洪安全要求的，区县（自治县）水行政主管部门应当报请本级人民政府责令建设单位或者使用单位采取限期改建等补救措施。
明示条件分句·责令事项及前提核对
-/
def check_d67616795869_21 : Rule :=
  ⟨"河道管理范围内已修建的工程，经技术鉴定不符合防洪安全要求的", "区县（自治县）水行政主管部门应当报请本级人民政府责令建设单位或者使用单位采取限期改建等补救措施", .rectify⟩
theorem rule_d67616795869_21 (e : Evidence) :
    inspectCase check_d67616795869_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d67616795869_21.situation = .yes ∧ e.responseScope check_d67616795869_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d67616795869_21.branch e = .yes ∧
    e.record check_d67616795869_21.branch check_d67616795869_21.response = .yes :=
  documented_iff check_d67616795869_21 e
example : tests check_d67616795869_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十七条（节选）　虚报、冒领、贪污、挪用、截留用于科技创新活动的财政性资金的，依照国务院《财政违法行为处罚处分条例》等规定处理。
明示条件分句·处理依据转引核对
-/
def check_5d8cb914bc4c_67 : Rule :=
  ⟨"虚报、冒领、贪污、挪用、截留用于科技创新活动的财政性资金的", "依照国务院《财政违法行为处罚处分条例》等规定处理", .refer⟩
theorem rule_5d8cb914bc4c_67 (e : Evidence) :
    inspectCase check_5d8cb914bc4c_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d8cb914bc4c_67.situation = .yes ∧ e.responseScope check_5d8cb914bc4c_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d8cb914bc4c_67.branch e = .yes ∧
    e.record check_5d8cb914bc4c_67.branch check_5d8cb914bc4c_67.response = .yes :=
  documented_iff check_5d8cb914bc4c_67 e
example : tests check_5d8cb914bc4c_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第五十二条（节选）　违反本条例第三十八条规定，精神障碍患者的监护人怠于履行监护职责的，应当承担相应法律责任；
明示条件分句·追责前提及认定核对
-/
def check_a2c7177e9fd0_52 : Rule :=
  ⟨"违反本条例第三十八条规定，精神障碍患者的监护人怠于履行监护职责的", "应当承担相应法律责任", .liability⟩
theorem rule_a2c7177e9fd0_52 (e : Evidence) :
    inspectCase check_a2c7177e9fd0_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2c7177e9fd0_52.situation = .yes ∧ e.responseScope check_a2c7177e9fd0_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2c7177e9fd0_52.branch e = .yes ∧
    e.record check_a2c7177e9fd0_52.branch check_a2c7177e9fd0_52.response = .yes :=
  documented_iff check_a2c7177e9fd0_52 e
example : tests check_a2c7177e9fd0_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第五十三条（节选）　违反本条例第四十一条规定，精神卫生医疗机构未按照规定报告严重精神障碍患者信息的，由卫生健康部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_a2c7177e9fd0_53 : Rule :=
  ⟨"违反本条例第四十一条规定，精神卫生医疗机构未按照规定报告严重精神障碍患者信息的", "由卫生健康部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a2c7177e9fd0_53 (e : Evidence) :
    inspectCase check_a2c7177e9fd0_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2c7177e9fd0_53.situation = .yes ∧ e.responseScope check_a2c7177e9fd0_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2c7177e9fd0_53.branch e = .yes ∧
    e.record check_a2c7177e9fd0_53.branch check_a2c7177e9fd0_53.response = .yes :=
  documented_iff check_a2c7177e9fd0_53 e
example : tests check_a2c7177e9fd0_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第五十一条（节选）　用人单位违反劳动保障法律、法规或者规章延长劳动者工作时间的，由人力社保行政部门给予警告，责令改正，并可以按照受侵害的劳动者每人一百元以上五百元以下的标准计算，处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_a8a6f7291199_51 : Rule :=
  ⟨"用人单位违反劳动保障法律、法规或者规章延长劳动者工作时间的", "由人力社保行政部门给予警告，责令改正，并可以按照受侵害的劳动者每人一百元以上五百元以下的标准计算，处以罚款", .impose⟩
theorem rule_a8a6f7291199_51 (e : Evidence) :
    inspectCase check_a8a6f7291199_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a8a6f7291199_51.situation = .yes ∧ e.responseScope check_a8a6f7291199_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a8a6f7291199_51.branch e = .yes ∧
    e.record check_a8a6f7291199_51.branch check_a8a6f7291199_51.response = .yes :=
  documented_iff check_a8a6f7291199_51 e
example : tests check_a8a6f7291199_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第四十条（节选）　违反本条例规定，无生产许可证生产蚕种、无冷藏许可证冷藏蚕种、无供应许可证供应蚕种、无调运许可证从事进出市蚕种调运的，没收蚕种及违法所得，并处以违法所得二至五倍的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_bc4b0a915e8e_40 : Rule :=
  ⟨"违反本条例规定，无生产许可证生产蚕种、无冷藏许可证冷藏蚕种、无供应许可证供应蚕种、无调运许可证从事进出市蚕种调运的", "没收蚕种及违法所得，并处以违法所得二至五倍的罚款", .impose⟩
theorem rule_bc4b0a915e8e_40 (e : Evidence) :
    inspectCase check_bc4b0a915e8e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc4b0a915e8e_40.situation = .yes ∧ e.responseScope check_bc4b0a915e8e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc4b0a915e8e_40.branch e = .yes ∧
    e.record check_bc4b0a915e8e_40.branch check_bc4b0a915e8e_40.response = .yes :=
  documented_iff check_bc4b0a915e8e_40 e
example : tests check_bc4b0a915e8e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第九十条（节选）　道路运输和道路运输相关业务经营者及其从业人员信用评价不合格的，责令限期整改；
明示条件分句·责令事项及前提核对
-/
def check_054a00526d21_90 : Rule :=
  ⟨"道路运输和道路运输相关业务经营者及其从业人员信用评价不合格的", "责令限期整改", .rectify⟩
theorem rule_054a00526d21_90 (e : Evidence) :
    inspectCase check_054a00526d21_90 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_054a00526d21_90.situation = .yes ∧ e.responseScope check_054a00526d21_90.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_054a00526d21_90.branch e = .yes ∧
    e.record check_054a00526d21_90.branch check_054a00526d21_90.response = .yes :=
  documented_iff check_054a00526d21_90 e
example : tests check_054a00526d21_90 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十五条（节选）　违反本条例第十九条第一款规定，未按时接受遗体或者未按规定程序接受遗体的，由市卫生健康部门批评教育，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_68808a260b78_45 : Rule :=
  ⟨"违反本条例第十九条第一款规定，未按时接受遗体或者未按规定程序接受遗体的", "由市卫生健康部门批评教育，责令改正", .rectify⟩
theorem rule_68808a260b78_45 (e : Evidence) :
    inspectCase check_68808a260b78_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_68808a260b78_45.situation = .yes ∧ e.responseScope check_68808a260b78_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_68808a260b78_45.branch e = .yes ∧
    e.record check_68808a260b78_45.branch check_68808a260b78_45.response = .yes :=
  documented_iff check_68808a260b78_45 e
example : tests check_68808a260b78_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十七条（节选）　人体器官捐献协调员违反本条例第三十条规定，未按要求履行职责的，由市红十字会批评教育，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_68808a260b78_47 : Rule :=
  ⟨"人体器官捐献协调员违反本条例第三十条规定，未按要求履行职责的", "由市红十字会批评教育，责令改正", .rectify⟩
theorem rule_68808a260b78_47 (e : Evidence) :
    inspectCase check_68808a260b78_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_68808a260b78_47.situation = .yes ∧ e.responseScope check_68808a260b78_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_68808a260b78_47.branch e = .yes ∧
    e.record check_68808a260b78_47.branch check_68808a260b78_47.response = .yes :=
  documented_iff check_68808a260b78_47 e
example : tests check_68808a260b78_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十五条（节选）　违反本条例规定，破坏属于非物质文化遗产组成部分的实物和场所的，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_004e049e1fa0_35 : Rule :=
  ⟨"违反本条例规定，破坏属于非物质文化遗产组成部分的实物和场所的", "依法承担民事责任", .liability⟩
theorem rule_004e049e1fa0_35 (e : Evidence) :
    inspectCase check_004e049e1fa0_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_004e049e1fa0_35.situation = .yes ∧ e.responseScope check_004e049e1fa0_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_004e049e1fa0_35.branch e = .yes ∧
    e.record check_004e049e1fa0_35.branch check_004e049e1fa0_35.response = .yes :=
  documented_iff check_004e049e1fa0_35 e
example : tests check_004e049e1fa0_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第五十九条（节选）　违反本条例规定，国家工作人员不履行法定职责，对查处食品安全违法行为不配合，或者滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员给予警告、记过或者记大过处分；
明示条件分句·处罚条件及认定核对
-/
def check_979be1d2888f_59 : Rule :=
  ⟨"违反本条例规定，国家工作人员不履行法定职责，对查处食品安全违法行为不配合，或者滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员给予警告、记过或者记大过处分", .impose⟩
theorem rule_979be1d2888f_59 (e : Evidence) :
    inspectCase check_979be1d2888f_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_979be1d2888f_59.situation = .yes ∧ e.responseScope check_979be1d2888f_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_979be1d2888f_59.branch e = .yes ∧
    e.record check_979be1d2888f_59.branch check_979be1d2888f_59.response = .yes :=
  documented_iff check_979be1d2888f_59 e
example : tests check_979be1d2888f_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
