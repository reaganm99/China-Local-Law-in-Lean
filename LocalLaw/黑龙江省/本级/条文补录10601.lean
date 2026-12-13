import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第九条（节选）　专门委员会主任委员、副主任委员和委员人选，由省人民代表大会主席团在代表中提名，大会通过。
明列事项的承办核对
-/
def check_0637f9d1bc83_9 : Rule :=
  ⟨"专门委员会主任委员、副主任委员和委员人选", .matter, "省人民代表大会主席团在代表中提名，大会通过"⟩
theorem rule_0637f9d1bc83_9 (e : Evidence) :
    review check_0637f9d1bc83_9 e = .recorded ↔ e.scope check_0637f9d1bc83_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0637f9d1bc83_9 e = .yes ∧ e.office check_0637f9d1bc83_9.handling = .yes ∧
      e.action check_0637f9d1bc83_9.handling = .yes :=
  recorded_iff check_0637f9d1bc83_9 e
example : tests check_0637f9d1bc83_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十五条（节选）　常务委员会会议第二次审议时，由法制委员会向全体会议作修改情况的汇报并提出草案修改稿。
所列场合的承办核对
-/
def check_56ec4f7d4708_65 : Rule :=
  ⟨"常务委员会会议第二次审议时", .atOccasion, "法制委员会向全体会议作修改情况的汇报并提出草案修改稿"⟩
theorem rule_56ec4f7d4708_65 (e : Evidence) :
    review check_56ec4f7d4708_65 e = .recorded ↔ e.scope check_56ec4f7d4708_65.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_56ec4f7d4708_65 e = .yes ∧ e.office check_56ec4f7d4708_65.handling = .yes ∧
      e.action check_56ec4f7d4708_65.handling = .yes :=
  recorded_iff check_56ec4f7d4708_65 e
example : tests check_56ec4f7d4708_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十六条（节选）　分组会议审议后，由法制委员会向全体会议提出审议结果的报告和草案表决稿。
所列节点之后的承办核对
-/
def check_56ec4f7d4708_66 : Rule :=
  ⟨"分组会议审议后", .later, "法制委员会向全体会议提出审议结果的报告和草案表决稿"⟩
theorem rule_56ec4f7d4708_66 (e : Evidence) :
    review check_56ec4f7d4708_66 e = .recorded ↔ e.scope check_56ec4f7d4708_66.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_56ec4f7d4708_66 e = .yes ∧ e.office check_56ec4f7d4708_66.handling = .yes ∧
      e.action check_56ec4f7d4708_66.handling = .yes :=
  recorded_iff check_56ec4f7d4708_66 e
example : tests check_56ec4f7d4708_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十条（节选）　在省人民代表大会闭会期间，省人大常委会主任因为健康情况不能工作或者缺位时，由省人大常委会根据主任会议提名，在常委会副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止。
所列场合的承办核对
-/
def check_95416d903dba_10 : Rule :=
  ⟨"在省人民代表大会闭会期间，省人大常委会主任因为健康情况不能工作或者缺位时", .atOccasion, "省人大常委会根据主任会议提名，在常委会副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止"⟩
theorem rule_95416d903dba_10 (e : Evidence) :
    review check_95416d903dba_10 e = .recorded ↔ e.scope check_95416d903dba_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_95416d903dba_10 e = .yes ∧ e.office check_95416d903dba_10.handling = .yes ∧
      e.action check_95416d903dba_10.handling = .yes :=
  recorded_iff check_95416d903dba_10 e
example : tests check_95416d903dba_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十四条（节选）　常务委员会开展专题询问时，由有关的专门委员会或者常务委员会工作部门具体组织实施。
所列场合的承办核对
-/
def check_7e6495edd671_44 : Rule :=
  ⟨"常务委员会开展专题询问时", .atOccasion, "有关的专门委员会或者常务委员会工作部门具体组织实施"⟩
theorem rule_7e6495edd671_44 (e : Evidence) :
    review check_7e6495edd671_44 e = .recorded ↔ e.scope check_7e6495edd671_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7e6495edd671_44 e = .yes ∧ e.office check_7e6495edd671_44.handling = .yes ∧
      e.action check_7e6495edd671_44.handling = .yes :=
  recorded_iff check_7e6495edd671_44 e
