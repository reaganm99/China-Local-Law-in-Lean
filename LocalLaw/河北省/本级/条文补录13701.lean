import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第二十四条（节选）　违反本决定规定的行为，《中华人民共和国建筑法》《建设工程质量管理条例》《政府投资条例》及其他有关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_3689c9359565_24 : Rule :=
  ⟨"违反本决定规定的行为，《中华人民共和国建筑法》《建设工程质量管理条例》《政府投资条例》及其他有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_3689c9359565_24 (e : Evidence) :
    inspectCase check_3689c9359565_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3689c9359565_24.situation = .yes ∧ e.responseScope check_3689c9359565_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3689c9359565_24.branch e = .yes ∧
    e.record check_3689c9359565_24.branch check_3689c9359565_24.response = .yes :=
  documented_iff check_3689c9359565_24 e
example : tests check_3689c9359565_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第二十七条（节选）　违反本条例其他规定的，依据相关法律、法规进行处罚。
处理依据转引核对
-/
def check_5c978e7381f0_27 : Rule :=
  ⟨"违反本条例其他规定的", "依据相关法律、法规进行处罚", .refer⟩
theorem rule_5c978e7381f0_27 (e : Evidence) :
    inspectCase check_5c978e7381f0_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c978e7381f0_27.situation = .yes ∧ e.responseScope check_5c978e7381f0_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c978e7381f0_27.branch e = .yes ∧
    e.record check_5c978e7381f0_27.branch check_5c978e7381f0_27.response = .yes :=
  documented_iff check_5c978e7381f0_27 e
example : tests check_5c978e7381f0_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十八条（节选）　违反本条例规定，在企业职工职业技能竞赛工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法依规追究责任。
追责前提及认定核对
-/
def check_a2bb8f6914d8_18 : Rule :=
  ⟨"违反本条例规定，在企业职工职业技能竞赛工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法依规追究责任", .liability⟩
theorem rule_a2bb8f6914d8_18 (e : Evidence) :
    inspectCase check_a2bb8f6914d8_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2bb8f6914d8_18.situation = .yes ∧ e.responseScope check_a2bb8f6914d8_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2bb8f6914d8_18.branch e = .yes ∧
    e.record check_a2bb8f6914d8_18.branch check_a2bb8f6914d8_18.response = .yes :=
  documented_iff check_a2bb8f6914d8_18 e
example : tests check_a2bb8f6914d8_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第三十条（节选）　违反本条例第九条第一款、第二十一条、第二十七条规定的，由乡（镇）人民政府或者县级以上人民政府农业行政主管部门对主要责任人员批评教育，并责令限期改正。
责令事项及前提核对
-/
def check_42084d06dd79_30 : Rule :=
  ⟨"违反本条例第九条第一款、第二十一条、第二十七条规定的", "由乡（镇）人民政府或者县级以上人民政府农业行政主管部门对主要责任人员批评教育，并责令限期改正", .rectify⟩
theorem rule_42084d06dd79_30 (e : Evidence) :
    inspectCase check_42084d06dd79_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42084d06dd79_30.situation = .yes ∧ e.responseScope check_42084d06dd79_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42084d06dd79_30.branch e = .yes ∧
    e.record check_42084d06dd79_30.branch check_42084d06dd79_30.response = .yes :=
  documented_iff check_42084d06dd79_30 e
example : tests check_42084d06dd79_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第四十二条（节选）　农民合作社弄虚作假骗取国家财政补助资金或者其经营管理人员侵占、挪用、私分农民合作社财产以及侵犯其他成员合法权益的，依法追究有关责任人员的法律责任。
追责前提及认定核对
-/
def check_93c79d4d222c_42 : Rule :=
  ⟨"农民合作社弄虚作假骗取国家财政补助资金或者其经营管理人员侵占、挪用、私分农民合作社财产以及侵犯其他成员合法权益的", "依法追究有关责任人员的法律责任", .liability⟩
theorem rule_93c79d4d222c_42 (e : Evidence) :
    inspectCase check_93c79d4d222c_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_93c79d4d222c_42.situation = .yes ∧ e.responseScope check_93c79d4d222c_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_93c79d4d222c_42.branch e = .yes ∧
    e.record check_93c79d4d222c_42.branch check_93c79d4d222c_42.response = .yes :=
  documented_iff check_93c79d4d222c_42 e
example : tests check_93c79d4d222c_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第三十五条（节选）　经营者违反本条例第七条规定的，依照《中华人民共和国商标法》的规定予以处罚。
处理依据转引核对
-/
def check_6cd6b81ec9d7_35 : Rule :=
  ⟨"经营者违反本条例第七条规定的", "依照《中华人民共和国商标法》的规定予以处罚", .refer⟩
theorem rule_6cd6b81ec9d7_35 (e : Evidence) :
    inspectCase check_6cd6b81ec9d7_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6cd6b81ec9d7_35.situation = .yes ∧ e.responseScope check_6cd6b81ec9d7_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6cd6b81ec9d7_35.branch e = .yes ∧
    e.record check_6cd6b81ec9d7_35.branch check_6cd6b81ec9d7_35.response = .yes :=
  documented_iff check_6cd6b81ec9d7_35 e
example : tests check_6cd6b81ec9d7_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第五十一条（节选）　监督检查部门及其工作人员违法行使职权时，给经营者合法财产造成损害的，应依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_6cd6b81ec9d7_51 : Rule :=
  ⟨"监督检查部门及其工作人员违法行使职权时，给经营者合法财产造成损害的", "应依法承担赔偿责任", .compensate⟩
theorem rule_6cd6b81ec9d7_51 (e : Evidence) :
    inspectCase check_6cd6b81ec9d7_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6cd6b81ec9d7_51.situation = .yes ∧ e.responseScope check_6cd6b81ec9d7_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6cd6b81ec9d7_51.branch e = .yes ∧
    e.record check_6cd6b81ec9d7_51.branch check_6cd6b81ec9d7_51.response = .yes :=
  documented_iff check_6cd6b81ec9d7_51 e
