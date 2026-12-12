import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十七条（节选）　新建、改建公路的，在急弯、陡坡、连续下坡、视距不良和路侧险要的路段应当按照国家公路工程技术规范的要求，设置必要的防护、警示设施。
依明示要求办理
-/
def check_2767d51d3de0_17 : Rule := ⟨"新建、改建公路的，在急弯、陡坡、连续下坡、视距不良和路侧险要的路段", .instruction, "按照国家公路工程技术规范的要求", "设置必要的防护、警示设施"⟩
theorem rule_2767d51d3de0_17 (e : Evidence) :
    review check_2767d51d3de0_17 e = .missing ↔ gap check_2767d51d3de0_17 e :=
  gap_iff check_2767d51d3de0_17 e
example : tests check_2767d51d3de0_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第四十二条（节选）　公路建设、养护和经营管理单位应当根据国家和省有关应急预案的规定，制定公路先期应急处置方案，
依明示要求办理
-/
def check_2767d51d3de0_42 : Rule := ⟨"公路建设、养护和经营管理单位", .instruction, "根据国家和省有关应急预案的规定", "制定公路先期应急处置方案"⟩
theorem rule_2767d51d3de0_42 (e : Evidence) :
    review check_2767d51d3de0_42 e = .missing ↔ gap check_2767d51d3de0_42 e :=
  gap_iff check_2767d51d3de0_42 e
example : tests check_2767d51d3de0_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第二十条（节选）　农民专业合作社联合社应当按照法律、法规和章程的规定，开展生产经营服务活动，
依明示要求办理
-/
def check_9c84d3cee64d_20 : Rule := ⟨"农民专业合作社联合社", .instruction, "按照法律、法规和章程的规定", "开展生产经营服务活动"⟩
theorem rule_9c84d3cee64d_20 (e : Evidence) :
    review check_9c84d3cee64d_20 e = .missing ↔ gap check_9c84d3cee64d_20 e :=
  gap_iff check_9c84d3cee64d_20 e
example : tests check_9c84d3cee64d_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位和城乡基层群众性自治组织应当按照《中华人民共和国妇女权益保障法》和本办法的规定，保障妇女合法权益。
依明示要求办理
-/
def check_b7a8eaecd83d_4 : Rule := ⟨"国家机关、社会团体、企业事业单位和城乡基层群众性自治组织", .instruction, "按照《中华人民共和国妇女权益保障法》和本办法的规定", "保障妇女合法权益"⟩
theorem rule_b7a8eaecd83d_4 (e : Evidence) :
    review check_b7a8eaecd83d_4 e = .missing ↔ gap check_b7a8eaecd83d_4 e :=
  gap_iff check_b7a8eaecd83d_4 e
example : tests check_b7a8eaecd83d_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第六条（节选）　各级人民政府应当根据当地实际情况，制定优惠政策，
根据实际情况办理
-/
def check_140b3322df49_6 : Rule := ⟨"各级人民政府", .circumstance, "根据当地实际情况", "制定优惠政策"⟩
theorem rule_140b3322df49_6 (e : Evidence) :
    review check_140b3322df49_6 e = .missing ↔ gap check_140b3322df49_6 e :=
  gap_iff check_140b3322df49_6 e
example : tests check_140b3322df49_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第三条（节选）　促进乡村振兴应当按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，统筹推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设，
依明示要求办理
-/
def check_4f55605d201f_3 : Rule := ⟨"促进乡村振兴", .instruction, "按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求", "统筹推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设"⟩
theorem rule_4f55605d201f_3 (e : Evidence) :
    review check_4f55605d201f_3 e = .missing ↔ gap check_4f55605d201f_3 e :=
  gap_iff check_4f55605d201f_3 e
example : tests check_4f55605d201f_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第十条（节选）　市（州）、县（市、区）人民政府应当按照区域一体、多规合一、功能互补的要求，推动规划改革创新，
依明示要求办理
-/
def check_4f55605d201f_10 : Rule := ⟨"市（州）、县（市、区）人民政府", .instruction, "按照区域一体、多规合一、功能互补的要求", "推动规划改革创新"⟩
theorem rule_4f55605d201f_10 (e : Evidence) :
    review check_4f55605d201f_10 e = .missing ↔ gap check_4f55605d201f_10 e :=
  gap_iff check_4f55605d201f_10 e
