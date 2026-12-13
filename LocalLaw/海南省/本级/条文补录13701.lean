import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第四十四条（节选）　违反本条例规定的行为，按照《中华人民共和国国家公园法》等有关法律法规的规定处罚。
处理依据转引核对
-/
def check_498efbd5e64d_44 : Rule :=
  ⟨"违反本条例规定的行为", "按照《中华人民共和国国家公园法》等有关法律法规的规定处罚", .refer⟩
theorem rule_498efbd5e64d_44 (e : Evidence) :
    inspectCase check_498efbd5e64d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_498efbd5e64d_44.situation = .yes ∧ e.responseScope check_498efbd5e64d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_498efbd5e64d_44.branch e = .yes ∧
    e.record check_498efbd5e64d_44.branch check_498efbd5e64d_44.response = .yes :=
  documented_iff check_498efbd5e64d_44 e
example : tests check_498efbd5e64d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十九条（节选）　从事产品质量监督检查的工作人员滥用职权、玩忽职守、徇私舞弊、包庇质量违法行为的，由其主管机关给予处分；因监督检查部门及其工作人员的行政违法行为给当事人造成经济损失的，应当由作出行政行为的机构先行赔偿，再视情节向直接责任人追偿。
处分对象及认定核对
-/
def check_817c99c75cae_29 : Rule :=
  ⟨"从事产品质量监督检查的工作人员滥用职权、玩忽职守、徇私舞弊、包庇质量违法行为的", "由其主管机关给予处分", .discipline⟩
theorem rule_817c99c75cae_29 (e : Evidence) :
    inspectCase check_817c99c75cae_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_817c99c75cae_29.situation = .yes ∧ e.responseScope check_817c99c75cae_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_817c99c75cae_29.branch e = .yes ∧
    e.record check_817c99c75cae_29.branch check_817c99c75cae_29.response = .yes :=
  documented_iff check_817c99c75cae_29 e
example : tests check_817c99c75cae_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第三十条（节选）　对违反本条例规定的违法行为，情节严重，构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_817c99c75cae_30 : Rule :=
  ⟨"对违反本条例规定的违法行为，情节严重，构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_817c99c75cae_30 (e : Evidence) :
    inspectCase check_817c99c75cae_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_817c99c75cae_30.situation = .yes ∧ e.responseScope check_817c99c75cae_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_817c99c75cae_30.branch e = .yes ∧
    e.record check_817c99c75cae_30.branch check_817c99c75cae_30.response = .yes :=
  documented_iff check_817c99c75cae_30 e
example : tests check_817c99c75cae_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第五十三条（节选）　违反本条例的行为，本条例未设定处罚，而相关法律法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_0fd56186d8c8_53 : Rule :=
  ⟨"违反本条例的行为，本条例未设定处罚，而相关法律法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_0fd56186d8c8_53 (e : Evidence) :
    inspectCase check_0fd56186d8c8_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fd56186d8c8_53.situation = .yes ∧ e.responseScope check_0fd56186d8c8_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fd56186d8c8_53.branch e = .yes ∧
    e.record check_0fd56186d8c8_53.branch check_0fd56186d8c8_53.response = .yes :=
  documented_iff check_0fd56186d8c8_53 e
example : tests check_0fd56186d8c8_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第二十三条（节选）　县级以上人民政府及其地方志工作机构、承担地方志编纂任务的单位不履行本规定的职责，拒绝承担或者未在规定的时间内完成地方志编纂任务，或者其他严重影响地方志工作正常开展的，由上一级人民政府或有关部门给予通报批评，限期改正，并对直接负责的主管人员和其他直接责任人员给予处分。
处分对象及认定核对
-/
def check_2cb58eb95cb1_23 : Rule :=
  ⟨"县级以上人民政府及其地方志工作机构、承担地方志编纂任务的单位不履行本规定的职责，拒绝承担或者未在规定的时间内完成地方志编纂任务，或者其他严重影响地方志工作正常开展的", "由上一级人民政府或有关部门给予通报批评，限期改正，并对直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_2cb58eb95cb1_23 (e : Evidence) :
    inspectCase check_2cb58eb95cb1_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2cb58eb95cb1_23.situation = .yes ∧ e.responseScope check_2cb58eb95cb1_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2cb58eb95cb1_23.branch e = .yes ∧
    e.record check_2cb58eb95cb1_23.branch check_2cb58eb95cb1_23.response = .yes :=
  documented_iff check_2cb58eb95cb1_23 e