example : tests check_6cd6b81ec9d7_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第五十二条（节选）　监督检查不正当竞争行为的国家机关工作人员滥用职权、玩忽职守，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予处分。
追责前提及认定核对
-/
def check_6cd6b81ec9d7_52 : Rule :=
  ⟨"监督检查不正当竞争行为的国家机关工作人员滥用职权、玩忽职守，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6cd6b81ec9d7_52 (e : Evidence) :
    inspectCase check_6cd6b81ec9d7_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6cd6b81ec9d7_52.situation = .yes ∧ e.responseScope check_6cd6b81ec9d7_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6cd6b81ec9d7_52.branch e = .yes ∧
    e.record check_6cd6b81ec9d7_52.branch check_6cd6b81ec9d7_52.response = .yes :=
  documented_iff check_6cd6b81ec9d7_52 e
example : tests check_6cd6b81ec9d7_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第五十八条（节选）　违反本条例规定，以财政性资金投资建设的建筑物，在合理使用寿命内因非公共利益拆除的，由县级以上人民政府有关部门给予直接负责的主管人员和直接责任人员处分；情节严重的，依法追究法律责任。
处分对象及认定核对
-/
def check_7403c2f65118_58 : Rule :=
  ⟨"违反本条例规定，以财政性资金投资建设的建筑物，在合理使用寿命内因非公共利益拆除的", "由县级以上人民政府有关部门给予直接负责的主管人员和直接责任人员处分", .discipline⟩
theorem rule_7403c2f65118_58 (e : Evidence) :
    inspectCase check_7403c2f65118_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7403c2f65118_58.situation = .yes ∧ e.responseScope check_7403c2f65118_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7403c2f65118_58.branch e = .yes ∧
    e.record check_7403c2f65118_58.branch check_7403c2f65118_58.response = .yes :=
  documented_iff check_7403c2f65118_58 e
example : tests check_7403c2f65118_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第六十一条（节选）　对违反本条例规定的违法行为，《中华人民共和国循环经济促进法》等有关法律、行政法规对行政处罚已有规定的，从其规定。
处理依据转引核对
-/
def check_7403c2f65118_61 : Rule :=
  ⟨"对违反本条例规定的违法行为，《中华人民共和国循环经济促进法》等有关法律、行政法规对行政处罚已有规定的", "从其规定", .refer⟩
theorem rule_7403c2f65118_61 (e : Evidence) :
    inspectCase check_7403c2f65118_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7403c2f65118_61.situation = .yes ∧ e.responseScope check_7403c2f65118_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7403c2f65118_61.branch e = .yes ∧
    e.record check_7403c2f65118_61.branch check_7403c2f65118_61.response = .yes :=
  documented_iff check_7403c2f65118_61 e
example : tests check_7403c2f65118_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第二十七条（节选）　违反本条例第十一条第（二）项规定的，由县级以上技术监督部门责令停止违法行为，并可处以三千元至一万元的罚款。
责令事项及前提核对
-/
def check_a64179e8574b_27 : Rule :=
  ⟨"违反本条例第十一条第（二）项规定的", "由县级以上技术监督部门责令停止违法行为，并可处以三千元至一万元的罚款", .rectify⟩
theorem rule_a64179e8574b_27 (e : Evidence) :
    inspectCase check_a64179e8574b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a64179e8574b_27.situation = .yes ∧ e.responseScope check_a64179e8574b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a64179e8574b_27.branch e = .yes ∧
    e.record check_a64179e8574b_27.branch check_a64179e8574b_27.response = .yes :=
  documented_iff check_a64179e8574b_27 e
example : tests check_a64179e8574b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第二十四条（节选）　未取得探矿权、采矿权，勘查开采地热资源的，由县级以上人民政府地质矿产行政主管部门依照矿产资源法律、法规的规定予以行政处罚。
处罚条件及认定核对
-/
def check_a3371e1abf57_24 : Rule :=
  ⟨"未取得探矿权、采矿权，勘查开采地热资源的", "由县级以上人民政府地质矿产行政主管部门依照矿产资源法律、法规的规定予以行政处罚", .impose⟩
theorem rule_a3371e1abf57_24 (e : Evidence) :
    inspectCase check_a3371e1abf57_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3371e1abf57_24.situation = .yes ∧ e.responseScope check_a3371e1abf57_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3371e1abf57_24.branch e = .yes ∧
    e.record check_a3371e1abf57_24.branch check_a3371e1abf57_24.response = .yes :=
  documented_iff check_a3371e1abf57_24 e
example : tests check_a3371e1abf57_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第五十七条（节选）　城市地下管线权属单位不履行维护职责，造成公共利益或者其他单位和个人合法权益损害的，依法承担民事责任；造成危害公共安全严重后果，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_18369956bb4f_57 : Rule :=
  ⟨"城市地下管线权属单位不履行维护职责，造成公共利益或者其他单位和个人合法权益损害的", "依法承担民事责任", .liability⟩
theorem rule_18369956bb4f_57 (e : Evidence) :
    inspectCase check_18369956bb4f_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18369956bb4f_57.situation = .yes ∧ e.responseScope check_18369956bb4f_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18369956bb4f_57.branch e = .yes ∧
    e.record check_18369956bb4f_57.branch check_18369956bb4f_57.response = .yes :=
  documented_iff check_18369956bb4f_57 e
example : tests check_18369956bb4f_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十七条（节选）　违反本条例规定,村民自治章程、村规民约以及村民会议或者村民代表会议的决定，侵害妇女合法权益的，乡（镇）人民政府应当责令改正,受害妇女也可以向当地人民法院申请予以撤销。
责令事项及前提核对
-/
def check_efb3addc320f_47 : Rule :=
  ⟨"违反本条例规定,村民自治章程、村规民约以及村民会议或者村民代表会议的决定，侵害妇女合法权益的", "乡（镇）人民政府应当责令改正,受害妇女也可以向当地人民法院申请予以撤销", .rectify⟩
theorem rule_efb3addc320f_47 (e : Evidence) :
    inspectCase check_efb3addc320f_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_efb3addc320f_47.situation = .yes ∧ e.responseScope check_efb3addc320f_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_efb3addc320f_47.branch e = .yes ∧
    e.record check_efb3addc320f_47.branch check_efb3addc320f_47.response = .yes :=
  documented_iff check_efb3addc320f_47 e