example : tests check_4f55605d201f_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十七条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_1760ab9b4aa8_27 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_1760ab9b4aa8_27 (e : Evidence) :
    review check_1760ab9b4aa8_27 e = .missing ↔ gap check_1760ab9b4aa8_27 e :=
  gap_iff check_1760ab9b4aa8_27 e
example : tests check_1760ab9b4aa8_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十三条（节选）　供销合作社应当结合本地实际，提供农业生产资料、农副产品、日用消费品、再生资源等流通服务。
结合特定情况办理
-/
def check_cb02cc99a150_23 : Rule := ⟨"供销合作社", .consider, "结合本地实际", "提供农业生产资料、农副产品、日用消费品、再生资源等流通服务"⟩
theorem rule_cb02cc99a150_23 (e : Evidence) :
    review check_cb02cc99a150_23 e = .missing ↔ gap check_cb02cc99a150_23 e :=
  gap_iff check_cb02cc99a150_23 e
example : tests check_cb02cc99a150_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第二十二条（节选）　新建、改建和扩建公共文化设施，应当根据老年人、未成年人、残疾人的实际需要，同步建设符合国家和本省有关工程建设标准的无障碍设施、便利设施。
根据实际情况办理
-/
def check_82476df2b9e5_22 : Rule := ⟨"新建、改建和扩建公共文化设施，", .circumstance, "根据老年人、未成年人、残疾人的实际需要", "同步建设符合国家和本省有关工程建设标准的无障碍设施、便利设施"⟩
theorem rule_82476df2b9e5_22 (e : Evidence) :
    review check_82476df2b9e5_22 e = .missing ↔ gap check_82476df2b9e5_22 e :=
  gap_iff check_82476df2b9e5_22 e
example : tests check_82476df2b9e5_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第三十八条（节选）　国家机关、人民团体、社会组织、企业事业单位应当结合自身特点和需要，组织开展群众性文化体育活动，
结合特定情况办理
-/
def check_82476df2b9e5_38 : Rule := ⟨"国家机关、人民团体、社会组织、企业事业单位", .consider, "结合自身特点和需要", "组织开展群众性文化体育活动"⟩
theorem rule_82476df2b9e5_38 (e : Evidence) :
    review check_82476df2b9e5_38 e = .missing ↔ gap check_82476df2b9e5_38 e :=
  gap_iff check_82476df2b9e5_38 e
example : tests check_82476df2b9e5_38 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第三十七条（节选）　公共法律服务实体平台应当按照有关法律、法规规定，配备无障碍设施设备，
依明示要求办理
-/
def check_711c07427cd1_37 : Rule := ⟨"公共法律服务实体平台", .instruction, "按照有关法律、法规规定", "配备无障碍设施设备"⟩
theorem rule_711c07427cd1_37 (e : Evidence) :
    review check_711c07427cd1_37 e = .missing ↔ gap check_711c07427cd1_37 e :=
  gap_iff check_711c07427cd1_37 e
example : tests check_711c07427cd1_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第十四条（节选）　供水单位以及政府确定的责任主体应当按照消防技术标准和管理规定，落实市政消火栓、消防水池和配套的取水设施等市政消防给水设施的建设和维护保养要求。
依明示要求办理
-/
def check_bb0f49ef4a59_14 : Rule := ⟨"供水单位以及政府确定的责任主体", .instruction, "按照消防技术标准和管理规定", "落实市政消火栓、消防水池和配套的取水设施等市政消防给水设施的建设和维护保养要求"⟩
theorem rule_bb0f49ef4a59_14 (e : Evidence) :
    review check_bb0f49ef4a59_14 e = .missing ↔ gap check_bb0f49ef4a59_14 e :=
  gap_iff check_bb0f49ef4a59_14 e
example : tests check_bb0f49ef4a59_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第三条（节选）　农业机械化促进工作应当按照因地制宜、经济高效、保障安全、节能环保的原则，坚持需求牵引、政府引导、企业主体、市场运作的工作机制，
依明示要求办理
-/
def check_bd4995be051a_3 : Rule := ⟨"农业机械化促进工作", .instruction, "按照因地制宜、经济高效、保障安全、节能环保的原则", "坚持需求牵引、政府引导、企业主体、市场运作的工作机制"⟩
theorem rule_bd4995be051a_3 (e : Evidence) :
    review check_bd4995be051a_3 e = .missing ↔ gap check_bd4995be051a_3 e :=
  gap_iff check_bd4995be051a_3 e