example : tests check_2cb58eb95cb1_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第四十二条（节选）　违反本条例第二十七条规定擅自移植树木的，由市、县、自治县人民政府园林绿化主管部门处该树木价值三倍的罚款。
处罚条件及认定核对
-/
def check_aeadc4615c3a_42 : Rule :=
  ⟨"违反本条例第二十七条规定擅自移植树木的", "由市、县、自治县人民政府园林绿化主管部门处该树木价值三倍的罚款", .impose⟩
theorem rule_aeadc4615c3a_42 (e : Evidence) :
    inspectCase check_aeadc4615c3a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aeadc4615c3a_42.situation = .yes ∧ e.responseScope check_aeadc4615c3a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aeadc4615c3a_42.branch e = .yes ∧
    e.record check_aeadc4615c3a_42.branch check_aeadc4615c3a_42.response = .yes :=
  documented_iff check_aeadc4615c3a_42 e
example : tests check_aeadc4615c3a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第五十一条（节选）　违反本条例规定的行为，本条例未设定处罚，本省其他地方性法规已设定处罚的，依照其规定处罚。
处理依据转引核对
-/
def check_9693e8ff41f2_51 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚，本省其他地方性法规已设定处罚的", "依照其规定处罚", .refer⟩
theorem rule_9693e8ff41f2_51 (e : Evidence) :
    inspectCase check_9693e8ff41f2_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9693e8ff41f2_51.situation = .yes ∧ e.responseScope check_9693e8ff41f2_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9693e8ff41f2_51.branch e = .yes ∧
    e.record check_9693e8ff41f2_51.branch check_9693e8ff41f2_51.response = .yes :=
  documented_iff check_9693e8ff41f2_51 e
example : tests check_9693e8ff41f2_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第四十条（节选）　违反本条例第二十二条第一款规定，在禁止区域使用高排放非道路移动机械的，由县级以上人民政府生态环境主管部门责令改正，处每辆五千元的罚款。
责令事项及前提核对
-/
def check_2d7c3fc23df0_40 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，在禁止区域使用高排放非道路移动机械的", "由县级以上人民政府生态环境主管部门责令改正，处每辆五千元的罚款", .rectify⟩
theorem rule_2d7c3fc23df0_40 (e : Evidence) :
    inspectCase check_2d7c3fc23df0_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d7c3fc23df0_40.situation = .yes ∧ e.responseScope check_2d7c3fc23df0_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d7c3fc23df0_40.branch e = .yes ∧
    e.record check_2d7c3fc23df0_40.branch check_2d7c3fc23df0_40.response = .yes :=
  documented_iff check_2d7c3fc23df0_40 e
example : tests check_2d7c3fc23df0_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第二十八条（节选）　民办学校未与教师签订聘任合同、违法解除聘任合同或者拖欠教师工资的，依照《中华人民共和国劳动合同法》有关规定给予处罚。
处理依据转引核对
-/
def check_bc78baa2e6bb_28 : Rule :=
  ⟨"民办学校未与教师签订聘任合同、违法解除聘任合同或者拖欠教师工资的", "依照《中华人民共和国劳动合同法》有关规定给予处罚", .refer⟩
theorem rule_bc78baa2e6bb_28 (e : Evidence) :
    inspectCase check_bc78baa2e6bb_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc78baa2e6bb_28.situation = .yes ∧ e.responseScope check_bc78baa2e6bb_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc78baa2e6bb_28.branch e = .yes ∧
    e.record check_bc78baa2e6bb_28.branch check_bc78baa2e6bb_28.response = .yes :=
  documented_iff check_bc78baa2e6bb_28 e
example : tests check_bc78baa2e6bb_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十八条（节选）　对违反本办法规定的行为，法律、法规已有处罚、处分规定的，从其规定。
处理依据转引核对
-/
def check_557cbf929148_28 : Rule :=
  ⟨"对违反本办法规定的行为，法律、法规已有处罚、处分规定的", "从其规定", .refer⟩
theorem rule_557cbf929148_28 (e : Evidence) :
    inspectCase check_557cbf929148_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_557cbf929148_28.situation = .yes ∧ e.responseScope check_557cbf929148_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_557cbf929148_28.branch e = .yes ∧
    e.record check_557cbf929148_28.branch check_557cbf929148_28.response = .yes :=
  documented_iff check_557cbf929148_28 e
example : tests check_557cbf929148_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三十六条（节选）　海域使用造成海洋环境污染损害的，依照《中华人民共和国海洋环境保护法》等法律法规予以处罚。
处理依据转引核对
-/
def check_8cd26a304bbc_36 : Rule :=
  ⟨"海域使用造成海洋环境污染损害的", "依照《中华人民共和国海洋环境保护法》等法律法规予以处罚", .refer⟩