example : tests check_efb3addc320f_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第九十三条（节选）　生产经营单位违反本条例第四十五条、第四十九条、第五十条、第五十一条、第五十二条规定的，责令限期改正，依照有关法律、法规规定处罚。
责令事项及前提核对
-/
def check_16c5d607e5bb_93 : Rule :=
  ⟨"生产经营单位违反本条例第四十五条、第四十九条、第五十条、第五十一条、第五十二条规定的", "责令限期改正，依照有关法律、法规规定处罚", .rectify⟩
theorem rule_16c5d607e5bb_93 (e : Evidence) :
    inspectCase check_16c5d607e5bb_93 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16c5d607e5bb_93.situation = .yes ∧ e.responseScope check_16c5d607e5bb_93.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16c5d607e5bb_93.branch e = .yes ∧
    e.record check_16c5d607e5bb_93.branch check_16c5d607e5bb_93.response = .yes :=
  documented_iff check_16c5d607e5bb_93 e
example : tests check_16c5d607e5bb_93 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第九十八条（节选）　违反本条例规定的行为，法律、行政法规另有规定的，按照其规定予以处罚。
处理依据转引核对
-/
def check_16c5d607e5bb_98 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规另有规定的", "按照其规定予以处罚", .refer⟩
theorem rule_16c5d607e5bb_98 (e : Evidence) :
    inspectCase check_16c5d607e5bb_98 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16c5d607e5bb_98.situation = .yes ∧ e.responseScope check_16c5d607e5bb_98.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16c5d607e5bb_98.branch e = .yes ∧
    e.record check_16c5d607e5bb_98.branch check_16c5d607e5bb_98.response = .yes :=
  documented_iff check_16c5d607e5bb_98 e
example : tests check_16c5d607e5bb_98 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第七十一条（节选）　涉及宗教内容的出版物或者互联网宗教信息服务违反本条例规定的，由有关部门对相关责任单位及人员依法给予处罚。
处罚条件及认定核对
-/
def check_111af4b3a8ea_71 : Rule :=
  ⟨"涉及宗教内容的出版物或者互联网宗教信息服务违反本条例规定的", "由有关部门对相关责任单位及人员依法给予处罚", .impose⟩
theorem rule_111af4b3a8ea_71 (e : Evidence) :
    inspectCase check_111af4b3a8ea_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_111af4b3a8ea_71.situation = .yes ∧ e.responseScope check_111af4b3a8ea_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_111af4b3a8ea_71.branch e = .yes ∧
    e.record check_111af4b3a8ea_71.branch check_111af4b3a8ea_71.response = .yes :=
  documented_iff check_111af4b3a8ea_71 e
example : tests check_111af4b3a8ea_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第六十条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本办法规定送适龄儿童、少年入学接受并完成义务教育的，由当地县级人民政府教育行政部门或者乡镇人民政府给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_f9114d1f9da8_60 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本办法规定送适龄儿童、少年入学接受并完成义务教育的", "由当地县级人民政府教育行政部门或者乡镇人民政府给予批评教育，责令限期改正", .rectify⟩
theorem rule_f9114d1f9da8_60 (e : Evidence) :
    inspectCase check_f9114d1f9da8_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9114d1f9da8_60.situation = .yes ∧ e.responseScope check_f9114d1f9da8_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9114d1f9da8_60.branch e = .yes ∧
    e.record check_f9114d1f9da8_60.branch check_f9114d1f9da8_60.response = .yes :=
  documented_iff check_f9114d1f9da8_60 e
example : tests check_f9114d1f9da8_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四十三条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_ba99343dfed8_43 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_ba99343dfed8_43 (e : Evidence) :
    inspectCase check_ba99343dfed8_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba99343dfed8_43.situation = .yes ∧ e.responseScope check_ba99343dfed8_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba99343dfed8_43.branch e = .yes ∧
    e.record check_ba99343dfed8_43.branch check_ba99343dfed8_43.response = .yes :=
  documented_iff check_ba99343dfed8_43 e
example : tests check_ba99343dfed8_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第二十二条（节选）　父母或者其他监护人拒绝履行抚养义务的，由其所在单位、街道办事处或者乡级人民政府、村（居）民委员会给予批评教育，责令改正；拒不改正的，由其所在单位或者组织在其工资或者其他收入中代扣抚养费；情节恶劣，构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_49adac10ca29_22 : Rule :=
  ⟨"父母或者其他监护人拒绝履行抚养义务的", "由其所在单位、街道办事处或者乡级人民政府、村（居）民委员会给予批评教育，责令改正", .rectify⟩
theorem rule_49adac10ca29_22 (e : Evidence) :
    inspectCase check_49adac10ca29_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_49adac10ca29_22.situation = .yes ∧ e.responseScope check_49adac10ca29_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_49adac10ca29_22.branch e = .yes ∧
    e.record check_49adac10ca29_22.branch check_49adac10ca29_22.response = .yes :=
  documented_iff check_49adac10ca29_22 e
example : tests check_49adac10ca29_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第五十九条（节选）　违反本办法规定的，依照《中华人民共和国水法》等法律、行政法规的规定给予处罚。
处理依据转引核对
-/
def check_68cbbe0d7045_59 : Rule :=
  ⟨"违反本办法规定的", "依照《中华人民共和国水法》等法律、行政法规的规定给予处罚", .refer⟩
theorem rule_68cbbe0d7045_59 (e : Evidence) :
    inspectCase check_68cbbe0d7045_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_68cbbe0d7045_59.situation = .yes ∧ e.responseScope check_68cbbe0d7045_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_68cbbe0d7045_59.branch e = .yes ∧
    e.record check_68cbbe0d7045_59.branch check_68cbbe0d7045_59.response = .yes :=
  documented_iff check_68cbbe0d7045_59 e
example : tests check_68cbbe0d7045_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第四十六条（节选）　违反本办法第二十一条规定的，责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五万元以下的罚款。
责令事项及前提核对
-/
def check_b1dc87ef592f_46 : Rule :=
  ⟨"违反本办法第二十一条规定的", "责令停止违法行为，排除阻碍或者采取其他补救措施，可以处五万元以下的罚款", .rectify⟩
theorem rule_b1dc87ef592f_46 (e : Evidence) :
    inspectCase check_b1dc87ef592f_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1dc87ef592f_46.situation = .yes ∧ e.responseScope check_b1dc87ef592f_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1dc87ef592f_46.branch e = .yes ∧
    e.record check_b1dc87ef592f_46.branch check_b1dc87ef592f_46.response = .yes :=
  documented_iff check_b1dc87ef592f_46 e
