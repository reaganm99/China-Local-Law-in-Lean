import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十二条（节选）　省人民政府应当依照本条例第十一条的规定，设置保护标志和保护范围界桩，其他单位和个人不得擅自移动和损毁。
义务和禁令分句分别核对
-/
def check_5c4892e7d977_12 : Rule :=
  ⟨⟨"省人民政府", .duty, "依照本条例第十一条的规定，设置保护标志和保护范围界桩"⟩, ⟨"其他单位和个人", .ban, "擅自移动和损毁"⟩⟩
theorem rule_5c4892e7d977_12 (a b : Evidence) :
    verified check_5c4892e7d977_12.first a (review check_5c4892e7d977_12 a b).1 ∧
    verified check_5c4892e7d977_12.second b (review check_5c4892e7d977_12 a b).2 :=
  verified_pair check_5c4892e7d977_12 a b
example : tests check_5c4892e7d977_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第十五条（节选）　从事产品质量评测、产品质量比较的社会组织和个人，应当客观准确的反映被评测、比较产品的质量，不得弄虚作假，误导消费者进行消费。
义务和禁令分句分别核对
-/
def check_23e5babcda3f_15 : Rule :=
  ⟨⟨"从事产品质量评测、产品质量比较的社会组织和个人，", .duty, "客观准确的反映被评测、比较产品的质量"⟩, ⟨"", .ban, "弄虚作假，误导消费者进行消费"⟩⟩
theorem rule_23e5babcda3f_15 (a b : Evidence) :
    verified check_23e5babcda3f_15.first a (review check_23e5babcda3f_15 a b).1 ∧
    verified check_23e5babcda3f_15.second b (review check_23e5babcda3f_15 a b).2 :=
  verified_pair check_23e5babcda3f_15 a b
example : tests check_23e5babcda3f_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第十三条（节选）　电力用户可以对其专用供电设施自行维护管理，也可以与供电企业签订运行维护协议，委托供电企业实施有偿维护管理。
选项和选项分句分别核对
-/
def check_ceb74e470c72_13 : Rule :=
  ⟨⟨"电力用户", .option, "对其专用供电设施自行维护管理"⟩, ⟨"也", .option, "与供电企业签订运行维护协议，委托供电企业实施有偿维护管理"⟩⟩
theorem rule_ceb74e470c72_13 (a b : Evidence) :
    verified check_ceb74e470c72_13.first a (review check_ceb74e470c72_13 a b).1 ∧
    verified check_ceb74e470c72_13.second b (review check_ceb74e470c72_13 a b).2 :=
  verified_pair check_ceb74e470c72_13 a b
example : tests check_ceb74e470c72_13 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十七条（节选）　公众认为正在实施的地方性法规与上位法不一致，或者明显不适应经济社会发展要求的，可以依法向地方性法规制定机关提出修改、废止的建议，地方性法规制定机关应当依法进行处理。
选项和义务分句分别核对
-/
def check_cd1a8c50214a_17 : Rule :=
  ⟨⟨"公众认为正在实施的地方性法规与上位法不一致，或者明显不适应经济社会发展要求的，", .option, "依法向地方性法规制定机关提出修改、废止的建议"⟩, ⟨"地方性法规制定机关", .duty, "依法进行处理"⟩⟩
theorem rule_cd1a8c50214a_17 (a b : Evidence) :
    verified check_cd1a8c50214a_17.first a (review check_cd1a8c50214a_17 a b).1 ∧
    verified check_cd1a8c50214a_17.second b (review check_cd1a8c50214a_17 a b).2 :=
  verified_pair check_cd1a8c50214a_17 a b
example : tests check_cd1a8c50214a_17 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十一条（节选）　公共图书馆应当通过其网站、新媒体平台、馆区显著位置公示或者其他方式向社会公告本馆的服务内容、开放时间、借阅规则、收费项目及标准等事项；因故闭馆或者更改开放时间的，除遇不可抗力外，应当提前公告。
义务和义务分句分别核对
-/
def check_096982c4a34c_31 : Rule :=
  ⟨⟨"公共图书馆", .duty, "通过其网站、新媒体平台、馆区显著位置公示或者其他方式向社会公告本馆的服务内容、开放时间、借阅规则、收费项目及标准等事项"⟩, ⟨"因故闭馆或者更改开放时间的，除遇不可抗力外，", .duty, "提前公告"⟩⟩