theorem rule_8cd26a304bbc_36 (e : Evidence) :
    inspectCase check_8cd26a304bbc_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cd26a304bbc_36.situation = .yes ∧ e.responseScope check_8cd26a304bbc_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cd26a304bbc_36.branch e = .yes ∧
    e.record check_8cd26a304bbc_36.branch check_8cd26a304bbc_36.response = .yes :=
  documented_iff check_8cd26a304bbc_36 e
example : tests check_8cd26a304bbc_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第三十七条（节选）　违反本办法规定的行为，本办法未设定处罚，其他有关法律法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_8cd26a304bbc_37 : Rule :=
  ⟨"违反本办法规定的行为，本办法未设定处罚，其他有关法律法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_8cd26a304bbc_37 (e : Evidence) :
    inspectCase check_8cd26a304bbc_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cd26a304bbc_37.situation = .yes ∧ e.responseScope check_8cd26a304bbc_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cd26a304bbc_37.branch e = .yes ∧
    e.record check_8cd26a304bbc_37.branch check_8cd26a304bbc_37.response = .yes :=
  documented_iff check_8cd26a304bbc_37 e
example : tests check_8cd26a304bbc_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三十四条（节选）　经营者违反有关法律、法规及本办法规定，侵害消费者合法权益，构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_f748abf5ed92_34 : Rule :=
  ⟨"经营者违反有关法律、法规及本办法规定，侵害消费者合法权益，构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_f748abf5ed92_34 (e : Evidence) :
    inspectCase check_f748abf5ed92_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f748abf5ed92_34.situation = .yes ∧ e.responseScope check_f748abf5ed92_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f748abf5ed92_34.branch e = .yes ∧
    e.record check_f748abf5ed92_34.branch check_f748abf5ed92_34.response = .yes :=
  documented_iff check_f748abf5ed92_34 e
example : tests check_f748abf5ed92_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十六条（节选）　依法取得国有水域、滩涂使用权的生产经营者不按照出让合同规定期限投资建设，致使水域、滩涂荒芜满1年的，由原批准出让机关依照海南经济特区土地管理的有关规定收取闲置费并责令限期开发利用；逾期未开发利用或者荒芜满2年的，由原批准出让机关无偿收回使用权和养殖证。
责令事项及前提核对
-/
def check_0e1f08581592_36 : Rule :=
  ⟨"依法取得国有水域、滩涂使用权的生产经营者不按照出让合同规定期限投资建设，致使水域、滩涂荒芜满1年的", "由原批准出让机关依照海南经济特区土地管理的有关规定收取闲置费并责令限期开发利用", .rectify⟩
theorem rule_0e1f08581592_36 (e : Evidence) :
    inspectCase check_0e1f08581592_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e1f08581592_36.situation = .yes ∧ e.responseScope check_0e1f08581592_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e1f08581592_36.branch e = .yes ∧
    e.record check_0e1f08581592_36.branch check_0e1f08581592_36.response = .yes :=
  documented_iff check_0e1f08581592_36 e
example : tests check_0e1f08581592_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第三十七条（节选）　对违反本办法规定的其他违法行为的处罚，依照有关法律、法规规定处理。
处理依据转引核对
-/
def check_467d15cffff0_37 : Rule :=
  ⟨"对违反本办法规定的其他违法行为的处罚", "依照有关法律、法规规定处理", .refer⟩
theorem rule_467d15cffff0_37 (e : Evidence) :
    inspectCase check_467d15cffff0_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_467d15cffff0_37.situation = .yes ∧ e.responseScope check_467d15cffff0_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_467d15cffff0_37.branch e = .yes ∧
    e.record check_467d15cffff0_37.branch check_467d15cffff0_37.response = .yes :=
  documented_iff check_467d15cffff0_37 e
example : tests check_467d15cffff0_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第六十六条（节选）　生产、销售不符合国家标准的电动自行车的，由质量技术监督、工商部门依照《中华人民共和国产品质量法》的有关规定给予处罚。
处罚条件及认定核对
-/
def check_e83476478a4d_66 : Rule :=
  ⟨"生产、销售不符合国家标准的电动自行车的", "由质量技术监督、工商部门依照《中华人民共和国产品质量法》的有关规定给予处罚", .impose⟩