example : tests check_b1dc87ef592f_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第五十三条（节选）　违反本条例第四条第一款、第六条、第二十四条第三款、第二十六条、第三十五条、第四十一条第一款、第四十二条、第四十三条、第四十四条规定的，依照《中华人民共和国建筑法》和《建设工程质量管理条例》有关规定给予处罚。
处理依据转引核对
-/
def check_71241f330ea1_53 : Rule :=
  ⟨"违反本条例第四条第一款、第六条、第二十四条第三款、第二十六条、第三十五条、第四十一条第一款、第四十二条、第四十三条、第四十四条规定的", "依照《中华人民共和国建筑法》和《建设工程质量管理条例》有关规定给予处罚", .refer⟩
theorem rule_71241f330ea1_53 (e : Evidence) :
    inspectCase check_71241f330ea1_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_71241f330ea1_53.situation = .yes ∧ e.responseScope check_71241f330ea1_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_71241f330ea1_53.branch e = .yes ∧
    e.record check_71241f330ea1_53.branch check_71241f330ea1_53.response = .yes :=
  documented_iff check_71241f330ea1_53 e
example : tests check_71241f330ea1_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六十条（节选）　违反本条例第三十三条、第三十四条、第三十六条规定，由建设行政主管部门或者其他有关部门依法进行处罚。
处罚条件及认定核对
-/
def check_71241f330ea1_60 : Rule :=
  ⟨"违反本条例第三十三条、第三十四条、第三十六条规定", "由建设行政主管部门或者其他有关部门依法进行处罚", .impose⟩
theorem rule_71241f330ea1_60 (e : Evidence) :
    inspectCase check_71241f330ea1_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_71241f330ea1_60.situation = .yes ∧ e.responseScope check_71241f330ea1_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_71241f330ea1_60.branch e = .yes ∧
    e.record check_71241f330ea1_60.branch check_71241f330ea1_60.response = .yes :=
  documented_iff check_71241f330ea1_60 e
example : tests check_71241f330ea1_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第五十一条（节选）　违反本条例规定，经营燃气管网、热力管网的企业不准许符合入网技术标准的燃气和热力入网，造成燃气、热力生产企业经济损失的，依照《中华人民共和国可再生能源法》有关规定进行处罚。
处理依据转引核对
-/
def check_d5f07b27a876_51 : Rule :=
  ⟨"违反本条例规定，经营燃气管网、热力管网的企业不准许符合入网技术标准的燃气和热力入网，造成燃气、热力生产企业经济损失的", "依照《中华人民共和国可再生能源法》有关规定进行处罚", .refer⟩
theorem rule_d5f07b27a876_51 (e : Evidence) :
    inspectCase check_d5f07b27a876_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5f07b27a876_51.situation = .yes ∧ e.responseScope check_d5f07b27a876_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5f07b27a876_51.branch e = .yes ∧
    e.record check_d5f07b27a876_51.branch check_d5f07b27a876_51.response = .yes :=
  documented_iff check_d5f07b27a876_51 e
example : tests check_d5f07b27a876_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十二条（节选）　违反本条例第九条第一款、第二十八条规定的，由新闻出版行政部门依照国家有关规定予以处罚。
处罚条件及认定核对
-/
def check_8a75f6250797_32 : Rule :=
  ⟨"违反本条例第九条第一款、第二十八条规定的", "由新闻出版行政部门依照国家有关规定予以处罚", .impose⟩
theorem rule_8a75f6250797_32 (e : Evidence) :
    inspectCase check_8a75f6250797_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a75f6250797_32.situation = .yes ∧ e.responseScope check_8a75f6250797_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a75f6250797_32.branch e = .yes ∧
    e.record check_8a75f6250797_32.branch check_8a75f6250797_32.response = .yes :=
  documented_iff check_8a75f6250797_32 e
example : tests check_8a75f6250797_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十二条（节选）　在村镇规划区内，未按规划实施审批程序批准或者违反规划进行建设，严重影响村镇规划的，由县级人民政府建设行政主管部门或者乡级人民政府责令停止建设，限期拆除或者没收违法建筑物、构筑物和其他设施；影响村镇规划，尚可采取改正措施的，由县级人民政府建设行政主管部门或者乡级人民政府责令限期改正，处以相当于建筑物、构筑物和其他设施工程造价总额百分之一至百分之五的罚款。
责令事项及前提核对
-/
def check_b963c3a0416f_42 : Rule :=
  ⟨"在村镇规划区内，未按规划实施审批程序批准或者违反规划进行建设，严重影响村镇规划的", "由县级人民政府建设行政主管部门或者乡级人民政府责令停止建设，限期拆除或者没收违法建筑物、构筑物和其他设施", .rectify⟩
theorem rule_b963c3a0416f_42 (e : Evidence) :
    inspectCase check_b963c3a0416f_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b963c3a0416f_42.situation = .yes ∧ e.responseScope check_b963c3a0416f_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b963c3a0416f_42.branch e = .yes ∧
    e.record check_b963c3a0416f_42.branch check_b963c3a0416f_42.response = .yes :=
  documented_iff check_b963c3a0416f_42 e
example : tests check_b963c3a0416f_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十六条（节选）　违反本条例第二十七条、第三十九条规定的，由有关部门按照国家和本省有关规定予以处罚。
处罚条件及认定核对
-/
def check_b963c3a0416f_46 : Rule :=
  ⟨"违反本条例第二十七条、第三十九条规定的", "由有关部门按照国家和本省有关规定予以处罚", .impose⟩
theorem rule_b963c3a0416f_46 (e : Evidence) :
    inspectCase check_b963c3a0416f_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b963c3a0416f_46.situation = .yes ∧ e.responseScope check_b963c3a0416f_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b963c3a0416f_46.branch e = .yes ∧
    e.record check_b963c3a0416f_46.branch check_b963c3a0416f_46.response = .yes :=
  documented_iff check_b963c3a0416f_46 e