example : tests check_bd4995be051a_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第十七条（节选）　农村公路建设应当根据经济社会发展、自然地理条件和公路功能需求等实际情况，合理确定技术标准。
根据实际情况办理
-/
def check_a98e25c936a4_17 : Rule := ⟨"农村公路建设", .circumstance, "根据经济社会发展、自然地理条件和公路功能需求等实际情况", "合理确定技术标准"⟩
theorem rule_a98e25c936a4_17 (e : Evidence) :
    review check_a98e25c936a4_17 e = .missing ↔ gap check_a98e25c936a4_17 e :=
  gap_iff check_a98e25c936a4_17 e
example : tests check_a98e25c936a4_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十条（节选）　地方各级人民政府及其计划主管部门在编制农田水利基本建设计划时，应当根据农村机电提灌发展规划，安排适当的农村机电提灌站的建设，
依明示要求办理
-/
def check_b6471b7a2ca4_10 : Rule := ⟨"地方各级人民政府及其计划主管部门在编制农田水利基本建设计划时，", .instruction, "根据农村机电提灌发展规划", "安排适当的农村机电提灌站的建设"⟩
theorem rule_b6471b7a2ca4_10 (e : Evidence) :
    review check_b6471b7a2ca4_10 e = .missing ↔ gap check_b6471b7a2ca4_10 e :=
  gap_iff check_b6471b7a2ca4_10 e
example : tests check_b6471b7a2ca4_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第四十三条（节选）　嘉陵江流域县级以上地方人民政府应当根据环境保护需要，组织林业和草原、水行政、生态环境、自然资源、农业农村等主管部门，
根据实际情况办理
-/
def check_2776517efd7d_43 : Rule := ⟨"嘉陵江流域县级以上地方人民政府", .circumstance, "根据环境保护需要", "组织林业和草原、水行政、生态环境、自然资源、农业农村等主管部门"⟩
theorem rule_2776517efd7d_43 (e : Evidence) :
    review check_2776517efd7d_43 e = .missing ↔ gap check_2776517efd7d_43 e :=
  gap_iff check_2776517efd7d_43 e
example : tests check_2776517efd7d_43 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第六十九条（节选）　危库、险库、病库以及其他需要重点监管的尾矿库的运营、管理单位应当按照规定，进行土壤污染状况监测和定期评估，
依明示要求办理
-/
def check_2776517efd7d_69 : Rule := ⟨"危库、险库、病库以及其他需要重点监管的尾矿库的运营、管理单位", .instruction, "按照规定", "进行土壤污染状况监测和定期评估"⟩
theorem rule_2776517efd7d_69 (e : Evidence) :
    review check_2776517efd7d_69 e = .missing ↔ gap check_2776517efd7d_69 e :=
  gap_iff check_2776517efd7d_69 e
example : tests check_2776517efd7d_69 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第十二条（节选）　县级以上地方人民政府及其有关部门应当按照国土空间规划，严格执行相关行业企业布局选址要求，
依明示要求办理
-/
def check_bc2c28dcaf05_12 : Rule := ⟨"县级以上地方人民政府及其有关部门", .instruction, "按照国土空间规划", "严格执行相关行业企业布局选址要求"⟩
theorem rule_bc2c28dcaf05_12 (e : Evidence) :
    review check_bc2c28dcaf05_12 e = .missing ↔ gap check_bc2c28dcaf05_12 e :=
  gap_iff check_bc2c28dcaf05_12 e
example : tests check_bc2c28dcaf05_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第九条（节选）　承担地方志编纂任务的国家机关、社会团体、企业事业单位和其他组织应当按照地方志工作规划，保障工作条件。
依明示要求办理
-/
def check_aae3b2e48026_9 : Rule := ⟨"承担地方志编纂任务的国家机关、社会团体、企业事业单位和其他组织", .instruction, "按照地方志工作规划", "保障工作条件"⟩
theorem rule_aae3b2e48026_9 (e : Evidence) :
    review check_aae3b2e48026_9 e = .missing ↔ gap check_aae3b2e48026_9 e :=
  gap_iff check_aae3b2e48026_9 e