theorem rule_e83476478a4d_66 (e : Evidence) :
    inspectCase check_e83476478a4d_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_66.situation = .yes ∧ e.responseScope check_e83476478a4d_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_66.branch e = .yes ∧
    e.record check_e83476478a4d_66.branch check_e83476478a4d_66.response = .yes :=
  documented_iff check_e83476478a4d_66 e
example : tests check_e83476478a4d_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十二条（节选）　货运机动车违反规定载客的，处2000元罚款。
处罚条件及认定核对
-/
def check_e83476478a4d_72 : Rule :=
  ⟨"货运机动车违反规定载客的", "处2000元罚款", .impose⟩
theorem rule_e83476478a4d_72 (e : Evidence) :
    inspectCase check_e83476478a4d_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_72.situation = .yes ∧ e.responseScope check_e83476478a4d_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_72.branch e = .yes ∧
    e.record check_e83476478a4d_72.branch check_e83476478a4d_72.response = .yes :=
  documented_iff check_e83476478a4d_72 e
example : tests check_e83476478a4d_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十四条（节选）　运输单位有本办法第七十二条、第七十三条规定情形，经处罚不改的，对直接负责的主管人员处5000元罚款。
处罚条件及认定核对
-/
def check_e83476478a4d_74 : Rule :=
  ⟨"运输单位有本办法第七十二条、第七十三条规定情形，经处罚不改的", "对直接负责的主管人员处5000元罚款", .impose⟩
theorem rule_e83476478a4d_74 (e : Evidence) :
    inspectCase check_e83476478a4d_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_74.situation = .yes ∧ e.responseScope check_e83476478a4d_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_74.branch e = .yes ∧
    e.record check_e83476478a4d_74.branch check_e83476478a4d_74.response = .yes :=
  documented_iff check_e83476478a4d_74 e
example : tests check_e83476478a4d_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第八十二条（节选）　本办法没有规定处罚的违法行为，相关法律、法规有处罚规定的，依照相关法律、法规处罚。
处理依据转引核对
-/
def check_e83476478a4d_82 : Rule :=
  ⟨"本办法没有规定处罚的违法行为，相关法律、法规有处罚规定的", "依照相关法律、法规处罚", .refer⟩
theorem rule_e83476478a4d_82 (e : Evidence) :
    inspectCase check_e83476478a4d_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_82.situation = .yes ∧ e.responseScope check_e83476478a4d_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_82.branch e = .yes ∧
    e.record check_e83476478a4d_82.branch check_e83476478a4d_82.response = .yes :=
  documented_iff check_e83476478a4d_82 e
example : tests check_e83476478a4d_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第二十一条（节选）　对违反《集会游行示威法》和本办法的，依法追究法律责任。
追责前提及认定核对
-/
def check_b0ec215c7918_21 : Rule :=
  ⟨"对违反《集会游行示威法》和本办法的", "依法追究法律责任", .liability⟩
theorem rule_b0ec215c7918_21 (e : Evidence) :
    inspectCase check_b0ec215c7918_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b0ec215c7918_21.situation = .yes ∧ e.responseScope check_b0ec215c7918_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b0ec215c7918_21.branch e = .yes ∧
    e.record check_b0ec215c7918_21.branch check_b0ec215c7918_21.response = .yes :=
  documented_iff check_b0ec215c7918_21 e
example : tests check_b0ec215c7918_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第四十四条（节选）　征兵工作人员和其他国家工作人员违反本条例第二十八条规定韵，由所在单位给予行政处分，没收违法所得，情节严重，构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_01ae8465a5f7_44 : Rule :=
  ⟨"征兵工作人员和其他国家工作人员违反本条例第二十八条规定韵，由所在单位给予行政处分，没收违法所得，情节严重，构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_01ae8465a5f7_44 (e : Evidence) :
    inspectCase check_01ae8465a5f7_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01ae8465a5f7_44.situation = .yes ∧ e.responseScope check_01ae8465a5f7_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01ae8465a5f7_44.branch e = .yes ∧
    e.record check_01ae8465a5f7_44.branch check_01ae8465a5f7_44.response = .yes :=
  documented_iff check_01ae8465a5f7_44 e
example : tests check_01ae8465a5f7_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第三十三条（节选）　违反本条例规定的行为，本条例未设定处罚的，依照有关法律法规的规定处罚。
处理依据转引核对
-/
def check_0c926f0b3f59_33 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚的", "依照有关法律法规的规定处罚", .refer⟩
theorem rule_0c926f0b3f59_33 (e : Evidence) :
    inspectCase check_0c926f0b3f59_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c926f0b3f59_33.situation = .yes ∧ e.responseScope check_0c926f0b3f59_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c926f0b3f59_33.branch e = .yes ∧
    e.record check_0c926f0b3f59_33.branch check_0c926f0b3f59_33.response = .yes :=
  documented_iff check_0c926f0b3f59_33 e