example : tests check_b963c3a0416f_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四十二条（节选）　违反本条例第十九条第二款、第二十二条第二款规定的，由县级人民政府农业行政主管部门对责任人员处以担保、抵押总额百分之十的罚款；造成的损失由责任人员赔偿。
处罚条件及认定核对
-/
def check_59bcded3f42a_42 : Rule :=
  ⟨"违反本条例第十九条第二款、第二十二条第二款规定的", "由县级人民政府农业行政主管部门对责任人员处以担保、抵押总额百分之十的罚款", .impose⟩
theorem rule_59bcded3f42a_42 (e : Evidence) :
    inspectCase check_59bcded3f42a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59bcded3f42a_42.situation = .yes ∧ e.responseScope check_59bcded3f42a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59bcded3f42a_42.branch e = .yes ∧
    e.record check_59bcded3f42a_42.branch check_59bcded3f42a_42.response = .yes :=
  documented_iff check_59bcded3f42a_42 e
example : tests check_59bcded3f42a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第五十二条（节选）　依照本条例规定，给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款。
处罚条件及认定核对
-/
def check_b8f215997880_52 : Rule :=
  ⟨"依照本条例规定，给予单位罚款处罚的", "对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下罚款", .impose⟩
theorem rule_b8f215997880_52 (e : Evidence) :
    inspectCase check_b8f215997880_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b8f215997880_52.situation = .yes ∧ e.responseScope check_b8f215997880_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b8f215997880_52.branch e = .yes ∧
    e.record check_b8f215997880_52.branch check_b8f215997880_52.response = .yes :=
  documented_iff check_b8f215997880_52 e
example : tests check_b8f215997880_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第三十八条（节选）　违反本条例第十三条第二款规定，任何改变调度运用计划的，责令其纠正违法行为，采取补救措施；对直接负责的主管人员和其他直接责任人员给予处分。
责令事项及前提核对
-/
def check_7c2b09fcee1e_38 : Rule :=
  ⟨"违反本条例第十三条第二款规定，任何改变调度运用计划的", "责令其纠正违法行为，采取补救措施", .rectify⟩
theorem rule_7c2b09fcee1e_38 (e : Evidence) :
    inspectCase check_7c2b09fcee1e_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c2b09fcee1e_38.situation = .yes ∧ e.responseScope check_7c2b09fcee1e_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c2b09fcee1e_38.branch e = .yes ∧
    e.record check_7c2b09fcee1e_38.branch check_7c2b09fcee1e_38.response = .yes :=
  documented_iff check_7c2b09fcee1e_38 e
example : tests check_7c2b09fcee1e_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第四十二条（节选）　违反本条例第十九条、第二十条规定，未报送有关文件和施工安排，或者未按批准的设计施工的，责令其纠正违法行为。
责令事项及前提核对
-/
def check_7c2b09fcee1e_42 : Rule :=
  ⟨"违反本条例第十九条、第二十条规定，未报送有关文件和施工安排，或者未按批准的设计施工的", "责令其纠正违法行为", .rectify⟩
theorem rule_7c2b09fcee1e_42 (e : Evidence) :
    inspectCase check_7c2b09fcee1e_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c2b09fcee1e_42.situation = .yes ∧ e.responseScope check_7c2b09fcee1e_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c2b09fcee1e_42.branch e = .yes ∧
    e.record check_7c2b09fcee1e_42.branch check_7c2b09fcee1e_42.response = .yes :=
  documented_iff check_7c2b09fcee1e_42 e
example : tests check_7c2b09fcee1e_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第四十六条（节选）　违反本条例第二十九条规定的，责令其停止违法行为；对水利工程造成损害的，并应当采取补救措施，赔偿损失。
责令事项及前提核对
-/
def check_7c2b09fcee1e_46 : Rule :=
  ⟨"违反本条例第二十九条规定的", "责令其停止违法行为", .rectify⟩
theorem rule_7c2b09fcee1e_46 (e : Evidence) :
    inspectCase check_7c2b09fcee1e_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c2b09fcee1e_46.situation = .yes ∧ e.responseScope check_7c2b09fcee1e_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c2b09fcee1e_46.branch e = .yes ∧
    e.record check_7c2b09fcee1e_46.branch check_7c2b09fcee1e_46.response = .yes :=
  documented_iff check_7c2b09fcee1e_46 e
example : tests check_7c2b09fcee1e_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第四十七条（节选）　在水利工程管理范围内从事生产经营活动的单位或者个人，违反本条例第三十五条的规定，造成水利工程设施损坏、危害防洪除涝功能正常发挥和水体质量的，责令其纠正违法行为，采取补救措施，赔偿损失。
责令事项及前提核对
-/
def check_7c2b09fcee1e_47 : Rule :=
  ⟨"在水利工程管理范围内从事生产经营活动的单位或者个人，违反本条例第三十五条的规定，造成水利工程设施损坏、危害防洪除涝功能正常发挥和水体质量的", "责令其纠正违法行为，采取补救措施，赔偿损失", .rectify⟩
theorem rule_7c2b09fcee1e_47 (e : Evidence) :
    inspectCase check_7c2b09fcee1e_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c2b09fcee1e_47.situation = .yes ∧ e.responseScope check_7c2b09fcee1e_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c2b09fcee1e_47.branch e = .yes ∧
    e.record check_7c2b09fcee1e_47.branch check_7c2b09fcee1e_47.response = .yes :=
  documented_iff check_7c2b09fcee1e_47 e
example : tests check_7c2b09fcee1e_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第三十二条（节选）　违反本条例第十七条规定的，由县级以上人民政府水行政主管部门或者经授权的水文机构给予批评教育，责令改正；情节严重的，由其所在单位或者上级主管部门对主要责任人员给予行政处分。
责令事项及前提核对
-/
def check_27b0267123e0_32 : Rule :=
  ⟨"违反本条例第十七条规定的", "由县级以上人民政府水行政主管部门或者经授权的水文机构给予批评教育，责令改正", .rectify⟩
theorem rule_27b0267123e0_32 (e : Evidence) :
    inspectCase check_27b0267123e0_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27b0267123e0_32.situation = .yes ∧ e.responseScope check_27b0267123e0_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27b0267123e0_32.branch e = .yes ∧
    e.record check_27b0267123e0_32.branch check_27b0267123e0_32.response = .yes :=
  documented_iff check_27b0267123e0_32 e
example : tests check_27b0267123e0_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第五十六条（节选）　违反本条例规定的其他行为，依据有关法律法规的规定处罚。
处理依据转引核对
-/
def check_35e914854612_56 : Rule :=
  ⟨"违反本条例规定的其他行为", "依据有关法律法规的规定处罚", .refer⟩