example : tests check_aae3b2e48026_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第十九条（节选）　交易场所应当按照依法合规、审慎经营、风险可控原则，完善公司法人治理结构，
依明示要求办理
-/
def check_11fdf6b33132_19 : Rule := ⟨"交易场所", .instruction, "按照依法合规、审慎经营、风险可控原则", "完善公司法人治理结构"⟩
theorem rule_11fdf6b33132_19 (e : Evidence) :
    review check_11fdf6b33132_19 e = .missing ↔ gap check_11fdf6b33132_19 e :=
  gap_iff check_11fdf6b33132_19 e
example : tests check_11fdf6b33132_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十四条（节选）　各单位应当根据单位的绿化任务和养护标准，安排适当的绿化管理经费。
依明示要求办理
-/
def check_69c6da57150c_34 : Rule := ⟨"各单位", .instruction, "根据单位的绿化任务和养护标准", "安排适当的绿化管理经费"⟩
theorem rule_69c6da57150c_34 (e : Evidence) :
    review check_69c6da57150c_34 e = .missing ↔ gap check_69c6da57150c_34 e :=
  gap_iff check_69c6da57150c_34 e
example : tests check_69c6da57150c_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十五条（节选）　移民安置规划大纲中的农村移民安置去向和方式，应当根据当地社会经济发展状况和环境容量条件，遵循本地安置与异地安置、集中安置与分散安置、政府安置与移民自主安置相结合的原则，
根据实际情况办理
-/
def check_eec87d4dc73c_15 : Rule := ⟨"移民安置规划大纲中的农村移民安置去向和方式，", .circumstance, "根据当地社会经济发展状况和环境容量条件", "遵循本地安置与异地安置、集中安置与分散安置、政府安置与移民自主安置相结合的原则"⟩
theorem rule_eec87d4dc73c_15 (e : Evidence) :
    review check_eec87d4dc73c_15 e = .missing ↔ gap check_eec87d4dc73c_15 e :=
  gap_iff check_eec87d4dc73c_15 e
example : tests check_eec87d4dc73c_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第十七条（节选）　公共场所和公用设施应当按照国家和省的有关规定，设置统一的公共信息标志。
依明示要求办理
-/
def check_69bcf05b0150_17 : Rule := ⟨"公共场所和公用设施", .instruction, "按照国家和省的有关规定", "设置统一的公共信息标志"⟩
theorem rule_69bcf05b0150_17 (e : Evidence) :
    review check_69bcf05b0150_17 e = .missing ↔ gap check_69bcf05b0150_17 e :=
  gap_iff check_69bcf05b0150_17 e
example : tests check_69bcf05b0150_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第十九条（节选）　地方各级人民政府和国有林业企业、事业单位应当根据实际需要，建立森林火灾专业扑救队伍，
根据实际情况办理
-/
def check_b96fa3783d71_19 : Rule := ⟨"地方各级人民政府和国有林业企业、事业单位", .circumstance, "根据实际需要", "建立森林火灾专业扑救队伍"⟩
theorem rule_b96fa3783d71_19 (e : Evidence) :
    review check_b96fa3783d71_19 e = .missing ↔ gap check_b96fa3783d71_19 e :=
  gap_iff check_b96fa3783d71_19 e
example : tests check_b96fa3783d71_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十七条（节选）　省、市（州）人民政府及其有关部门应当按照气象灾害防御规划，加强对下级人民政府及其有关部门气象灾害防御工作的管理和指导。
依明示要求办理
-/
def check_4be96bf117c6_17 : Rule := ⟨"省、市（州）人民政府及其有关部门", .instruction, "按照气象灾害防御规划", "加强对下级人民政府及其有关部门气象灾害防御工作的管理和指导"⟩
theorem rule_4be96bf117c6_17 (e : Evidence) :
    review check_4be96bf117c6_17 e = .missing ↔ gap check_4be96bf117c6_17 e :=
  gap_iff check_4be96bf117c6_17 e