example : tests check_0c926f0b3f59_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第五十二条（节选）　违反本条例规定的行为，本条例未设定处罚，本省其他地方性法规已设定处罚的，依照其规定处罚。
处理依据转引核对
-/
def check_f42452526143_52 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚，本省其他地方性法规已设定处罚的", "依照其规定处罚", .refer⟩
theorem rule_f42452526143_52 (e : Evidence) :
    inspectCase check_f42452526143_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f42452526143_52.situation = .yes ∧ e.responseScope check_f42452526143_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f42452526143_52.branch e = .yes ∧
    e.record check_f42452526143_52.branch check_f42452526143_52.response = .yes :=
  documented_iff check_f42452526143_52 e
example : tests check_f42452526143_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第三十四条（节选）　违反本条例规定的行为，本条例未设定处罚，相关法律法规已设定处罚的，从其规定。
处理依据转引核对
-/
def check_a5a87b670d7f_34 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚，相关法律法规已设定处罚的", "从其规定", .refer⟩
theorem rule_a5a87b670d7f_34 (e : Evidence) :
    inspectCase check_a5a87b670d7f_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5a87b670d7f_34.situation = .yes ∧ e.responseScope check_a5a87b670d7f_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5a87b670d7f_34.branch e = .yes ∧
    e.record check_a5a87b670d7f_34.branch check_a5a87b670d7f_34.response = .yes :=
  documented_iff check_a5a87b670d7f_34 e
example : tests check_a5a87b670d7f_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第九条（节选）　负有查处职责的机关责令停止建设或者发现已经建成的城镇违法建筑，属于尚可采取改正措施消除对规划实施影响的，应当责令限期改正；改正后处该建设工程造价5%以上10%以下的罚款。
责令事项及前提核对
-/
def check_6d3e15d1f6f2_9 : Rule :=
  ⟨"负有查处职责的机关责令停止建设或者发现已经建成的城镇违法建筑，属于尚可采取改正措施消除对规划实施影响的", "应当责令限期改正", .rectify⟩
theorem rule_6d3e15d1f6f2_9 (e : Evidence) :
    inspectCase check_6d3e15d1f6f2_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d3e15d1f6f2_9.situation = .yes ∧ e.responseScope check_6d3e15d1f6f2_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d3e15d1f6f2_9.branch e = .yes ∧
    e.record check_6d3e15d1f6f2_9.branch check_6d3e15d1f6f2_9.response = .yes :=
  documented_iff check_6d3e15d1f6f2_9 e
example : tests check_6d3e15d1f6f2_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第五十二条（节选）　违反本条例规定的行为，本条例未设定处罚，相关法律法规已设定处罚的，从其规定。
处理依据转引核对
-/
def check_8dff7c4621df_52 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚，相关法律法规已设定处罚的", "从其规定", .refer⟩
theorem rule_8dff7c4621df_52 (e : Evidence) :
    inspectCase check_8dff7c4621df_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8dff7c4621df_52.situation = .yes ∧ e.responseScope check_8dff7c4621df_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8dff7c4621df_52.branch e = .yes ∧
    e.record check_8dff7c4621df_52.branch check_8dff7c4621df_52.response = .yes :=
  documented_iff check_8dff7c4621df_52 e
example : tests check_8dff7c4621df_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第三十四条（节选）　违反本规定第十九条，破坏永久基本农田、毁坏种植条件，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_64607af8c7d6_34 : Rule :=
  ⟨"违反本规定第十九条，破坏永久基本农田、毁坏种植条件，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_64607af8c7d6_34 (e : Evidence) :
    inspectCase check_64607af8c7d6_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64607af8c7d6_34.situation = .yes ∧ e.responseScope check_64607af8c7d6_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64607af8c7d6_34.branch e = .yes ∧
    e.record check_64607af8c7d6_34.branch check_64607af8c7d6_34.response = .yes :=
  documented_iff check_64607af8c7d6_34 e
example : tests check_64607af8c7d6_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第三十六条（节选）　侵占、挪用耕地开垦费、土地闲置费或者土地复垦费，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_64607af8c7d6_36 : Rule :=
  ⟨"侵占、挪用耕地开垦费、土地闲置费或者土地复垦费，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_64607af8c7d6_36 (e : Evidence) :
    inspectCase check_64607af8c7d6_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64607af8c7d6_36.situation = .yes ∧ e.responseScope check_64607af8c7d6_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64607af8c7d6_36.branch e = .yes ∧
    e.record check_64607af8c7d6_36.branch check_64607af8c7d6_36.response = .yes :=
  documented_iff check_64607af8c7d6_36 e