theorem rule_35e914854612_56 (e : Evidence) :
    inspectCase check_35e914854612_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35e914854612_56.situation = .yes ∧ e.responseScope check_35e914854612_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35e914854612_56.branch e = .yes ∧
    e.record check_35e914854612_56.branch check_35e914854612_56.response = .yes :=
  documented_iff check_35e914854612_56 e
example : tests check_35e914854612_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第四十三条（节选）　法律援助人员因依法履行职责遭受不实举报、诬告陷害、侮辱诽谤，致使名誉受到损害的，依法追究相关单位或者个人的责任。
追责前提及认定核对
-/
def check_78fa0e06bc4f_43 : Rule :=
  ⟨"法律援助人员因依法履行职责遭受不实举报、诬告陷害、侮辱诽谤，致使名誉受到损害的", "依法追究相关单位或者个人的责任", .liability⟩
theorem rule_78fa0e06bc4f_43 (e : Evidence) :
    inspectCase check_78fa0e06bc4f_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78fa0e06bc4f_43.situation = .yes ∧ e.responseScope check_78fa0e06bc4f_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78fa0e06bc4f_43.branch e = .yes ∧
    e.record check_78fa0e06bc4f_43.branch check_78fa0e06bc4f_43.response = .yes :=
  documented_iff check_78fa0e06bc4f_43 e
example : tests check_78fa0e06bc4f_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第五十二条（节选）　违反本条例规定，未取得测绘执业资格，擅自从事测绘活动的，责令停止违法行为，没收违法所得和测绘成果，对其所在单位可以处违法所得二倍以下的罚款；情节严重的，并处没收测绘工具；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_cd176c1254da_52 : Rule :=
  ⟨"违反本条例规定，未取得测绘执业资格，擅自从事测绘活动的", "责令停止违法行为，没收违法所得和测绘成果，对其所在单位可以处违法所得二倍以下的罚款", .rectify⟩
theorem rule_cd176c1254da_52 (e : Evidence) :
    inspectCase check_cd176c1254da_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd176c1254da_52.situation = .yes ∧ e.responseScope check_cd176c1254da_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd176c1254da_52.branch e = .yes ∧
    e.record check_cd176c1254da_52.branch check_cd176c1254da_52.response = .yes :=
  documented_iff check_cd176c1254da_52 e
example : tests check_cd176c1254da_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六十九条（节选）　经营者违反本条例规定受到行政处罚的，作出行政处罚决定的行政机关应当同时将行政处罚信息记入经营者信用档案，并向社会公布。
处罚条件及认定核对
-/
def check_e832468b6ebf_69 : Rule :=
  ⟨"经营者违反本条例规定受到行政处罚的", "作出行政处罚决定的行政机关应当同时将行政处罚信息记入经营者信用档案，并向社会公布", .impose⟩
theorem rule_e832468b6ebf_69 (e : Evidence) :
    inspectCase check_e832468b6ebf_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e832468b6ebf_69.situation = .yes ∧ e.responseScope check_e832468b6ebf_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e832468b6ebf_69.branch e = .yes ∧
    e.record check_e832468b6ebf_69.branch check_e832468b6ebf_69.response = .yes :=
  documented_iff check_e832468b6ebf_69 e
example : tests check_e832468b6ebf_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第八十二条（节选）　违反本条例规定的行为，法律、行政法规另有规定的，按照其规定予以处罚。
处理依据转引核对
-/
def check_7f6d626aee9b_82 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规另有规定的", "按照其规定予以处罚", .refer⟩
theorem rule_7f6d626aee9b_82 (e : Evidence) :
    inspectCase check_7f6d626aee9b_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f6d626aee9b_82.situation = .yes ∧ e.responseScope check_7f6d626aee9b_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f6d626aee9b_82.branch e = .yes ∧
    e.record check_7f6d626aee9b_82.branch check_7f6d626aee9b_82.response = .yes :=
  documented_iff check_7f6d626aee9b_82 e
example : tests check_7f6d626aee9b_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第五十六条（节选）　造成重大经济损失的，责令予以赔偿。
责令事项及前提核对
-/
def check_02a90266dee8_56 : Rule :=
  ⟨"造成重大经济损失的", "责令予以赔偿", .rectify⟩
theorem rule_02a90266dee8_56 (e : Evidence) :
    inspectCase check_02a90266dee8_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02a90266dee8_56.situation = .yes ∧ e.responseScope check_02a90266dee8_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02a90266dee8_56.branch e = .yes ∧
    e.record check_02a90266dee8_56.branch check_02a90266dee8_56.response = .yes :=
  documented_iff check_02a90266dee8_56 e
example : tests check_02a90266dee8_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第五十二条（节选）　违反本条例规定，在港口从事船舶修造、拆解、打捞等作业活动的单位未按照规定配备污染防治设施、设备和器材的，由海事管理机构依照《中华人民共和国生态环境法典》有关规定予以处罚。
处罚条件及认定核对
-/
def check_abfd3a490c9c_52 : Rule :=
  ⟨"违反本条例规定，在港口从事船舶修造、拆解、打捞等作业活动的单位未按照规定配备污染防治设施、设备和器材的", "由海事管理机构依照《中华人民共和国生态环境法典》有关规定予以处罚", .impose⟩
theorem rule_abfd3a490c9c_52 (e : Evidence) :
    inspectCase check_abfd3a490c9c_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abfd3a490c9c_52.situation = .yes ∧ e.responseScope check_abfd3a490c9c_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abfd3a490c9c_52.branch e = .yes ∧
    e.record check_abfd3a490c9c_52.branch check_abfd3a490c9c_52.response = .yes :=
  documented_iff check_abfd3a490c9c_52 e
example : tests check_abfd3a490c9c_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第五十三条（节选）　违反本条例规定，以侵占、损毁或者擅自移动、改变等方式干扰、破坏湿地监测设施、设备或者指使干扰、破坏湿地监测设施、设备的，由县级人民政府林业草原等有关部门按照《中华人民共和国生态环境法典》等法律、行政法规的规定处罚。
处罚条件及认定核对
-/
def check_a1e3bca57542_53 : Rule :=
  ⟨"违反本条例规定，以侵占、损毁或者擅自移动、改变等方式干扰、破坏湿地监测设施、设备或者指使干扰、破坏湿地监测设施、设备的", "由县级人民政府林业草原等有关部门按照《中华人民共和国生态环境法典》等法律、行政法规的规定处罚", .impose⟩