theorem rule_096982c4a34c_31 (a b : Evidence) :
    verified check_096982c4a34c_31.first a (review check_096982c4a34c_31 a b).1 ∧
    verified check_096982c4a34c_31.second b (review check_096982c4a34c_31 a b).2 :=
  verified_pair check_096982c4a34c_31 a b
example : tests check_096982c4a34c_31 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四十六条（节选）　在公路、公路用地范围、公路建筑控制区实施应当取得交通运输主管部门、其他有关部门许可的施工作业等行为，应当按照许可的方案、计划、施工图纸以及交通运输主管部门等相关部门的监管要求实施。
义务和义务分句分别核对
-/
def check_85b302223cfa_46 : Rule :=
  ⟨⟨"在公路、公路用地范围、公路建筑控制区实施", .duty, "取得交通运输主管部门、其他有关部门许可的施工作业等行为"⟩, ⟨"", .duty, "按照许可的方案、计划、施工图纸以及交通运输主管部门等相关部门的监管要求实施"⟩⟩
theorem rule_85b302223cfa_46 (a b : Evidence) :
    verified check_85b302223cfa_46.first a (review check_85b302223cfa_46 a b).1 ∧
    verified check_85b302223cfa_46.second b (review check_85b302223cfa_46 a b).2 :=
  verified_pair check_85b302223cfa_46 a b
example : tests check_85b302223cfa_46 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当引导、支持农民和农业生产经营组织自主选择优良品种，任何单位和个人不得强迫农民和农业生产经营组织购买、种植其指定的品种。
义务和禁令分句分别核对
-/
def check_3f8c023d0159_23 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .duty, "引导、支持农民和农业生产经营组织自主选择优良品种"⟩, ⟨"任何单位和个人", .ban, "强迫农民和农业生产经营组织购买、种植其指定的品种"⟩⟩
theorem rule_3f8c023d0159_23 (a b : Evidence) :
    verified check_3f8c023d0159_23.first a (review check_3f8c023d0159_23 a b).1 ∧
    verified check_3f8c023d0159_23.second b (review check_3f8c023d0159_23 a b).2 :=
  verified_pair check_3f8c023d0159_23 a b
example : tests check_3f8c023d0159_23 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三十七条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_261e897a005c_37 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_261e897a005c_37 (a b : Evidence) :
    verified check_261e897a005c_37.first a (review check_261e897a005c_37 a b).1 ∧
    verified check_261e897a005c_37.second b (review check_261e897a005c_37 a b).2 :=
  verified_pair check_261e897a005c_37 a b
example : tests check_261e897a005c_37 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第十六条（节选）　企业、事业单位、社会组织辞退担任工会委员职务的职工，应当事先征求同级工会的意见；辞退担任工会主席或者副主席职务的职工，应当事先征得本级工会和上一级工会的同意。
义务和义务分句分别核对
-/
def check_78619d819541_16 : Rule :=
  ⟨⟨"企业、事业单位、社会组织辞退担任工会委员职务的职工，", .duty, "事先征求同级工会的意见"⟩, ⟨"辞退担任工会主席或者副主席职务的职工，", .duty, "事先征得本级工会和上一级工会的同意"⟩⟩
theorem rule_78619d819541_16 (a b : Evidence) :
    verified check_78619d819541_16.first a (review check_78619d819541_16 a b).1 ∧
    verified check_78619d819541_16.second b (review check_78619d819541_16 a b).2 :=
  verified_pair check_78619d819541_16 a b
example : tests check_78619d819541_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十七条（节选）　上级工会有权对下级工会所在的用人单位拨缴工会经费的情况进行检查，有关部门应当予以协助。
权利和义务分句分别核对
-/
def check_78619d819541_37 : Rule :=
  ⟨⟨"上级工会", .right, "对下级工会所在的用人单位拨缴工会经费的情况进行检查"⟩, ⟨"有关部门", .duty, "予以协助"⟩⟩
theorem rule_78619d819541_37 (a b : Evidence) :
    verified check_78619d819541_37.first a (review check_78619d819541_37 a b).1 ∧
    verified check_78619d819541_37.second b (review check_78619d819541_37 a b).2 :=
  verified_pair check_78619d819541_37 a b
example : tests check_78619d819541_37 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第十二条（节选）　申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请书后，可以通知有关机关或者单位同集会、游行、示威的负责人协商解决问题，并可以将申请举行时间推迟五日。
选项和选项分句分别核对
-/
def check_2076942d25df_12 : Rule :=
  ⟨⟨"申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请书后，", .option, "通知有关机关或者单位同集会、游行、示威的负责人协商解决问题"⟩, ⟨"并", .option, "将申请举行时间推迟五日"⟩⟩