example : tests check_7e6495edd671_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十九条（节选）　经主席团决定不列入本次会议议程的议案，由主席团交有关的专门委员会在省人民代表大会闭会后审议。
明列事项的承办核对
-/
def check_812790524f39_39 : Rule :=
  ⟨"经主席团决定不列入本次会议议程的议案", .matter, "主席团交有关的专门委员会在省人民代表大会闭会后审议"⟩
theorem rule_812790524f39_39 (e : Evidence) :
    review check_812790524f39_39 e = .recorded ↔ e.scope check_812790524f39_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_812790524f39_39 e = .yes ∧ e.office check_812790524f39_39.handling = .yes ∧
      e.action check_812790524f39_39.handling = .yes :=
  recorded_iff check_812790524f39_39 e
example : tests check_812790524f39_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十六条（节选）　省人民代表大会各专门委员会组成人员人选，由主席团在代表中提名。
明列事项的承办核对
-/
def check_812790524f39_46 : Rule :=
  ⟨"省人民代表大会各专门委员会组成人员人选", .matter, "主席团在代表中提名"⟩
theorem rule_812790524f39_46 (e : Evidence) :
    review check_812790524f39_46 e = .recorded ↔ e.scope check_812790524f39_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_812790524f39_46 e = .yes ∧ e.office check_812790524f39_46.handling = .yes ∧
      e.action check_812790524f39_46.handling = .yes :=
  recorded_iff check_812790524f39_46 e
example : tests check_812790524f39_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十三条（节选）　大会闭会期间提出辞职的，由主任会议将其辞职请求提请省人民代表大会常务委员会审议决定。
明示前提的承办核对
-/
def check_812790524f39_53 : Rule :=
  ⟨"大会闭会期间提出辞职的", .ifCase, "主任会议将其辞职请求提请省人民代表大会常务委员会审议决定"⟩
theorem rule_812790524f39_53 (e : Evidence) :
    review check_812790524f39_53 e = .recorded ↔ e.scope check_812790524f39_53.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_812790524f39_53 e = .yes ∧ e.office check_812790524f39_53.handling = .yes ∧
      e.action check_812790524f39_53.handling = .yes :=
  recorded_iff check_812790524f39_53 e
example : tests check_812790524f39_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十四条（节选）　职工代表大会所需工作经费，由企业、事业单位行政管理费列支。
明列事项的承办核对
-/
def check_6093593b1cdf_14 : Rule :=
  ⟨"职工代表大会所需工作经费", .matter, "企业、事业单位行政管理费列支"⟩
theorem rule_6093593b1cdf_14 (e : Evidence) :
    review check_6093593b1cdf_14 e = .recorded ↔ e.scope check_6093593b1cdf_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6093593b1cdf_14 e = .yes ∧ e.office check_6093593b1cdf_14.handling = .yes ∧
      e.action check_6093593b1cdf_14.handling = .yes :=
  recorded_iff check_6093593b1cdf_14 e
example : tests check_6093593b1cdf_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第三十条（节选）　物业管理委员会成立后满三年，仍未推动成立业主大会、选举产生业主委员会的，由街道办事处或者乡镇人民政府重新组建物业管理委员会。
明示前提的承办核对
-/
def check_e2ed5c52b1e0_30 : Rule :=
  ⟨"物业管理委员会成立后满三年，仍未推动成立业主大会、选举产生业主委员会的", .ifCase, "街道办事处或者乡镇人民政府重新组建物业管理委员会"⟩
theorem rule_e2ed5c52b1e0_30 (e : Evidence) :
    review check_e2ed5c52b1e0_30 e = .recorded ↔ e.scope check_e2ed5c52b1e0_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e2ed5c52b1e0_30 e = .yes ∧ e.office check_e2ed5c52b1e0_30.handling = .yes ∧
      e.action check_e2ed5c52b1e0_30.handling = .yes :=
  recorded_iff check_e2ed5c52b1e0_30 e
example : tests check_e2ed5c52b1e0_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十条（节选）　商品和服务的市场平均价格、平均差价率、平均利润率及其合理幅度，由市（行署）价格主管部门或者授权县（市）价格主管部门测定和规定，并定期公布，报省价格主管部门备案。
明列事项的承办核对
-/
def check_5381e953ac77_10 : Rule :=
  ⟨"商品和服务的市场平均价格、平均差价率、平均利润率及其合理幅度", .matter, "市（行署）价格主管部门或者授权县（市）价格主管部门测定和规定，并定期公布，报省价格主管部门备案"⟩