example : tests check_4be96bf117c6_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十一条（节选）　地方各级人民政府、有关部门和单位应当根据本地降雨情况，定期组织开展各种排水设施检查，
根据实际情况办理
-/
def check_4be96bf117c6_21 : Rule := ⟨"地方各级人民政府、有关部门和单位", .circumstance, "根据本地降雨情况", "定期组织开展各种排水设施检查"⟩
theorem rule_4be96bf117c6_21 (e : Evidence) :
    review check_4be96bf117c6_21 e = .missing ↔ gap check_4be96bf117c6_21 e :=
  gap_iff check_4be96bf117c6_21 e
example : tests check_4be96bf117c6_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十三条（节选）　县级以上地方各级气象主管机构应当根据气象灾害防御的需要，组织气象台站及水行政、自然资源、生态环境、交通运输、农业农村、应急管理、林业草原等有关部门，
根据实际情况办理
-/
def check_4be96bf117c6_33 : Rule := ⟨"县级以上地方各级气象主管机构", .circumstance, "根据气象灾害防御的需要", "组织气象台站及水行政、自然资源、生态环境、交通运输、农业农村、应急管理、林业草原等有关部门"⟩
theorem rule_4be96bf117c6_33 (e : Evidence) :
    review check_4be96bf117c6_33 e = .missing ↔ gap check_4be96bf117c6_33 e :=
  gap_iff check_4be96bf117c6_33 e
example : tests check_4be96bf117c6_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第四十三条（节选）　县级以上地方各级气象主管机构和水行政、自然资源、农业农村、交通运输、应急管理、林业草原、能源等有关部门应当根据气象灾害发生的情况，加强对气象因素引发的水旱灾害、地质灾害、森林草原火灾等衍生、次生灾害的联合监测，
根据实际情况办理
-/
def check_4be96bf117c6_43 : Rule := ⟨"县级以上地方各级气象主管机构和水行政、自然资源、农业农村、交通运输、应急管理、林业草原、能源等有关部门", .circumstance, "根据气象灾害发生的情况", "加强对气象因素引发的水旱灾害、地质灾害、森林草原火灾等衍生、次生灾害的联合监测"⟩
theorem rule_4be96bf117c6_43 (e : Evidence) :
    review check_4be96bf117c6_43 e = .missing ↔ gap check_4be96bf117c6_43 e :=
  gap_iff check_4be96bf117c6_43 e
example : tests check_4be96bf117c6_43 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第四十二条（节选）　航务海事管理机构、航道管理机构应当按照各自职责，加强对航道、航标的管理、维护工作，
依明示要求办理
-/
def check_034771c40f9d_42 : Rule := ⟨"航务海事管理机构、航道管理机构", .instruction, "按照各自职责", "加强对航道、航标的管理、维护工作"⟩
theorem rule_034771c40f9d_42 (e : Evidence) :
    review check_034771c40f9d_42 e = .missing ↔ gap check_034771c40f9d_42 e :=
  gap_iff check_034771c40f9d_42 e
example : tests check_034771c40f9d_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第六条（节选）　县级以上地方人民政府发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、文化和旅游、应急管理、审计、乡村振兴、林草、档案等部门应当按照各自职责，做好水利工程的管理、监督、保护等相关工作。
依明示要求办理
-/
def check_1ef748246169_6 : Rule := ⟨"县级以上地方人民政府发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、文化和旅游、应急管理、审计、乡村振兴、林草、档案等部门", .instruction, "按照各自职责", "做好水利工程的管理、监督、保护等相关工作"⟩
theorem rule_1ef748246169_6 (e : Evidence) :
    review check_1ef748246169_6 e = .missing ↔ gap check_1ef748246169_6 e :=
  gap_iff check_1ef748246169_6 e
example : tests check_1ef748246169_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第十八条（节选）　水资源开发利用应当根据水资源时空分布及需水情况，遵循多源互济、蓄丰补枯的原则，
根据实际情况办理
-/
def check_f870708159c4_18 : Rule := ⟨"水资源开发利用", .circumstance, "根据水资源时空分布及需水情况", "遵循多源互济、蓄丰补枯的原则"⟩
theorem rule_f870708159c4_18 (e : Evidence) :
    review check_f870708159c4_18 e = .missing ↔ gap check_f870708159c4_18 e :=
  gap_iff check_f870708159c4_18 e