example : tests check_64607af8c7d6_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第三十七条（节选）　永久基本农田保护管理工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_64607af8c7d6_37 : Rule :=
  ⟨"永久基本农田保护管理工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_64607af8c7d6_37 (e : Evidence) :
    inspectCase check_64607af8c7d6_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64607af8c7d6_37.situation = .yes ∧ e.responseScope check_64607af8c7d6_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64607af8c7d6_37.branch e = .yes ∧
    e.record check_64607af8c7d6_37.branch check_64607af8c7d6_37.response = .yes :=
  documented_iff check_64607af8c7d6_37 e
example : tests check_64607af8c7d6_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第五十条（节选）　违反本条例规定的行为，本条例未设定处罚而法律、法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_6ac0902661c9_50 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚而法律、法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_6ac0902661c9_50 (e : Evidence) :
    inspectCase check_6ac0902661c9_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ac0902661c9_50.situation = .yes ∧ e.responseScope check_6ac0902661c9_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ac0902661c9_50.branch e = .yes ∧
    e.record check_6ac0902661c9_50.branch check_6ac0902661c9_50.response = .yes :=
  documented_iff check_6ac0902661c9_50 e
example : tests check_6ac0902661c9_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二十九条（节选）　违反本规定的行为，本规定未设定处罚而相关法律、法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_8e65e8c1b75f_29 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚而相关法律、法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_8e65e8c1b75f_29 (e : Evidence) :
    inspectCase check_8e65e8c1b75f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e65e8c1b75f_29.situation = .yes ∧ e.responseScope check_8e65e8c1b75f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e65e8c1b75f_29.branch e = .yes ∧
    e.record check_8e65e8c1b75f_29.branch check_8e65e8c1b75f_29.response = .yes :=
  documented_iff check_8e65e8c1b75f_29 e
example : tests check_8e65e8c1b75f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第三十二条（节选）　违反本条例规定的行为，《中华人民共和国测绘法》等法律、行政法规已设定处罚的，从其规定。
处理依据转引核对
-/
def check_259d9aa9d1dc_32 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国测绘法》等法律、行政法规已设定处罚的", "从其规定", .refer⟩
theorem rule_259d9aa9d1dc_32 (e : Evidence) :
    inspectCase check_259d9aa9d1dc_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_259d9aa9d1dc_32.situation = .yes ∧ e.responseScope check_259d9aa9d1dc_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_259d9aa9d1dc_32.branch e = .yes ∧
    e.record check_259d9aa9d1dc_32.branch check_259d9aa9d1dc_32.response = .yes :=
  documented_iff check_259d9aa9d1dc_32 e
example : tests check_259d9aa9d1dc_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第二十六条（节选）　行政检查主体及其工作人员违法实施检查行为的，由行政执法监督机关及时责令改正；对行政检查主体负责人或者相关责任人进行公开约谈；对企业反映强烈、社会影响恶劣的，直接督办并予以通报曝光；对涉嫌职务违法的，依法移送监察机关处理。
责令事项及前提核对
-/
def check_ea681ae97780_26 : Rule :=
  ⟨"行政检查主体及其工作人员违法实施检查行为的", "由行政执法监督机关及时责令改正", .rectify⟩
theorem rule_ea681ae97780_26 (e : Evidence) :
    inspectCase check_ea681ae97780_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea681ae97780_26.situation = .yes ∧ e.responseScope check_ea681ae97780_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea681ae97780_26.branch e = .yes ∧
    e.record check_ea681ae97780_26.branch check_ea681ae97780_26.response = .yes :=
  documented_iff check_ea681ae97780_26 e
example : tests check_ea681ae97780_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第三十六条（节选）　违反本条例规定的行为，本条例未设定处罚，其他有关法律法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_1f668803a248_36 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚，其他有关法律法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_1f668803a248_36 (e : Evidence) :
    inspectCase check_1f668803a248_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1f668803a248_36.situation = .yes ∧ e.responseScope check_1f668803a248_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1f668803a248_36.branch e = .yes ∧
    e.record check_1f668803a248_36.branch check_1f668803a248_36.response = .yes :=
  documented_iff check_1f668803a248_36 e