theorem rule_a1e3bca57542_53 (e : Evidence) :
    inspectCase check_a1e3bca57542_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1e3bca57542_53.situation = .yes ∧ e.responseScope check_a1e3bca57542_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1e3bca57542_53.branch e = .yes ∧
    e.record check_a1e3bca57542_53.branch check_a1e3bca57542_53.response = .yes :=
  documented_iff check_a1e3bca57542_53 e
example : tests check_a1e3bca57542_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第六十一条（节选）　知识产权权利人未遵守诚实信用原则，滥用知识产权损害社会公共利益或者他人合法权益的，依照有关法律法规处罚；恶意提起知识产权诉讼的，依法承担赔偿责任。
处理依据转引核对
-/
def check_e6bc2931737d_61 : Rule :=
  ⟨"知识产权权利人未遵守诚实信用原则，滥用知识产权损害社会公共利益或者他人合法权益的", "依照有关法律法规处罚", .refer⟩
theorem rule_e6bc2931737d_61 (e : Evidence) :
    inspectCase check_e6bc2931737d_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e6bc2931737d_61.situation = .yes ∧ e.responseScope check_e6bc2931737d_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e6bc2931737d_61.branch e = .yes ∧
    e.record check_e6bc2931737d_61.branch check_e6bc2931737d_61.response = .yes :=
  documented_iff check_e6bc2931737d_61 e
example : tests check_e6bc2931737d_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第三十七条（节选）　违反本条例第十九条、第二十五条规定收取培训费用的，由县级以上人民政府价格行政主管部门依照法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_1b439d67e303_37 : Rule :=
  ⟨"违反本条例第十九条、第二十五条规定收取培训费用的", "由县级以上人民政府价格行政主管部门依照法律、法规的规定予以处罚", .impose⟩
theorem rule_1b439d67e303_37 (e : Evidence) :
    inspectCase check_1b439d67e303_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b439d67e303_37.situation = .yes ∧ e.responseScope check_1b439d67e303_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b439d67e303_37.branch e = .yes ∧
    e.record check_1b439d67e303_37.branch check_1b439d67e303_37.response = .yes :=
  documented_iff check_1b439d67e303_37 e
example : tests check_1b439d67e303_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第六十条（节选）　违反本条例规定，未经县级以上人民政府林业主管部门审核同意，擅自改变林地用途的，由县级以上人民政府林业主管部门责令限期恢复原状，并处非法改变用途林地每平方米十元至三十元的罚款。
责令事项及前提核对
-/
def check_9227b2ae6c0c_60 : Rule :=
  ⟨"违反本条例规定，未经县级以上人民政府林业主管部门审核同意，擅自改变林地用途的", "由县级以上人民政府林业主管部门责令限期恢复原状，并处非法改变用途林地每平方米十元至三十元的罚款", .rectify⟩
theorem rule_9227b2ae6c0c_60 (e : Evidence) :
    inspectCase check_9227b2ae6c0c_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9227b2ae6c0c_60.situation = .yes ∧ e.responseScope check_9227b2ae6c0c_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9227b2ae6c0c_60.branch e = .yes ∧
    e.record check_9227b2ae6c0c_60.branch check_9227b2ae6c0c_60.response = .yes :=
  documented_iff check_9227b2ae6c0c_60 e
example : tests check_9227b2ae6c0c_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第六十四条（节选）　违反本条例规定，城市建设工程项目附属绿化工程未能在规定期限内完工的，由城市绿化行政主管部门责令限期完成，并处未完成绿化建设面积应投资额两倍的罚款。
责令事项及前提核对
-/
def check_9227b2ae6c0c_64 : Rule :=
  ⟨"违反本条例规定，城市建设工程项目附属绿化工程未能在规定期限内完工的", "由城市绿化行政主管部门责令限期完成，并处未完成绿化建设面积应投资额两倍的罚款", .rectify⟩
theorem rule_9227b2ae6c0c_64 (e : Evidence) :
    inspectCase check_9227b2ae6c0c_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9227b2ae6c0c_64.situation = .yes ∧ e.responseScope check_9227b2ae6c0c_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9227b2ae6c0c_64.branch e = .yes ∧
    e.record check_9227b2ae6c0c_64.branch check_9227b2ae6c0c_64.response = .yes :=
  documented_iff check_9227b2ae6c0c_64 e
example : tests check_9227b2ae6c0c_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十八条（节选）　错案和执法过错责任人的行为构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_cf68aa3299a4_18 : Rule :=
  ⟨"错案和执法过错责任人的行为构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cf68aa3299a4_18 (e : Evidence) :
    inspectCase check_cf68aa3299a4_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf68aa3299a4_18.situation = .yes ∧ e.responseScope check_cf68aa3299a4_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf68aa3299a4_18.branch e = .yes ∧
    e.record check_cf68aa3299a4_18.branch check_cf68aa3299a4_18.response = .yes :=
  documented_iff check_cf68aa3299a4_18 e
example : tests check_cf68aa3299a4_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第六十三条（节选）　将不符合规定条件的长城点段辟为参观游览区，或者辟为参观游览区未按照规定备案，或者在参观游览区内设置的服务项目不符合长城保护总体规划要求的，依照《长城保护条例》的规定予以处置处罚。
处理依据转引核对
-/
def check_ef59704e481b_63 : Rule :=
  ⟨"将不符合规定条件的长城点段辟为参观游览区，或者辟为参观游览区未按照规定备案，或者在参观游览区内设置的服务项目不符合长城保护总体规划要求的", "依照《长城保护条例》的规定予以处置处罚", .refer⟩
theorem rule_ef59704e481b_63 (e : Evidence) :
    inspectCase check_ef59704e481b_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef59704e481b_63.situation = .yes ∧ e.responseScope check_ef59704e481b_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef59704e481b_63.branch e = .yes ∧
    e.record check_ef59704e481b_63.branch check_ef59704e481b_63.response = .yes :=
  documented_iff check_ef59704e481b_63 e