example : tests check_f870708159c4_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第五十一条（节选）　县级以上地方人民政府应当根据水生态环境保护需要，组织林业草原、水行政、生态环境、自然资源、农业农村等主管部门，
根据实际情况办理
-/
def check_faf4e3e98b56_51 : Rule := ⟨"县级以上地方人民政府", .circumstance, "根据水生态环境保护需要", "组织林业草原、水行政、生态环境、自然资源、农业农村等主管部门"⟩
theorem rule_faf4e3e98b56_51 (e : Evidence) :
    review check_faf4e3e98b56_51 e = .missing ↔ gap check_faf4e3e98b56_51 e :=
  gap_iff check_faf4e3e98b56_51 e
example : tests check_faf4e3e98b56_51 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十条（节选）　省、自治州、县人民政府应当按照泸沽湖保护和科学利用专项规划的要求，统筹推进减污、降碳、扩绿、增长，
依明示要求办理
-/
def check_1c156a77d699_40 : Rule := ⟨"省、自治州、县人民政府", .instruction, "按照泸沽湖保护和科学利用专项规划的要求", "统筹推进减污、降碳、扩绿、增长"⟩
theorem rule_1c156a77d699_40 (e : Evidence) :
    review check_1c156a77d699_40 e = .missing ↔ gap check_1c156a77d699_40 e :=
  gap_iff check_1c156a77d699_40 e
example : tests check_1c156a77d699_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十条（节选）　从事生产加工和销售、餐饮、休闲娱乐等服务的个体工商户应当根据生产经营特点，加强本场所用火、用电、用油、用气以及仓储物品的消防安全管理，
根据实际情况办理
-/
def check_f0d06874fe7c_30 : Rule := ⟨"从事生产加工和销售、餐饮、休闲娱乐等服务的个体工商户", .circumstance, "根据生产经营特点", "加强本场所用火、用电、用油、用气以及仓储物品的消防安全管理"⟩
theorem rule_f0d06874fe7c_30 (e : Evidence) :
    review check_f0d06874fe7c_30 e = .missing ↔ gap check_f0d06874fe7c_30 e :=
  gap_iff check_f0d06874fe7c_30 e
example : tests check_f0d06874fe7c_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第五条（节选）　港口所在地的县级以上人民政府的发展和改革、国土资源、城乡建设、水利、环境保护、安全生产监督管理、公安、工商等相关部门，应当依照各自的职责，依法负责港口管理的相关工作。
依明示要求办理
-/
def check_23adc7135764_5 : Rule := ⟨"港口所在地的县级以上人民政府的发展和改革、国土资源、城乡建设、水利、环境保护、安全生产监督管理、公安、工商等相关部门，", .instruction, "依照各自的职责", "依法负责港口管理的相关工作"⟩
theorem rule_23adc7135764_5 (e : Evidence) :
    review check_23adc7135764_5 e = .missing ↔ gap check_23adc7135764_5 e :=
  gap_iff check_23adc7135764_5 e
example : tests check_23adc7135764_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五十五条（节选）　有关部门应当按照个人信息、商业秘密和社会公共利益保护等方面法律、法规的规定，保护数据信息的安全。
依明示要求办理
-/
def check_8e0aa98900ac_55 : Rule := ⟨"有关部门", .instruction, "按照个人信息、商业秘密和社会公共利益保护等方面法律、法规的规定", "保护数据信息的安全"⟩
theorem rule_8e0aa98900ac_55 (e : Evidence) :
    review check_8e0aa98900ac_55 e = .missing ↔ gap check_8e0aa98900ac_55 e :=
  gap_iff check_8e0aa98900ac_55 e
example : tests check_8e0aa98900ac_55 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第二十四条（节选）　地方人民政府及其有关部门应当结合本地、本部门、本系统实际，制定社会稳定风险评估办法并组织实施。
结合特定情况办理
-/
def check_626c251a338b_24 : Rule := ⟨"地方人民政府及其有关部门", .consider, "结合本地、本部门、本系统实际", "制定社会稳定风险评估办法并组织实施"⟩
theorem rule_626c251a338b_24 (e : Evidence) :
    review check_626c251a338b_24 e = .missing ↔ gap check_626c251a338b_24 e :=
  gap_iff check_626c251a338b_24 e