example : tests check_1f668803a248_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第二十二条（节选）　违反本规定的行为，本规定未设定处罚，其他法律法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_764739cdae21_22 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚，其他法律法规有处罚规定的", "从其规定", .refer⟩
theorem rule_764739cdae21_22 (e : Evidence) :
    inspectCase check_764739cdae21_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_764739cdae21_22.situation = .yes ∧ e.responseScope check_764739cdae21_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_764739cdae21_22.branch e = .yes ∧
    e.record check_764739cdae21_22.branch check_764739cdae21_22.response = .yes :=
  documented_iff check_764739cdae21_22 e
example : tests check_764739cdae21_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第七十三条（节选）　不按期缴纳探矿权出让收益、探矿权占用费、采矿权出让收益、采矿权占用费等费用的，由负责征收有关费用的自然资源主管部门责令限期缴纳，并从滞纳之日起每日加收千分之二的滞纳金；逾期仍不缴纳的，由颁发勘查许可证、采矿许可证的自然资源主管部门吊销勘查许可证、采矿许可证。
责令事项及前提核对
-/
def check_06c0be1e6aae_73 : Rule :=
  ⟨"不按期缴纳探矿权出让收益、探矿权占用费、采矿权出让收益、采矿权占用费等费用的", "由负责征收有关费用的自然资源主管部门责令限期缴纳，并从滞纳之日起每日加收千分之二的滞纳金", .rectify⟩
theorem rule_06c0be1e6aae_73 (e : Evidence) :
    inspectCase check_06c0be1e6aae_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06c0be1e6aae_73.situation = .yes ∧ e.responseScope check_06c0be1e6aae_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06c0be1e6aae_73.branch e = .yes ∧
    e.record check_06c0be1e6aae_73.branch check_06c0be1e6aae_73.response = .yes :=
  documented_iff check_06c0be1e6aae_73 e
example : tests check_06c0be1e6aae_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已设定处罚的，从其规定。
处理依据转引核对
-/
def check_9df6b84a995e_18 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已设定处罚的", "从其规定", .refer⟩
theorem rule_9df6b84a995e_18 (e : Evidence) :
    inspectCase check_9df6b84a995e_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9df6b84a995e_18.situation = .yes ∧ e.responseScope check_9df6b84a995e_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9df6b84a995e_18.branch e = .yes ∧
    e.record check_9df6b84a995e_18.branch check_9df6b84a995e_18.response = .yes :=
  documented_iff check_9df6b84a995e_18 e
example : tests check_9df6b84a995e_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第十九条（节选）　县级以上人民政府统计机构发现下级人民政府及其统计机构、有关部门未履行防范和惩治统计造假、弄虚作假职责，或者履行职责不到位、存在严重统计违法行为的，可以约谈其负责人，并按照职责开展调查，提出追究相关责任人责任的建议，及时移送任免机关、监察机关等有关机关依法处理。
追责前提及认定核对
-/
def check_e80af3bbafce_19 : Rule :=
  ⟨"县级以上人民政府统计机构发现下级人民政府及其统计机构、有关部门未履行防范和惩治统计造假、弄虚作假职责，或者履行职责不到位、存在严重统计违法行为的", "可以约谈其负责人，并按照职责开展调查，提出追究相关责任人责任的建议，及时移送任免机关、监察机关等有关机关依法处理", .liability⟩
theorem rule_e80af3bbafce_19 (e : Evidence) :
    inspectCase check_e80af3bbafce_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e80af3bbafce_19.situation = .yes ∧ e.responseScope check_e80af3bbafce_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e80af3bbafce_19.branch e = .yes ∧
    e.record check_e80af3bbafce_19.branch check_e80af3bbafce_19.response = .yes :=
  documented_iff check_e80af3bbafce_19 e
example : tests check_e80af3bbafce_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第四十三条（节选）　违反本条例规定的行为，本条例未设定处罚，而相关法律、法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_6f95e019e52d_43 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚，而相关法律、法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_6f95e019e52d_43 (e : Evidence) :
    inspectCase check_6f95e019e52d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f95e019e52d_43.situation = .yes ∧ e.responseScope check_6f95e019e52d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f95e019e52d_43.branch e = .yes ∧
    e.record check_6f95e019e52d_43.branch check_6f95e019e52d_43.response = .yes :=
  documented_iff check_6f95e019e52d_43 e
example : tests check_6f95e019e52d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第四十四条（节选）　违反本条例规定的行为，依法决定由市、县、自治县综合行政执法机构实施处罚的，从其规定。
处理依据转引核对
-/
def check_6f95e019e52d_44 : Rule :=
  ⟨"违反本条例规定的行为，依法决定由市、县、自治县综合行政执法机构实施处罚的", "从其规定", .refer⟩