theorem rule_2076942d25df_12 (a b : Evidence) :
    verified check_2076942d25df_12.first a (review check_2076942d25df_12 a b).1 ∧
    verified check_2076942d25df_12.second b (review check_2076942d25df_12 a b).2 :=
  verified_pair check_2076942d25df_12 a b
example : tests check_2076942d25df_12 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第三十条（节选）　经营者提供商品或者服务，应当按照国家有关规定或者商业惯例，向消费者出具发票等购货凭证、服务单据；消费者索要发票等购货凭证或者服务单据的，经营者应当出具。
义务和义务分句分别核对
-/
def check_f0d85173c229_30 : Rule :=
  ⟨⟨"经营者提供商品或者服务，", .duty, "按照国家有关规定或者商业惯例，向消费者出具发票等购货凭证、服务单据"⟩, ⟨"消费者索要发票等购货凭证或者服务单据的，经营者", .duty, "出具"⟩⟩
theorem rule_f0d85173c229_30 (a b : Evidence) :
    verified check_f0d85173c229_30.first a (review check_f0d85173c229_30 a b).1 ∧
    verified check_f0d85173c229_30.second b (review check_f0d85173c229_30 a b).2 :=
  verified_pair check_f0d85173c229_30 a b
example : tests check_f0d85173c229_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第十一条（节选）　有关部门依法查获的假冒商标烟草制品，应当交由烟草专卖行政主管部门按照国家有关规定公开销毁，禁止以任何方式销售。
义务和禁令分句分别核对
-/
def check_a0dd52356138_11 : Rule :=
  ⟨⟨"有关部门依法查获的假冒商标烟草制品，", .duty, "交由烟草专卖行政主管部门按照国家有关规定公开销毁"⟩, ⟨"", .ban, "以任何方式销售"⟩⟩
theorem rule_a0dd52356138_11 (a b : Evidence) :
    verified check_a0dd52356138_11.first a (review check_a0dd52356138_11 a b).1 ∧
    verified check_a0dd52356138_11.second b (review check_a0dd52356138_11 a b).2 :=
  verified_pair check_a0dd52356138_11 a b
example : tests check_a0dd52356138_11 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第二十四条（节选）　主席团由职工代表大会选举产生，主席团成员中一线职工、技术人员、中层管理人员应当不少于总数的百分之五十，女职工代表应当占适当比例。
义务和义务分句分别核对
-/
def check_90463e8bf2b2_24 : Rule :=
  ⟨⟨"主席团由职工代表大会选举产生，主席团成员中一线职工、技术人员、中层管理人员", .duty, "不少于总数的百分之五十"⟩, ⟨"女职工代表", .duty, "占适当比例"⟩⟩
theorem rule_90463e8bf2b2_24 (a b : Evidence) :
    verified check_90463e8bf2b2_24.first a (review check_90463e8bf2b2_24 a b).1 ∧
    verified check_90463e8bf2b2_24.second b (review check_90463e8bf2b2_24 a b).2 :=
  verified_pair check_90463e8bf2b2_24 a b
example : tests check_90463e8bf2b2_24 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第三十二条（节选）　县（市、区）人民政府应当积极探索和总结推广高标准农田管护有效模式，可以将高标准农田建设管护员纳入村级公益性设施共管共享岗位管理，通过购买服务委托管护、专职管护员网格化精细化管护、引入专业化市场化主体管护等，提升管护水平。
义务和选项分句分别核对
-/
def check_49d6357abb60_32 : Rule :=
  ⟨⟨"县（市、区）人民政府", .duty, "积极探索和总结推广高标准农田管护有效模式"⟩, ⟨"", .option, "将高标准农田建设管护员纳入村级公益性设施共管共享岗位管理，通过购买服务委托管护、专职管护员网格化精细化管护、引入专业化市场化主体管护等，提升管护水平"⟩⟩
theorem rule_49d6357abb60_32 (a b : Evidence) :
    verified check_49d6357abb60_32.first a (review check_49d6357abb60_32 a b).1 ∧
    verified check_49d6357abb60_32.second b (review check_49d6357abb60_32 a b).2 :=
  verified_pair check_49d6357abb60_32 a b
example : tests check_49d6357abb60_32 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