example : tests check_626c251a338b_24 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第五条（节选）　国家机关、社会团体、企业事业单位和其他组织应当按照各自职责，做好老年人权益保障工作。
依明示要求办理
-/
def check_8a406e4094cf_5 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .instruction, "按照各自职责", "做好老年人权益保障工作"⟩
theorem rule_8a406e4094cf_5 (e : Evidence) :
    review check_8a406e4094cf_5 e = .missing ↔ gap check_8a406e4094cf_5 e :=
  gap_iff check_8a406e4094cf_5 e
example : tests check_8a406e4094cf_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第六条（节选）　水源所在地的县（市、区）人民政府应当根据老鹰水库饮用水水源保护专项规划，组织有关行政主管部门制定具体实施方案，
依明示要求办理
-/
def check_e9444439b58a_6 : Rule := ⟨"水源所在地的县（市、区）人民政府", .instruction, "根据老鹰水库饮用水水源保护专项规划", "组织有关行政主管部门制定具体实施方案"⟩
theorem rule_e9444439b58a_6 (e : Evidence) :
    review check_e9444439b58a_6 e = .missing ↔ gap check_e9444439b58a_6 e :=
  gap_iff check_e9444439b58a_6 e
example : tests check_e9444439b58a_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省防灾避险人员安全转移若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b
原文节选
第八条（节选）　县级以上地方人民政府及其自然资源、交通运输、水行政、应急管理等部门、乡（镇）人民政府、街道办事处应当按照各自职责，加强防灾避险宣传、安全教育和心理健康指导，
依明示要求办理
-/
def check_56826fc4c561_8 : Rule := ⟨"县级以上地方人民政府及其自然资源、交通运输、水行政、应急管理等部门、乡（镇）人民政府、街道办事处", .instruction, "按照各自职责", "加强防灾避险宣传、安全教育和心理健康指导"⟩
theorem rule_56826fc4c561_8 (e : Evidence) :
    review check_56826fc4c561_8 e = .missing ↔ gap check_56826fc4c561_8 e :=
  gap_iff check_56826fc4c561_8 e
example : tests check_56826fc4c561_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第十一条（节选）　对坡度大、零星分散、水资源不足等建设高标准农田难度较大的耕地，县级以上地方人民政府应当根据实际情况，合理规划建设内容，
根据实际情况办理
-/
def check_fb28649ae4bb_11 : Rule := ⟨"对坡度大、零星分散、水资源不足等建设高标准农田难度较大的耕地，县级以上地方人民政府", .circumstance, "根据实际情况", "合理规划建设内容"⟩
theorem rule_fb28649ae4bb_11 (e : Evidence) :
    review check_fb28649ae4bb_11 e = .missing ↔ gap check_fb28649ae4bb_11 e :=
  gap_iff check_fb28649ae4bb_11 e
example : tests check_fb28649ae4bb_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第十二条（节选）　县（市、区）人民政府农业农村主管部门应当根据高标准农田建设规划，开展拟建项目储备，
依明示要求办理
-/
def check_fb28649ae4bb_12 : Rule := ⟨"县（市、区）人民政府农业农村主管部门", .instruction, "根据高标准农田建设规划", "开展拟建项目储备"⟩
theorem rule_fb28649ae4bb_12 (e : Evidence) :
    review check_fb28649ae4bb_12 e = .missing ↔ gap check_fb28649ae4bb_12 e :=
  gap_iff check_fb28649ae4bb_12 e
example : tests check_fb28649ae4bb_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十五条（节选）　东部新区应当按照以水定城、以水定地、以水定人、以水定产的要求，实行水资源刚性约束制度，
依明示要求办理
-/
def check_422eb1c415b2_45 : Rule := ⟨"东部新区", .instruction, "按照以水定城、以水定地、以水定人、以水定产的要求", "实行水资源刚性约束制度"⟩
theorem rule_422eb1c415b2_45 (e : Evidence) :
    review check_422eb1c415b2_45 e = .missing ↔ gap check_422eb1c415b2_45 e :=
  gap_iff check_422eb1c415b2_45 e
example : tests check_422eb1c415b2_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