theorem rule_6f95e019e52d_44 (e : Evidence) :
    inspectCase check_6f95e019e52d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f95e019e52d_44.situation = .yes ∧ e.responseScope check_6f95e019e52d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f95e019e52d_44.branch e = .yes ∧
    e.record check_6f95e019e52d_44.branch check_6f95e019e52d_44.response = .yes :=
  documented_iff check_6f95e019e52d_44 e
example : tests check_6f95e019e52d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十条（节选）　违反本条例第三条，使用非法定计量单位或符号的，责令其改正；属出版物的，责令其停止销售，可并处一千元的罚款。
责令事项及前提核对
-/
def check_80853f44d315_30 : Rule :=
  ⟨"违反本条例第三条，使用非法定计量单位或符号的", "责令其改正", .rectify⟩
theorem rule_80853f44d315_30 (e : Evidence) :
    inspectCase check_80853f44d315_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80853f44d315_30.situation = .yes ∧ e.responseScope check_80853f44d315_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80853f44d315_30.branch e = .yes ∧
    e.record check_80853f44d315_30.branch check_80853f44d315_30.response = .yes :=
  documented_iff check_80853f44d315_30 e
example : tests check_80853f44d315_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十一条（节选）　违反本条例第六条规定，制造、修理、安装、改造的计量器具未经依法检定合格即交付使用的，责令其停止使用，没收违法所得；情节严重的，可并处三千元的罚款。
责令事项及前提核对
-/
def check_80853f44d315_31 : Rule :=
  ⟨"违反本条例第六条规定，制造、修理、安装、改造的计量器具未经依法检定合格即交付使用的", "责令其停止使用，没收违法所得", .rectify⟩
theorem rule_80853f44d315_31 (e : Evidence) :
    inspectCase check_80853f44d315_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80853f44d315_31.situation = .yes ∧ e.responseScope check_80853f44d315_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80853f44d315_31.branch e = .yes ∧
    e.record check_80853f44d315_31.branch check_80853f44d315_31.response = .yes :=
  documented_iff check_80853f44d315_31 e
example : tests check_80853f44d315_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十二条（节选）　违反本条例第七条规定销售计量器具的，责令其停止销售，没收全部违法所得，可并处三千元的罚款。
责令事项及前提核对
-/
def check_80853f44d315_32 : Rule :=
  ⟨"违反本条例第七条规定销售计量器具的", "责令其停止销售，没收全部违法所得，可并处三千元的罚款", .rectify⟩
theorem rule_80853f44d315_32 (e : Evidence) :
    inspectCase check_80853f44d315_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80853f44d315_32.situation = .yes ∧ e.responseScope check_80853f44d315_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80853f44d315_32.branch e = .yes ∧
    e.record check_80853f44d315_32.branch check_80853f44d315_32.response = .yes :=
  documented_iff check_80853f44d315_32 e
example : tests check_80853f44d315_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第十三条（节选）　违反本规定未履行预防中小学生溺水工作职责的，由具有管理权限的单位责令改正；造成严重后果的，对负有责任的领导人员和直接责任人员依法给予处分或者处理；应当承担法律责任的，依法追究责任。
责令事项及前提核对
-/
def check_9eab14b58129_13 : Rule :=
  ⟨"违反本规定未履行预防中小学生溺水工作职责的", "由具有管理权限的单位责令改正", .rectify⟩
theorem rule_9eab14b58129_13 (e : Evidence) :
    inspectCase check_9eab14b58129_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9eab14b58129_13.situation = .yes ∧ e.responseScope check_9eab14b58129_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9eab14b58129_13.branch e = .yes ∧
    e.record check_9eab14b58129_13.branch check_9eab14b58129_13.response = .yes :=
  documented_iff check_9eab14b58129_13 e
example : tests check_9eab14b58129_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十八条（节选）　违反本条例规定，本条例未设定处罚而法律法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_b4a055744cc3_48 : Rule :=
  ⟨"违反本条例规定，本条例未设定处罚而法律法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_b4a055744cc3_48 (e : Evidence) :
    inspectCase check_b4a055744cc3_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b4a055744cc3_48.situation = .yes ∧ e.responseScope check_b4a055744cc3_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b4a055744cc3_48.branch e = .yes ∧
    e.record check_b4a055744cc3_48.branch check_b4a055744cc3_48.response = .yes :=
  documented_iff check_b4a055744cc3_48 e
example : tests check_b4a055744cc3_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