theorem rule_5381e953ac77_10 (e : Evidence) :
    review check_5381e953ac77_10 e = .recorded ↔ e.scope check_5381e953ac77_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5381e953ac77_10 e = .yes ∧ e.office check_5381e953ac77_10.handling = .yes ∧
      e.action check_5381e953ac77_10.handling = .yes :=
  recorded_iff check_5381e953ac77_10 e
example : tests check_5381e953ac77_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第三十四条（节选）　向社会开放的历史文化建筑的游客承载标准，由城市、县文物、城乡规划主管部门分别会同同级旅游主管部门制定，并向社会公布。
明列事项的承办核对
-/
def check_6a7768162515_34 : Rule :=
  ⟨"向社会开放的历史文化建筑的游客承载标准", .matter, "城市、县文物、城乡规划主管部门分别会同同级旅游主管部门制定，并向社会公布"⟩
theorem rule_6a7768162515_34 (e : Evidence) :
    review check_6a7768162515_34 e = .recorded ↔ e.scope check_6a7768162515_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6a7768162515_34 e = .yes ∧ e.office check_6a7768162515_34.handling = .yes ∧
      e.action check_6a7768162515_34.handling = .yes :=
  recorded_iff check_6a7768162515_34 e
example : tests check_6a7768162515_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第十四条（节选）　自用自管区域的冰雪需要外运的，由责任人自行装运或者委托其他运输企业装运。
明示前提的承办核对
-/
def check_b7c3712e1ee0_14 : Rule :=
  ⟨"自用自管区域的冰雪需要外运的", .ifCase, "责任人自行装运或者委托其他运输企业装运"⟩
theorem rule_b7c3712e1ee0_14 (e : Evidence) :
    review check_b7c3712e1ee0_14 e = .recorded ↔ e.scope check_b7c3712e1ee0_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b7c3712e1ee0_14 e = .yes ∧ e.office check_b7c3712e1ee0_14.handling = .yes ∧
      e.action check_b7c3712e1ee0_14.handling = .yes :=
  recorded_iff check_b7c3712e1ee0_14 e
example : tests check_b7c3712e1ee0_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十一条（节选）　单位招用的农民合同制工人连续工作满一年，本单位已缴纳失业保险费，劳动合同期满未续订或者提前解除合同的，由社会保险经办机构将单位为其缴纳的失业保险费作为生活补助金，一次性发给本人。
明示前提的承办核对
-/
def check_fe251720b6fc_31 : Rule :=
  ⟨"单位招用的农民合同制工人连续工作满一年，本单位已缴纳失业保险费，劳动合同期满未续订或者提前解除合同的", .ifCase, "社会保险经办机构将单位为其缴纳的失业保险费作为生活补助金，一次性发给本人"⟩
theorem rule_fe251720b6fc_31 (e : Evidence) :
    review check_fe251720b6fc_31 e = .recorded ↔ e.scope check_fe251720b6fc_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fe251720b6fc_31 e = .yes ∧ e.office check_fe251720b6fc_31.handling = .yes ∧
      e.action check_fe251720b6fc_31.handling = .yes :=
  recorded_iff check_fe251720b6fc_31 e
example : tests check_fe251720b6fc_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十二条（节选）　有关专门委员会或者常务委员会有关工作部门研究提出常务委员会年度执法检查建议，由办公厅（室）汇总审核，按程序报批后执行。
明列事项的承办核对
-/
def check_4c1bc09cc0a7_42 : Rule :=
  ⟨"有关专门委员会或者常务委员会有关工作部门研究提出常务委员会年度执法检查建议", .matter, "办公厅（室）汇总审核，按程序报批后执行"⟩
theorem rule_4c1bc09cc0a7_42 (e : Evidence) :
    review check_4c1bc09cc0a7_42 e = .recorded ↔ e.scope check_4c1bc09cc0a7_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4c1bc09cc0a7_42 e = .yes ∧ e.office check_4c1bc09cc0a7_42.handling = .yes ∧
      e.action check_4c1bc09cc0a7_42.handling = .yes :=
  recorded_iff check_4c1bc09cc0a7_42 e