example : tests check_ef59704e481b_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第六十条（节选）　学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责，或者虐待、歧视相关未成年人的，由教育行政等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_b7359f663cf3_60 : Rule :=
  ⟨"学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责，或者虐待、歧视相关未成年人的", "由教育行政等部门责令改正，通报批评", .rectify⟩
theorem rule_b7359f663cf3_60 (e : Evidence) :
    inspectCase check_b7359f663cf3_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7359f663cf3_60.situation = .yes ∧ e.responseScope check_b7359f663cf3_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7359f663cf3_60.branch e = .yes ∧
    e.record check_b7359f663cf3_60.branch check_b7359f663cf3_60.response = .yes :=
  documented_iff check_b7359f663cf3_60 e
example : tests check_b7359f663cf3_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第三十九条（节选）　违反本条例规定，在风景名胜区内采伐、毁坏古树名木，排放、倾倒污染环境的废水、废气和废渣的，按照有关法律、行政法规的规定予以处罚。
处理依据转引核对
-/
def check_f177ee929501_39 : Rule :=
  ⟨"违反本条例规定，在风景名胜区内采伐、毁坏古树名木，排放、倾倒污染环境的废水、废气和废渣的", "按照有关法律、行政法规的规定予以处罚", .refer⟩
theorem rule_f177ee929501_39 (e : Evidence) :
    inspectCase check_f177ee929501_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f177ee929501_39.situation = .yes ∧ e.responseScope check_f177ee929501_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f177ee929501_39.branch e = .yes ∧
    e.record check_f177ee929501_39.branch check_f177ee929501_39.response = .yes :=
  documented_iff check_f177ee929501_39 e
example : tests check_f177ee929501_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第八十四条（节选）　违反本条例规定，未依法进行环境影响评价的建设项目，擅自开工建设的，依照《中华人民共和国环境影响评价法》的规定处罚。
处理依据转引核对
-/
def check_907bf1a50a3d_84 : Rule :=
  ⟨"违反本条例规定，未依法进行环境影响评价的建设项目，擅自开工建设的", "依照《中华人民共和国环境影响评价法》的规定处罚", .refer⟩
theorem rule_907bf1a50a3d_84 (e : Evidence) :
    inspectCase check_907bf1a50a3d_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_907bf1a50a3d_84.situation = .yes ∧ e.responseScope check_907bf1a50a3d_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_907bf1a50a3d_84.branch e = .yes ∧
    e.record check_907bf1a50a3d_84.branch check_907bf1a50a3d_84.response = .yes :=
  documented_iff check_907bf1a50a3d_84 e
example : tests check_907bf1a50a3d_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第五十七条（节选）　违反本条例规定，在地下水禁止开采区开凿取水井取水的，由县级以上人民政府水行政主管部门依照《中华人民共和国水法》等法律、行政法规的规定处罚。
处罚条件及认定核对
-/
def check_98953e5f8e97_57 : Rule :=
  ⟨"违反本条例规定，在地下水禁止开采区开凿取水井取水的", "由县级以上人民政府水行政主管部门依照《中华人民共和国水法》等法律、行政法规的规定处罚", .impose⟩
theorem rule_98953e5f8e97_57 (e : Evidence) :
    inspectCase check_98953e5f8e97_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98953e5f8e97_57.situation = .yes ∧ e.responseScope check_98953e5f8e97_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98953e5f8e97_57.branch e = .yes ∧
    e.record check_98953e5f8e97_57.branch check_98953e5f8e97_57.response = .yes :=
  documented_iff check_98953e5f8e97_57 e
example : tests check_98953e5f8e97_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第五十八条（节选）　违反本条例规定，擅自改变土地用途的，由县级以上人民政府有关部门依照《中华人民共和国土地管理法》等有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_98953e5f8e97_58 : Rule :=
  ⟨"违反本条例规定，擅自改变土地用途的", "由县级以上人民政府有关部门依照《中华人民共和国土地管理法》等有关法律法规予以处罚", .impose⟩
theorem rule_98953e5f8e97_58 (e : Evidence) :
    inspectCase check_98953e5f8e97_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98953e5f8e97_58.situation = .yes ∧ e.responseScope check_98953e5f8e97_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98953e5f8e97_58.branch e = .yes ∧
    e.record check_98953e5f8e97_58.branch check_98953e5f8e97_58.response = .yes :=
  documented_iff check_98953e5f8e97_58 e
example : tests check_98953e5f8e97_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第六十三条（节选）　违反本条例规定，违法违规排放污水、随意倾倒、抛撒、填埋、堆放、弃置、焚烧固体废物的，由县级以上人民政府有关部门依照《中华人民共和国生态环境法典》等有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_98953e5f8e97_63 : Rule :=
  ⟨"违反本条例规定，违法违规排放污水、随意倾倒、抛撒、填埋、堆放、弃置、焚烧固体废物的", "由县级以上人民政府有关部门依照《中华人民共和国生态环境法典》等有关法律法规予以处罚", .impose⟩
theorem rule_98953e5f8e97_63 (e : Evidence) :
    inspectCase check_98953e5f8e97_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98953e5f8e97_63.situation = .yes ∧ e.responseScope check_98953e5f8e97_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98953e5f8e97_63.branch e = .yes ∧
    e.record check_98953e5f8e97_63.branch check_98953e5f8e97_63.response = .yes :=
  documented_iff check_98953e5f8e97_63 e
example : tests check_98953e5f8e97_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第六十五条（节选）　违反本条例规定，排放污染物超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标的，由县级以上人民政府生态环境主管部门依照《中华人民共和国生态环境法典》等有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_98953e5f8e97_65 : Rule :=
  ⟨"违反本条例规定，排放污染物超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标的", "由县级以上人民政府生态环境主管部门依照《中华人民共和国生态环境法典》等有关法律法规予以处罚", .impose⟩
theorem rule_98953e5f8e97_65 (e : Evidence) :
    inspectCase check_98953e5f8e97_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98953e5f8e97_65.situation = .yes ∧ e.responseScope check_98953e5f8e97_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98953e5f8e97_65.branch e = .yes ∧
    e.record check_98953e5f8e97_65.branch check_98953e5f8e97_65.response = .yes :=
  documented_iff check_98953e5f8e97_65 e
example : tests check_98953e5f8e97_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
