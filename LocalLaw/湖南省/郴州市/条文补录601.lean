import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第十四条（节选）　从外地携犬进入本市的，应当持有效的犬只免疫证明，并遵守本市养犬管理规定。
条件下的两项义务
-/
def check_72061826798d_14 : Branch := ⟨.dd, "从外地携犬进入本市的", "", "持有效的犬只免疫证明", "遵守本市养犬管理规定"⟩
theorem rule_72061826798d_14 (e) :
    evaluate check_72061826798d_14 e = .opposed ↔ Violated check_72061826798d_14 e :=
  conflict_iff _ _
example : tests check_72061826798d_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第七条（节选）　确需改变的，应当依法向自然资源和规划管理部门申请；
分句条件义务
-/
def check_c4557adc36ee_7 : Branch := ⟨.d, "确需改变的", "", "依法向自然资源和规划管理部门申请", ""⟩
theorem rule_c4557adc36ee_7 (e) :
    evaluate check_c4557adc36ee_7 e = .opposed ↔ Violated check_c4557adc36ee_7 e :=
  conflict_iff _ _
example : tests check_c4557adc36ee_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第十八条（节选）　发现有哄抬物价、欺行霸市等违反经营秩序行为的，应当及时报告相关行政主管部门。
分句条件义务
-/
def check_c4557adc36ee_18 : Branch := ⟨.d, "发现有哄抬物价、欺行霸市等违反经营秩序行为的", "", "及时报告相关行政主管部门", ""⟩
theorem rule_c4557adc36ee_18 (e) :
    evaluate check_c4557adc36ee_18 e = .opposed ↔ Violated check_c4557adc36ee_18 e :=
  conflict_iff _ _
example : tests check_c4557adc36ee_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第十三条（节选）　建设单位在房屋建筑工程交付使用或者办理物业承接验收手续时，应当向房屋受让人、物业服务企业、乡、镇人民政府或者街道办事处移交房屋质量保证书、房屋使用说明书和物业管理所需的工程技术资料等有关资料，书面告知房屋的基本情况、建设指标、设计合理使用年限、装饰装修限制、使用与维护保养要求、保修范围和期限等事项。
分句条件义务
-/
def check_f75dcba1fc6f_13 : Branch := ⟨.d, "建设单位在房屋建筑工程交付使用或者办理物业承接验收手续时", "", "向房屋受让人、物业服务企业、乡、镇人民政府或者街道办事处移交房屋质量保证书、房屋使用说明书和物业管理所需的工程技术资料等有关资料，书面告知房屋的基本情况、建设指标、设计合理使用年限、装饰装修限制、使用与维护保养要求、保修范围和期限等事项", ""⟩
theorem rule_f75dcba1fc6f_13 (e) :
    evaluate check_f75dcba1fc6f_13 e = .opposed ↔ Violated check_f75dcba1fc6f_13 e :=
  conflict_iff _ _
example : tests check_f75dcba1fc6f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第十六条（节选）　装饰装修企业承接房屋装饰装修工程的，应当在装饰装修房屋显著位置张贴装饰装修告示，将装饰装修企业及其负责人名称、装修设计方案、工期和施工时段等内容予以公示。
分句条件义务
-/
def check_f75dcba1fc6f_16 : Branch := ⟨.d, "装饰装修企业承接房屋装饰装修工程的", "", "在装饰装修房屋显著位置张贴装饰装修告示，将装饰装修企业及其负责人名称、装修设计方案、工期和施工时段等内容予以公示", ""⟩
theorem rule_f75dcba1fc6f_16 (e) :
    evaluate check_f75dcba1fc6f_16 e = .opposed ↔ Violated check_f75dcba1fc6f_16 e :=
  conflict_iff _ _
example : tests check_f75dcba1fc6f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第二十九条（节选）　危险房屋是异产毗连房屋的，各房屋安全责任人应当按照国家有关规定，共同履行治理责任。
分句条件义务
-/
def check_f75dcba1fc6f_29 : Branch := ⟨.d, "危险房屋是异产毗连房屋的", "各房屋安全责任人", "按照国家有关规定，共同履行治理责任", ""⟩
theorem rule_f75dcba1fc6f_29 (e) :
    evaluate check_f75dcba1fc6f_29 e = .opposed ↔ Violated check_f75dcba1fc6f_29 e :=
  conflict_iff _ _
example : tests check_f75dcba1fc6f_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第九条（节选）　《苏仙岭―万华岩风景名胜区详细规划》确需修改的，应当报原审批机关批准，并报市人民代表大会常务委员会备案。
条件下的两项义务
-/
def check_2e11101802d3_9 : Branch := ⟨.dd, "《苏仙岭―万华岩风景名胜区详细规划》确需修改的", "", "报原审批机关批准", "报市人民代表大会常务委员会备案"⟩
theorem rule_2e11101802d3_9 (e) :
    evaluate check_2e11101802d3_9 e = .opposed ↔ Violated check_2e11101802d3_9 e :=
  conflict_iff _ _
example : tests check_2e11101802d3_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