example : tests check_4c1bc09cc0a7_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第十条（节选）　额木尔河、呼玛河、逊别拉河、讷谟尔河、乌裕尔河、通肯河、呼兰河、汤旺河、蚂蚁河、倭肯河、穆棱河、挠力河及其他跨市级行政区河流的流域综合规划，由省水行政主管部门会同省有关部门和有关市（地）人民政府（行署）编制，报省人民政府或者其授权的部门批准，并报国务院水行政主管部门备案。
明列事项的承办核对
-/
def check_abb45b412ec9_10 : Rule :=
  ⟨"额木尔河、呼玛河、逊别拉河、讷谟尔河、乌裕尔河、通肯河、呼兰河、汤旺河、蚂蚁河、倭肯河、穆棱河、挠力河及其他跨市级行政区河流的流域综合规划", .matter, "省水行政主管部门会同省有关部门和有关市（地）人民政府（行署）编制，报省人民政府或者其授权的部门批准，并报国务院水行政主管部门备案"⟩
theorem rule_abb45b412ec9_10 (e : Evidence) :
    review check_abb45b412ec9_10 e = .recorded ↔ e.scope check_abb45b412ec9_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_abb45b412ec9_10 e = .yes ∧ e.office check_abb45b412ec9_10.handling = .yes ∧
      e.action check_abb45b412ec9_10.handling = .yes :=
  recorded_iff check_abb45b412ec9_10 e
example : tests check_abb45b412ec9_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第四十八条（节选）　森林防火经费使用管理的具体办法以及森林防火补贴、补助的范围和标准，由省财政主管部门会同省林业主管部门在本条例实施后六个月内制定并公布。
明列事项的承办核对
-/
def check_ca5fde6b4452_48 : Rule :=
  ⟨"森林防火经费使用管理的具体办法以及森林防火补贴、补助的范围和标准", .matter, "省财政主管部门会同省林业主管部门在本条例实施后六个月内制定并公布"⟩
theorem rule_ca5fde6b4452_48 (e : Evidence) :
    review check_ca5fde6b4452_48 e = .recorded ↔ e.scope check_ca5fde6b4452_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ca5fde6b4452_48 e = .yes ∧ e.office check_ca5fde6b4452_48.handling = .yes ∧
      e.action check_ca5fde6b4452_48.handling = .yes :=
  recorded_iff check_ca5fde6b4452_48 e
example : tests check_ca5fde6b4452_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十三条（节选）　利用国家水利投资和企事业资金共同兴建的水利工程，由省水行政主管部门或其委托的单位负责管理。
明列事项的承办核对
-/
def check_8db6c6f9919e_13 : Rule :=
  ⟨"利用国家水利投资和企事业资金共同兴建的水利工程", .matter, "省水行政主管部门或其委托的单位负责管理"⟩
theorem rule_8db6c6f9919e_13 (e : Evidence) :
    review check_8db6c6f9919e_13 e = .recorded ↔ e.scope check_8db6c6f9919e_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8db6c6f9919e_13 e = .yes ∧ e.office check_8db6c6f9919e_13.handling = .yes ∧
      e.action check_8db6c6f9919e_13.handling = .yes :=
  recorded_iff check_8db6c6f9919e_13 e
example : tests check_8db6c6f9919e_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第二十五条（节选）　职工一方和用人单位经协商一致形成集体合同草案，由双方协商代表在集体合同草案文本上签字确认。
明列事项的承办核对
-/
def check_13379cd1c1cf_25 : Rule :=
  ⟨"职工一方和用人单位经协商一致形成集体合同草案", .matter, "双方协商代表在集体合同草案文本上签字确认"⟩
theorem rule_13379cd1c1cf_25 (e : Evidence) :
    review check_13379cd1c1cf_25 e = .recorded ↔ e.scope check_13379cd1c1cf_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_13379cd1c1cf_25 e = .yes ∧ e.office check_13379cd1c1cf_25.handling = .yes ∧
      e.action check_13379cd1c1cf_25.handling = .yes :=
  recorded_iff check_13379cd1c1cf_25 e
example : tests check_13379cd1c1cf_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
