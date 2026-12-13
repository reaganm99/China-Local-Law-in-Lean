import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8028d16fc
原文节选
第五条（节选）　本市下列事项，市人民政府应当向市人大常委会报告：（一）有关经济建设和社会发展的重大改革方案；（二）本市国民经济和社会发展年度计划外的重大建设项目；（三）社会主义精神文明建设的规划和重大部署；（四）同外国缔结友好城市；（五）人民群众普遍关心的其他重大问题。
按项核对办理要求
-/
def check_dc80effd8c9b_5 : Rule :=
  ⟨"本市下列事项，市人民政府应当向市人大常委会报告：", .duty, ["有关经济建设和社会发展的重大改革方案", "本市国民经济和社会发展年度计划外的重大建设项目", "社会主义精神文明建设的规划和重大部署", "同外国缔结友好城市", "人民群众普遍关心的其他重大问题"]⟩
theorem rule_dc80effd8c9b_5 (i : Nat) (e : Evidence) :
    review check_dc80effd8c9b_5 i e = positive check_dc80effd8c9b_5.mode ↔
    e.scope check_dc80effd8c9b_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc80effd8c9b_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc80effd8c9b_5 i e
example : tests check_dc80effd8c9b_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十三条（节选）　保护责任人按照下列规定确定：（一）老城、三山五园地区、三条文化带的保护责任人为所在地的区人民政府；（二）历史文化街区、名镇、名村和传统村落的保护责任人为所在地的街道办事处、乡镇人民政府；（三）历史建筑的所有权人为保护责任人，所有权人下落不明或者权属不明的，使用人为保护责任人；（四）保护对象单独设立保护管理单位的，该单位为保护责任人；（五）保护对象跨辖区的，由共同上一级人民政府指定保护责任人。
按项核对办理规定
-/
def check_dfbd274d6aa0_33 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["老城、三山五园地区、三条文化带的保护责任人为所在地的区人民政府", "历史文化街区、名镇、名村和传统村落的保护责任人为所在地的街道办事处、乡镇人民政府", "历史建筑的所有权人为保护责任人，所有权人下落不明或者权属不明的，使用人为保护责任人", "保护对象单独设立保护管理单位的，该单位为保护责任人", "保护对象跨辖区的，由共同上一级人民政府指定保护责任人"]⟩
theorem rule_dfbd274d6aa0_33 (i : Nat) (e : Evidence) :
    review check_dfbd274d6aa0_33 i e = positive check_dfbd274d6aa0_33.mode ↔
    e.scope check_dfbd274d6aa0_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dfbd274d6aa0_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dfbd274d6aa0_33 i e
example : tests check_dfbd274d6aa0_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十一条（节选）　市专利管理部门处理专利侵权纠纷，认定专利侵权行为成立并作出处理决定的，应当按照下列规定采取措施制止侵权行为：（一）侵权人制造专利侵权产品的，责令其立即停止制造行为、销毁制造侵权产品的专用设备、模具等生产工具，并不得销售、使用尚未售出的侵权产品或者以其他形式将其投放市场；（二）侵权人未经专利权人许可使用专利方法的，责令其立即停止使用行为、销毁实施专利方法的专用设备、模具等生产工具，并不得销售、使用尚未售出的依照专利方法所直接获得的侵权产品或者以其他形式将其投放市场；（三）侵权人销售专利侵权产品或者依照专利方法直接获得的侵权产品的，责令其立即停止销售行为，并不得使用尚未售出的侵权产品或者以其他形式将其投放市场；（四）侵权人许诺销售专利侵权产品或者依照专利方法直接获得的侵权产品的，责令其立即停止许诺销售侵权产品的行为、消除影响，并不得进行任何实际销售行为；（五）侵权人进口专利侵权产品或者依照专利方法直接获得的侵权产品，已经进入本市的，责令其不得销售、使用该侵权产品或者以其他形式将其投放市场；（六）侵权人以生产经营为目的使用专利侵权产品的，责令其立即停止使用行为；（七）制止侵权行为的其他必要措施。
按项核对办理要求
-/
def check_a8bf81800eda_11 : Rule :=
  ⟨"市专利管理部门处理专利侵权纠纷，认定专利侵权行为成立并作出处理决定的，应当按照下列规定采取措施制止侵权行为：", .duty, ["侵权人制造专利侵权产品的，责令其立即停止制造行为、销毁制造侵权产品的专用设备、模具等生产工具，并不得销售、使用尚未售出的侵权产品或者以其他形式将其投放市场", "侵权人未经专利权人许可使用专利方法的，责令其立即停止使用行为、销毁实施专利方法的专用设备、模具等生产工具，并不得销售、使用尚未售出的依照专利方法所直接获得的侵权产品或者以其他形式将其投放市场", "侵权人销售专利侵权产品或者依照专利方法直接获得的侵权产品的，责令其立即停止销售行为，并不得使用尚未售出的侵权产品或者以其他形式将其投放市场", "侵权人许诺销售专利侵权产品或者依照专利方法直接获得的侵权产品的，责令其立即停止许诺销售侵权产品的行为、消除影响，并不得进行任何实际销售行为", "侵权人进口专利侵权产品或者依照专利方法直接获得的侵权产品，已经进入本市的，责令其不得销售、使用该侵权产品或者以其他形式将其投放市场", "侵权人以生产经营为目的使用专利侵权产品的，责令其立即停止使用行为", "制止侵权行为的其他必要措施"]⟩
theorem rule_a8bf81800eda_11 (i : Nat) (e : Evidence) :
    review check_a8bf81800eda_11 i e = positive check_a8bf81800eda_11.mode ↔
    e.scope check_a8bf81800eda_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8bf81800eda_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a8bf81800eda_11 i e
example : tests check_a8bf81800eda_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十四条（节选）　市人大常委会会议审议任免案的时候，提请人或者其委托的人员应当到会说明情况，介绍拟任下列职务的人选同市人大常委会组成人员见面：（一）市人民代表大会专门委员会副主任委员和委员，市人大常委会副秘书长和各工作机构的主任、副主任。（二）市人民政府副市长和秘书长，市人民政府组成部门的局长、主任。（三）市监察委员会副主任、委员。（四）市高级人民法院副院长和市各中级人民法院、北京知识产权法院、北京金融法院、北京互联网法院的院长、副院长。（五）市人民检察院副检察长和市人民检察院各分院检察长、副检察长。
按项核对办理要求
-/
def check_95b0e28bf0f0_14 : Rule :=
  ⟨"市人大常委会会议审议任免案的时候，提请人或者其委托的人员应当到会说明情况，介绍拟任下列职务的人选同市人大常委会组成人员见面：", .duty, ["市人民代表大会专门委员会副主任委员和委员，市人大常委会副秘书长和各工作机构的主任、副主任", "市人民政府副市长和秘书长，市人民政府组成部门的局长、主任", "市监察委员会副主任、委员", "市高级人民法院副院长和市各中级人民法院、北京知识产权法院、北京金融法院、北京互联网法院的院长、副院长", "市人民检察院副检察长和市人民检察院各分院检察长、副检察长"]⟩
theorem rule_95b0e28bf0f0_14 (i : Nat) (e : Evidence) :
    review check_95b0e28bf0f0_14 i e = positive check_95b0e28bf0f0_14.mode ↔
    e.scope check_95b0e28bf0f0_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95b0e28bf0f0_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95b0e28bf0f0_14 i e
example : tests check_95b0e28bf0f0_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第四条（节选）　下列重大事项，应当由市人大常委会讨论、决定：（一）为保证宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定在本市遵守和执行的重大措施；（二）中共北京市委根据工作需要提出由市人大常委会讨论、决定的重大事项；（三）本市国民经济和社会发展规划、计划的调整；（四）市级预算的调整和市级决算；（五）本市城市总体规划的制定、修改；（六）授予市级荣誉称号；（七）加强本市民主法治建设的重大措施；（八）关系本市改革发展稳定大局和群众切身利益的重大改革举措；（九）本市重大民生工程；（十）本市重大建设项目；（十一）其他应当由市人大常委会讨论、决定的重大事项。
按项核对办理要求
-/
def check_e3ac9ceea7c0_4 : Rule :=
  ⟨"下列重大事项，应当由市人大常委会讨论、决定：", .duty, ["为保证宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定在本市遵守和执行的重大措施", "中共北京市委根据工作需要提出由市人大常委会讨论、决定的重大事项", "本市国民经济和社会发展规划、计划的调整", "市级预算的调整和市级决算", "本市城市总体规划的制定、修改", "授予市级荣誉称号", "加强本市民主法治建设的重大措施", "关系本市改革发展稳定大局和群众切身利益的重大改革举措", "本市重大民生工程", "本市重大建设项目", "其他应当由市人大常委会讨论、决定的重大事项"]⟩
theorem rule_e3ac9ceea7c0_4 (i : Nat) (e : Evidence) :
    review check_e3ac9ceea7c0_4 i e = positive check_e3ac9ceea7c0_4.mode ↔
    e.scope check_e3ac9ceea7c0_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3ac9ceea7c0_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e3ac9ceea7c0_4 i e
example : tests check_e3ac9ceea7c0_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十六条（节选）　常务委员会召开全体会议，听取下列报告：（一）关于本市国民经济和社会发展计划、预算执行情况报告，关于国民经济和社会发展五年规划纲要实施情况中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于国有资产管理情况的报告；（五）常务委员会执法检查组提出的执法检查报告；（六）专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（七）市人民政府、市高级人民法院、市人民检察院和常务委员会代表联络部门关于市人民代表大会会议代表建议、批评和意见办理情况的报告；（八）常务委员会法制工作机构关于备案审查工作情况的报告；（九）专题调研报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_69b9fa6a7fff_26 : Rule :=
  ⟨"常务委员会召开全体会议，听取下列报告：", .agenda, ["关于本市国民经济和社会发展计划、预算执行情况报告，关于国民经济和社会发展五年规划纲要实施情况中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于国有资产管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "市人民政府、市高级人民法院、市人民检察院和常务委员会代表联络部门关于市人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作机构关于备案审查工作情况的报告", "专题调研报告", "其他报告"]⟩
theorem rule_69b9fa6a7fff_26 (i : Nat) (e : Evidence) :
    review check_69b9fa6a7fff_26 i e = positive check_69b9fa6a7fff_26.mode ↔
    e.scope check_69b9fa6a7fff_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_69b9fa6a7fff_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_69b9fa6a7fff_26 i e
example : tests check_69b9fa6a7fff_26 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第十八条（节选）　有关专门委员会对对口部门预算草案进行预审查，重点审查下列内容：（一）部门预算与支出政策、部门职能及承担的重点工作、重大改革任务衔接匹配的情况；（二）部门各项收支全部纳入部门预算的情况；（三）部门加强资金资产统筹配置，盘活存量资源，结余结转资金使用的情况；（四）项目库建设情况，按照轻重缓急和项目成熟度次序安排项目预算情况，部门重点项目预算安排和绩效目标设立及事前评估、事后评价结果应用的情况；（五）政府采购、政府购买服务等情况；（六）审计查出问题整改落实情况等。
按项核对审议与决定事项
-/
def check_c1a93b6a9d2c_18 : Rule :=
  ⟨"有关专门委员会对对口部门预算草案进行预审查，重点审查下列内容：", .agenda, ["部门预算与支出政策、部门职能及承担的重点工作、重大改革任务衔接匹配的情况", "部门各项收支全部纳入部门预算的情况", "部门加强资金资产统筹配置，盘活存量资源，结余结转资金使用的情况", "项目库建设情况，按照轻重缓急和项目成熟度次序安排项目预算情况，部门重点项目预算安排和绩效目标设立及事前评估、事后评价结果应用的情况", "政府采购、政府购买服务等情况", "审计查出问题整改落实情况等"]⟩
theorem rule_c1a93b6a9d2c_18 (i : Nat) (e : Evidence) :
    review check_c1a93b6a9d2c_18 i e = positive check_c1a93b6a9d2c_18.mode ↔
    e.scope check_c1a93b6a9d2c_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1a93b6a9d2c_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1a93b6a9d2c_18 i e
example : tests check_c1a93b6a9d2c_18 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十一条（节选）　市人民政府有关部门应当在财政经济委员会对本年度计划执行情况和下年度计划草案初步方案进行初步审查时，按照要求提交下列材料：（一）本年度计划主要目标和任务完成情况、市人民代表大会决议贯彻落实情况、下年度计划主要目标及任务安排情况；（二）下年度计划草案初步方案；（三）本年度市政府投资计划执行情况的说明和下年度市政府投资计划初步安排；（四）初步审查需要的其他材料。
按项核对办理要求
-/
def check_c1a93b6a9d2c_21 : Rule :=
  ⟨"市人民政府有关部门应当在财政经济委员会对本年度计划执行情况和下年度计划草案初步方案进行初步审查时，按照要求提交下列材料：", .duty, ["本年度计划主要目标和任务完成情况、市人民代表大会决议贯彻落实情况、下年度计划主要目标及任务安排情况", "下年度计划草案初步方案", "本年度市政府投资计划执行情况的说明和下年度市政府投资计划初步安排", "初步审查需要的其他材料"]⟩
theorem rule_c1a93b6a9d2c_21 (i : Nat) (e : Evidence) :
    review check_c1a93b6a9d2c_21 i e = positive check_c1a93b6a9d2c_21.mode ↔
    e.scope check_c1a93b6a9d2c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1a93b6a9d2c_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1a93b6a9d2c_21 i e
example : tests check_c1a93b6a9d2c_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十六条（节选）　财政经济委员会对发展规划草案重点审查下列内容：（一）本五年发展规划实施情况和经济社会发展中存在的主要问题；（二）下一个五年发展规划编制的指导思想是否符合党中央、市委关于规划编制的要求，能够发挥未来五年发展蓝图和行动纲领的作用；（三）主要目标、指标，重大战略任务、重大政策举措、重大工程项目是否符合本市发展实际和发展阶段的基本特征，符合经济社会发展的客观规律，符合本市中长期发展战略目标，兼顾必要性和可行性；（四）主要政策取向是否符合党中央相关重大方针政策、决策部署和市委工作要求，是否切实可行，有利于推动经济社会高质量发展；（五）发展规划实施的保障。
按项核对审议与决定事项
-/
def check_c1a93b6a9d2c_26 : Rule :=
  ⟨"财政经济委员会对发展规划草案重点审查下列内容：", .agenda, ["本五年发展规划实施情况和经济社会发展中存在的主要问题", "下一个五年发展规划编制的指导思想是否符合党中央、市委关于规划编制的要求，能够发挥未来五年发展蓝图和行动纲领的作用", "主要目标、指标，重大战略任务、重大政策举措、重大工程项目是否符合本市发展实际和发展阶段的基本特征，符合经济社会发展的客观规律，符合本市中长期发展战略目标，兼顾必要性和可行性", "主要政策取向是否符合党中央相关重大方针政策、决策部署和市委工作要求，是否切实可行，有利于推动经济社会高质量发展", "发展规划实施的保障"]⟩
theorem rule_c1a93b6a9d2c_26 (i : Nat) (e : Evidence) :
    review check_c1a93b6a9d2c_26 i e = positive check_c1a93b6a9d2c_26.mode ↔
    e.scope check_c1a93b6a9d2c_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1a93b6a9d2c_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1a93b6a9d2c_26 i e
example : tests check_c1a93b6a9d2c_26 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十八条（节选）　财政经济委员会对本年度预算执行情况和下年度市级预算草案初步方案重点审查下列内容：（一）预算执行情况是否符合市人民代表大会预算决议的要求；（二）预算安排是否符合预算法和有关法律法规的规定，是否遵循勤俭节约、量入为出的原则，预算收入的测算及相关收支政策和拟采取的措施是否妥当、可行；（三）支出预算总量和结构安排是否符合党中央相关重大方针政策、决策部署和市委工作要求，财政支出政策是否可持续；（四）一般公共预算支出安排是否符合公共性和公益性的原则，其中用于对企业等非预算单位的补贴、奖励等支出，应当明确列示说明；（五）重点支出的预算编制是否保证了市人民政府确定的年度重点工作的需要，预算安排是否合理；（六）重大投资项目的预算编制是否细化、规范，项目的必要性是否符合本市的实际情况，是否符合发展规划的要求，绩效目标是否明确、可行，预算安排是否适当；（七）专项转移支付的预算编制是否规范、公平、合理，绩效目标与用途是否明确；（八）其他支出的预算编制是否合理、细化；（九）政府债务是否按照国家规定纳入预算管理，预算说明中是否全面、详细地报告了债务情况；（十）预算稳定调节基金的安排是否适当；（十一）其他重要问题。
按项核对审议与决定事项
-/
def check_c1a93b6a9d2c_28 : Rule :=
  ⟨"财政经济委员会对本年度预算执行情况和下年度市级预算草案初步方案重点审查下列内容：", .agenda, ["预算执行情况是否符合市人民代表大会预算决议的要求", "预算安排是否符合预算法和有关法律法规的规定，是否遵循勤俭节约、量入为出的原则，预算收入的测算及相关收支政策和拟采取的措施是否妥当、可行", "支出预算总量和结构安排是否符合党中央相关重大方针政策、决策部署和市委工作要求，财政支出政策是否可持续", "一般公共预算支出安排是否符合公共性和公益性的原则，其中用于对企业等非预算单位的补贴、奖励等支出，应当明确列示说明", "重点支出的预算编制是否保证了市人民政府确定的年度重点工作的需要，预算安排是否合理", "重大投资项目的预算编制是否细化、规范，项目的必要性是否符合本市的实际情况，是否符合发展规划的要求，绩效目标是否明确、可行，预算安排是否适当", "专项转移支付的预算编制是否规范、公平、合理，绩效目标与用途是否明确", "其他支出的预算编制是否合理、细化", "政府债务是否按照国家规定纳入预算管理，预算说明中是否全面、详细地报告了债务情况", "预算稳定调节基金的安排是否适当", "其他重要问题"]⟩
theorem rule_c1a93b6a9d2c_28 (i : Nat) (e : Evidence) :
    review check_c1a93b6a9d2c_28 i e = positive check_c1a93b6a9d2c_28.mode ↔
    e.scope check_c1a93b6a9d2c_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1a93b6a9d2c_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1a93b6a9d2c_28 i e
example : tests check_c1a93b6a9d2c_28 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第四十四条（节选）　财政经济委员会对发展规划、计划调整方案草案重点审查下列内容：（一）调整的依据；（二）调整的指标和任务以及调整的必要性、可行性；（三）完成调整后的指标和任务所采取措施的可行性。
按项核对审议与决定事项
-/
def check_c1a93b6a9d2c_44 : Rule :=
  ⟨"财政经济委员会对发展规划、计划调整方案草案重点审查下列内容：", .agenda, ["调整的依据", "调整的指标和任务以及调整的必要性、可行性", "完成调整后的指标和任务所采取措施的可行性"]⟩
theorem rule_c1a93b6a9d2c_44 (i : Nat) (e : Evidence) :
    review check_c1a93b6a9d2c_44 i e = positive check_c1a93b6a9d2c_44.mode ↔
    e.scope check_c1a93b6a9d2c_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1a93b6a9d2c_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1a93b6a9d2c_44 i e
example : tests check_c1a93b6a9d2c_44 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第四十五条（节选）　财政经济委员会对预算调整初步方案重点审查下列内容：（一）调整的依据；（二）调整的项目和数额以及调整的必要性、可行性；（三）调整的合规性和合理性；（四）收支平衡情况。
按项核对审议与决定事项
-/
def check_c1a93b6a9d2c_45 : Rule :=
  ⟨"财政经济委员会对预算调整初步方案重点审查下列内容：", .agenda, ["调整的依据", "调整的项目和数额以及调整的必要性、可行性", "调整的合规性和合理性", "收支平衡情况"]⟩
theorem rule_c1a93b6a9d2c_45 (i : Nat) (e : Evidence) :
    review check_c1a93b6a9d2c_45 i e = positive check_c1a93b6a9d2c_45.mode ↔
    e.scope check_c1a93b6a9d2c_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1a93b6a9d2c_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1a93b6a9d2c_45 i e
example : tests check_c1a93b6a9d2c_45 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第八条（节选）　市人民代表大会会议举行前，市人民代表大会常务委员会进行下列准备工作：（一）决定会议召开日期；（二）提出会议议程草案；（三）提出主席团和秘书长名单草案，提出需要临时设立的委员会的成员名单草案；（四）听取和审议市人民代表大会常务委员会代表资格审查委员会关于市人民代表大会代表资格的审查报告；（五）决定列席会议人员名单；（六）审议市人民代表大会常务委员会工作报告稿；（七）听取和审议市人民代表大会代表建议、批评和意见办理情况的报告；（八）会议的其他准备事项。
按项核对列明工作
-/
def check_0c0e9e376f6f_8 : Rule :=
  ⟨"市人民代表大会会议举行前，市人民代表大会常务委员会进行下列准备工作：", .task, ["决定会议召开日期", "提出会议议程草案", "提出主席团和秘书长名单草案，提出需要临时设立的委员会的成员名单草案", "听取和审议市人民代表大会常务委员会代表资格审查委员会关于市人民代表大会代表资格的审查报告", "决定列席会议人员名单", "审议市人民代表大会常务委员会工作报告稿", "听取和审议市人民代表大会代表建议、批评和意见办理情况的报告", "会议的其他准备事项"]⟩
theorem rule_0c0e9e376f6f_8 (i : Nat) (e : Evidence) :
    review check_0c0e9e376f6f_8 i e = positive check_0c0e9e376f6f_8.mode ↔
    e.scope check_0c0e9e376f6f_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c0e9e376f6f_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c0e9e376f6f_8 i e
example : tests check_0c0e9e376f6f_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第十七条（节选）　主席团第一次会议由市人民代表大会常务委员会主任或者主任委托的副主任召集，推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）会议日程；（二）副秘书长的人选；（三）大会发言人；（四）代表提出议案的截止时间；（五）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_0c0e9e376f6f_17 : Rule :=
  ⟨"主席团第一次会议由市人民代表大会常务委员会主任或者主任委托的副主任召集，推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["会议日程", "副秘书长的人选", "大会发言人", "代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_0c0e9e376f6f_17 (i : Nat) (e : Evidence) :
    review check_0c0e9e376f6f_17 i e = positive check_0c0e9e376f6f_17.mode ↔
    e.scope check_0c0e9e376f6f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c0e9e376f6f_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c0e9e376f6f_17 i e
example : tests check_0c0e9e376f6f_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二十九条（节选）　信访人可以就下列事项向本市各级人民代表大会及其常务委员会提出信访请求：（一）对本级人民代表大会及其常务委员会颁布的地方性法规，通过的决议、决定的意见和建议；（二）对本级人民政府的决定、制定的规范性文件的意见和建议；（三）对本级人民政府、人民法院、人民检察院工作的意见和建议；（四）对本级人民代表大会及其常务委员会选举、决定任命、批准任命的国家机关工作人员违法失职行为的申诉、控告或者检举；（五）对本级人民代表大会代表、人民代表大会常务委员会组成人员以及人民代表大会常务委员会机关工作人员的建议、批评、意见和违法失职行为的申诉、控告或者检举；（六）对下一级人民代表大会及其常务委员会不适当的决议、决定的意见和建议；（七）依法应当由人民代表大会及其常务委员会受理的其他信访请求。
按项核对可选方式
-/
def check_dc11849470fc_29 : Rule :=
  ⟨"信访人可以就下列事项向本市各级人民代表大会及其常务委员会提出信访请求：", .option, ["对本级人民代表大会及其常务委员会颁布的地方性法规，通过的决议、决定的意见和建议", "对本级人民政府的决定、制定的规范性文件的意见和建议", "对本级人民政府、人民法院、人民检察院工作的意见和建议", "对本级人民代表大会及其常务委员会选举、决定任命、批准任命的国家机关工作人员违法失职行为的申诉、控告或者检举", "对本级人民代表大会代表、人民代表大会常务委员会组成人员以及人民代表大会常务委员会机关工作人员的建议、批评、意见和违法失职行为的申诉、控告或者检举", "对下一级人民代表大会及其常务委员会不适当的决议、决定的意见和建议", "依法应当由人民代表大会及其常务委员会受理的其他信访请求"]⟩
theorem rule_dc11849470fc_29 (i : Nat) (e : Evidence) :
    review check_dc11849470fc_29 i e = positive check_dc11849470fc_29.mode ↔
    e.scope check_dc11849470fc_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc11849470fc_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc11849470fc_29 i e
example : tests check_dc11849470fc_29 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三十一条（节选）　市和区、县人民代表大会常务委员会信访工作机构收到信访请求，应当予以登记，在15日内分别按下列方式处理：（一）属于本级人民代表大会及其常务委员会信访事项受理范围内的信访请求，转送常务委员会有关工作机构办理，并答复信访人；（二）属于本级或者下级人民政府及其工作部门、人民法院、人民检察院职责范围内的信访请求，转送相关国家机关处理，可以要求反馈处理结果，由办理机关答复信访人。
按项核对办理要求
-/
def check_dc11849470fc_31 : Rule :=
  ⟨"市和区、县人民代表大会常务委员会信访工作机构收到信访请求，应当予以登记，在15日内分别按下列方式处理：", .duty, ["属于本级人民代表大会及其常务委员会信访事项受理范围内的信访请求，转送常务委员会有关工作机构办理，并答复信访人", "属于本级或者下级人民政府及其工作部门、人民法院、人民检察院职责范围内的信访请求，转送相关国家机关处理，可以要求反馈处理结果，由办理机关答复信访人"]⟩
theorem rule_dc11849470fc_31 (i : Nat) (e : Evidence) :
    review check_dc11849470fc_31 i e = positive check_dc11849470fc_31.mode ↔
    e.scope check_dc11849470fc_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc11849470fc_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc11849470fc_31 i e
example : tests check_dc11849470fc_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第五十四条（节选）　信访人可以就下列事项向本市各级人民法院提出信访请求：（一）对人民法院工作的建议、批评和意见；（二）对人民法院工作人员的违法失职行为的举报、控告或者申诉；（三）依法应当由人民法院受理的其他信访请求。
按项核对可选方式
-/
def check_dc11849470fc_54 : Rule :=
  ⟨"信访人可以就下列事项向本市各级人民法院提出信访请求：", .option, ["对人民法院工作的建议、批评和意见", "对人民法院工作人员的违法失职行为的举报、控告或者申诉", "依法应当由人民法院受理的其他信访请求"]⟩
theorem rule_dc11849470fc_54 (i : Nat) (e : Evidence) :
    review check_dc11849470fc_54 i e = positive check_dc11849470fc_54.mode ↔
    e.scope check_dc11849470fc_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc11849470fc_54 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc11849470fc_54 i e
example : tests check_dc11849470fc_54 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第五十五条（节选）　信访人可以就下列事项向本市各级人民检察院提出信访请求：（一）对人民检察院工作的建议、批评和意见；（二）对人民检察院工作人员的违法失职行为的举报、控告或者申诉；（三）依法应当由人民检察院受理的其他信访请求。
按项核对可选方式
-/
def check_dc11849470fc_55 : Rule :=
  ⟨"信访人可以就下列事项向本市各级人民检察院提出信访请求：", .option, ["对人民检察院工作的建议、批评和意见", "对人民检察院工作人员的违法失职行为的举报、控告或者申诉", "依法应当由人民检察院受理的其他信访请求"]⟩
theorem rule_dc11849470fc_55 (i : Nat) (e : Evidence) :
    review check_dc11849470fc_55 i e = positive check_dc11849470fc_55.mode ↔
    e.scope check_dc11849470fc_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc11849470fc_55 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc11849470fc_55 i e
example : tests check_dc11849470fc_55 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二十六条（节选）　健身社会组织、健身团队可以通过下列方式提高自我管理、自我服务能力：（一）制定内部章程或者公约，明确成员权利义务；（二）吸收热心人士或者志愿者参加；（三）收取会费或者接受企业捐赠资助；（四）按照与场地设施开放单位签订的合同或者协议，妥善处理责任纠纷；（五）引导成员以有序和科学文明的方式健身。
按项核对可选方式
-/
def check_a0ef8dd9b933_26 : Rule :=
  ⟨"健身社会组织、健身团队可以通过下列方式提高自我管理、自我服务能力：", .option, ["制定内部章程或者公约，明确成员权利义务", "吸收热心人士或者志愿者参加", "收取会费或者接受企业捐赠资助", "按照与场地设施开放单位签订的合同或者协议，妥善处理责任纠纷", "引导成员以有序和科学文明的方式健身"]⟩
theorem rule_a0ef8dd9b933_26 (i : Nat) (e : Evidence) :
    review check_a0ef8dd9b933_26 i e = positive check_a0ef8dd9b933_26.mode ↔
    e.scope check_a0ef8dd9b933_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0ef8dd9b933_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0ef8dd9b933_26 i e
example : tests check_a0ef8dd9b933_26 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十三条（节选）　清算组织在支付清算费用后，按照下列顺序清偿债务：（一）欠付职工的工资和劳动保险费用；（二）欠缴国家的各项税款；（三）企业其他债务。
按项核对办理规定
-/
def check_60370634f57d_53 : Rule :=
  ⟨"清算组织在支付清算费用后，按照下列顺序清偿债务：", .standard, ["欠付职工的工资和劳动保险费用", "欠缴国家的各项税款", "企业其他债务"]⟩
theorem rule_60370634f57d_53 (i : Nat) (e : Evidence) :
    review check_60370634f57d_53 i e = positive check_60370634f57d_53.mode ↔
    e.scope check_60370634f57d_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_60370634f57d_53 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_60370634f57d_53 i e
example : tests check_60370634f57d_53 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第三十条（节选）　在本市有正式户口的选民，按照下列办法登记：（一）居民、村民在户口所在地登记，户口所在地与现居住地不一致的，经确认选民资格，可以在现居住地登记；（二）机关、团体、企业事业单位职工在本单位登记；（三）离休、退休人员一般在户口所在地登记，如本人要求，也可以回原工作单位登记；（四）在校学生在本校登记。
按项核对办理规定
-/
def check_ca5e1d356da0_30 : Rule :=
  ⟨"在本市有正式户口的选民，按照下列办法登记：", .standard, ["居民、村民在户口所在地登记，户口所在地与现居住地不一致的，经确认选民资格，可以在现居住地登记", "机关、团体、企业事业单位职工在本单位登记", "离休、退休人员一般在户口所在地登记，如本人要求，也可以回原工作单位登记", "在校学生在本校登记"]⟩
theorem rule_ca5e1d356da0_30 (i : Nat) (e : Evidence) :
    review check_ca5e1d356da0_30 i e = positive check_ca5e1d356da0_30.mode ↔
    e.scope check_ca5e1d356da0_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca5e1d356da0_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca5e1d356da0_30 i e
example : tests check_ca5e1d356da0_30 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十二条（节选）　市发展改革部门应当会同经济和信息化、规划和自然资源、住房城乡建设、城市管理、农业农村等部门，推进建设下列可再生能源发电项目：（一）分布式光伏发电项目；（二）在具备条件的关停废弃矿区、垃圾填埋场和荒滩、荒坡等未利用地建设集中式光伏发电项目；（三）在具备条件的产业园区、农村地区建设分散式风电项目；（四）其他符合条件的可再生能源发电项目。
按项核对办理要求
-/
def check_b70f2588d1a3_12 : Rule :=
  ⟨"市发展改革部门应当会同经济和信息化、规划和自然资源、住房城乡建设、城市管理、农业农村等部门，推进建设下列可再生能源发电项目：", .duty, ["分布式光伏发电项目", "在具备条件的关停废弃矿区、垃圾填埋场和荒滩、荒坡等未利用地建设集中式光伏发电项目", "在具备条件的产业园区、农村地区建设分散式风电项目", "其他符合条件的可再生能源发电项目"]⟩
theorem rule_b70f2588d1a3_12 (i : Nat) (e : Evidence) :
    review check_b70f2588d1a3_12 i e = positive check_b70f2588d1a3_12.mode ↔
    e.scope check_b70f2588d1a3_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b70f2588d1a3_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b70f2588d1a3_12 i e
example : tests check_b70f2588d1a3_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第八条（节选）　下列规范性文件，应当报送市人民代表大会常务委员会备案：（一）市人民政府制定的规章；（二）市人民政府及其办公厅制定的行政规范性文件；（三）市监察委员会制定的监察规范性文件；（四）市高级人民法院、市人民检察院制定的司法规范性文件；（五）区人民代表大会及其常务委员会作出的决议、决定及其他规范性文件；（六）有关机关根据本市地方性法规明确要求对专门事项作出的配套规范性文件；（七）依法应当报送市人民代表大会常务委员会备案的其他规范性文件。
按项核对办理要求
-/
def check_7b82e8237dfb_8 : Rule :=
  ⟨"下列规范性文件，应当报送市人民代表大会常务委员会备案：", .duty, ["市人民政府制定的规章", "市人民政府及其办公厅制定的行政规范性文件", "市监察委员会制定的监察规范性文件", "市高级人民法院、市人民检察院制定的司法规范性文件", "区人民代表大会及其常务委员会作出的决议、决定及其他规范性文件", "有关机关根据本市地方性法规明确要求对专门事项作出的配套规范性文件", "依法应当报送市人民代表大会常务委员会备案的其他规范性文件"]⟩
theorem rule_7b82e8237dfb_8 (i : Nat) (e : Evidence) :
    review check_7b82e8237dfb_8 i e = positive check_7b82e8237dfb_8.mode ↔
    e.scope check_7b82e8237dfb_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7b82e8237dfb_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7b82e8237dfb_8 i e
example : tests check_7b82e8237dfb_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第九条（节选）　下列规范性文件，应当报送区人民代表大会常务委员会备案：（一）区人民政府及其办公室制定的行政规范性文件；（二）区监察委员会制定的监察规范性文件；（三）区人民法院、区人民检察院制定的司法规范性文件；（四）乡镇人民代表大会作出的决议、决定及其他规范性文件；（五）依法应当报送区人民代表大会常务委员会备案的其他规范性文件。
按项核对办理要求
-/
def check_7b82e8237dfb_9 : Rule :=
  ⟨"下列规范性文件，应当报送区人民代表大会常务委员会备案：", .duty, ["区人民政府及其办公室制定的行政规范性文件", "区监察委员会制定的监察规范性文件", "区人民法院、区人民检察院制定的司法规范性文件", "乡镇人民代表大会作出的决议、决定及其他规范性文件", "依法应当报送区人民代表大会常务委员会备案的其他规范性文件"]⟩
theorem rule_7b82e8237dfb_9 (i : Nat) (e : Evidence) :
    review check_7b82e8237dfb_9 i e = positive check_7b82e8237dfb_9.mode ↔
    e.scope check_7b82e8237dfb_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7b82e8237dfb_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7b82e8237dfb_9 i e
example : tests check_7b82e8237dfb_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第三十一条（节选）　制定机关未按照书面审查意见、处理计划修改或者废止规范性文件的，备案审查工作机构、人民代表大会专门委员会、常务委员会工作机构可以依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）依法予以撤销。
按项核对可选方式
-/
def check_7b82e8237dfb_31 : Rule :=
  ⟨"制定机关未按照书面审查意见、处理计划修改或者废止规范性文件的，备案审查工作机构、人民代表大会专门委员会、常务委员会工作机构可以依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：", .option, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "依法予以撤销"]⟩
theorem rule_7b82e8237dfb_31 (i : Nat) (e : Evidence) :
    review check_7b82e8237dfb_31 i e = positive check_7b82e8237dfb_31.mode ↔
    e.scope check_7b82e8237dfb_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7b82e8237dfb_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7b82e8237dfb_31 i e
example : tests check_7b82e8237dfb_31 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第三条（节选）　市人民代表大会选举或者通过的下列国家工作人员，依照法定程序产生后，应当公开进行宪法宣誓：（一）市人大常委会主任、副主任、秘书长、委员；（二）市人民代表大会专门委员会主任委员、副主任委员、委员；（三）市人民政府市长、副市长；（四）市监察委员会主任；（五）市高级人民法院院长；（六）市人民检察院检察长。
按项核对办理要求
-/
def check_8019fab44716_3 : Rule :=
  ⟨"市人民代表大会选举或者通过的下列国家工作人员，依照法定程序产生后，应当公开进行宪法宣誓：", .duty, ["市人大常委会主任、副主任、秘书长、委员", "市人民代表大会专门委员会主任委员、副主任委员、委员", "市人民政府市长、副市长", "市监察委员会主任", "市高级人民法院院长", "市人民检察院检察长"]⟩
theorem rule_8019fab44716_3 (i : Nat) (e : Evidence) :
    review check_8019fab44716_3 i e = positive check_8019fab44716_3.mode ↔
    e.scope check_8019fab44716_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8019fab44716_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8019fab44716_3 i e
example : tests check_8019fab44716_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第四条（节选）　市人大常委会任命或者决定任命的下列国家工作人员，依照法定程序产生后，应当公开进行宪法宣誓：（一）市人民代表大会专门委员会副主任委员、委员；（二）市人大常委会代表资格审查委员会主任委员、副主任委员、委员；（三）市人大常委会副秘书长和各工作机构的主任、副主任；（四）市人民政府副市长、秘书长和组成部门的局长、主任；（五）市监察委员会副主任、委员；（六）市高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，市各中级人民法院、北京知识产权法院、北京铁路运输法院的院长、副院长、审判委员会委员、庭长、副庭长、审判员；（七）市人民检察院副检察长、检察委员会委员、检察员，市人民检察院各分院、北京铁路运输检察院的检察长、副检察长、检察委员会委员、检察员。
按项核对办理要求
-/
def check_8019fab44716_4 : Rule :=
  ⟨"市人大常委会任命或者决定任命的下列国家工作人员，依照法定程序产生后，应当公开进行宪法宣誓：", .duty, ["市人民代表大会专门委员会副主任委员、委员", "市人大常委会代表资格审查委员会主任委员、副主任委员、委员", "市人大常委会副秘书长和各工作机构的主任、副主任", "市人民政府副市长、秘书长和组成部门的局长、主任", "市监察委员会副主任、委员", "市高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，市各中级人民法院、北京知识产权法院、北京铁路运输法院的院长、副院长、审判委员会委员、庭长、副庭长、审判员", "市人民检察院副检察长、检察委员会委员、检察员，市人民检察院各分院、北京铁路运输检察院的检察长、副检察长、检察委员会委员、检察员"]⟩
theorem rule_8019fab44716_4 (i : Nat) (e : Evidence) :
    review check_8019fab44716_4 i e = positive check_8019fab44716_4.mode ↔
    e.scope check_8019fab44716_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8019fab44716_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8019fab44716_4 i e
example : tests check_8019fab44716_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第十三条（节选）　市文化行政主管部门组织成立图书馆专家委员会，并应当就下列事项征询图书馆专家委员会的意见：（一）图书馆的发展规划；（二）图书馆的网络建设方案；（三）图书馆的业务规程；（四）涉及图书馆事业发展的其他重大事项。
按项核对办理要求
-/
def check_f4d13b260f20_13 : Rule :=
  ⟨"市文化行政主管部门组织成立图书馆专家委员会，并应当就下列事项征询图书馆专家委员会的意见：", .duty, ["图书馆的发展规划", "图书馆的网络建设方案", "图书馆的业务规程", "涉及图书馆事业发展的其他重大事项"]⟩
theorem rule_f4d13b260f20_13 (i : Nat) (e : Evidence) :
    review check_f4d13b260f20_13 i e = positive check_f4d13b260f20_13.mode ↔
    e.scope check_f4d13b260f20_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4d13b260f20_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f4d13b260f20_13 i e
example : tests check_f4d13b260f20_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第十三条（节选）　地方金融组织下列事项应当经市地方金融监督管理部门审批：（一）合并、分立；（二）变更注册资本；（三）变更业务范围、营业区域等；（四）变更交易规则、交易品种；（五）变更持股5%以上的股东，变更董事、监事、高级管理人员；（六）设立分支机构。
按项核对办理要求
-/
def check_29dd9e4fd8af_13 : Rule :=
  ⟨"地方金融组织下列事项应当经市地方金融监督管理部门审批：", .duty, ["合并、分立", "变更注册资本", "变更业务范围、营业区域等", "变更交易规则、交易品种", "变更持股5%以上的股东，变更董事、监事、高级管理人员", "设立分支机构"]⟩
theorem rule_29dd9e4fd8af_13 (i : Nat) (e : Evidence) :
    review check_29dd9e4fd8af_13 i e = positive check_29dd9e4fd8af_13.mode ↔
    e.scope check_29dd9e4fd8af_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29dd9e4fd8af_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29dd9e4fd8af_13 i e
example : tests check_29dd9e4fd8af_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第十四条（节选）　地方金融组织下列事项应当向市地方金融监督管理部门备案：（一）变更名称；（二）变更住所或者主要经营场所；（三）市地方金融监督管理部门规定的其他备案事项。
按项核对办理要求
-/
def check_29dd9e4fd8af_14 : Rule :=
  ⟨"地方金融组织下列事项应当向市地方金融监督管理部门备案：", .duty, ["变更名称", "变更住所或者主要经营场所", "市地方金融监督管理部门规定的其他备案事项"]⟩
theorem rule_29dd9e4fd8af_14 (i : Nat) (e : Evidence) :
    review check_29dd9e4fd8af_14 i e = positive check_29dd9e4fd8af_14.mode ↔
    e.scope check_29dd9e4fd8af_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29dd9e4fd8af_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29dd9e4fd8af_14 i e
example : tests check_29dd9e4fd8af_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第二十八条（节选）　地方金融监督管理部门可以要求地方金融组织报送下列材料：（一）经营情况报告、财务报告、审计报告等文件和资料；（二）影响或者可能影响经营管理、财务状况、风险控制或者资产安全等重大事项的报告及其处置情况等资料；（三）国家和本市规定的其他材料。
按项核对可选方式
-/
def check_29dd9e4fd8af_28 : Rule :=
  ⟨"地方金融监督管理部门可以要求地方金融组织报送下列材料：", .option, ["经营情况报告、财务报告、审计报告等文件和资料", "影响或者可能影响经营管理、财务状况、风险控制或者资产安全等重大事项的报告及其处置情况等资料", "国家和本市规定的其他材料"]⟩
theorem rule_29dd9e4fd8af_28 (i : Nat) (e : Evidence) :
    review check_29dd9e4fd8af_28 i e = positive check_29dd9e4fd8af_28.mode ↔
    e.scope check_29dd9e4fd8af_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29dd9e4fd8af_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29dd9e4fd8af_28 i e
example : tests check_29dd9e4fd8af_28 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十八条（节选）　城乡规划按照以下规定组织编制：（一）城市总体规划由市人民政府组织编制；（二）首都功能核心区、城市副中心的控制性详细规划由市人民政府组织编制；（三）分区规划和首都功能核心区以外的中心城区、新城的控制性详细规划，由所在区人民政府会同市规划自然资源主管部门组织编制；（四）乡、镇域规划由所在区人民政府组织编制，乡、镇人民政府按照区人民政府的要求负责具体工作；（五）村庄规划由所在乡、镇人民政府组织编制；（六）特定地区规划由所在区人民政府或者市规划自然资源主管部门组织编制；（七）专项规划由相关主管部门或者市规划自然资源主管部门组织编制。
按项核对办理规定
-/
def check_6265f046b122_18 : Rule :=
  ⟨"城乡规划按照以下规定组织编制：", .standard, ["城市总体规划由市人民政府组织编制", "首都功能核心区、城市副中心的控制性详细规划由市人民政府组织编制", "分区规划和首都功能核心区以外的中心城区、新城的控制性详细规划，由所在区人民政府会同市规划自然资源主管部门组织编制", "乡、镇域规划由所在区人民政府组织编制，乡、镇人民政府按照区人民政府的要求负责具体工作", "村庄规划由所在乡、镇人民政府组织编制", "特定地区规划由所在区人民政府或者市规划自然资源主管部门组织编制", "专项规划由相关主管部门或者市规划自然资源主管部门组织编制"]⟩
theorem rule_6265f046b122_18 (i : Nat) (e : Evidence) :
    review check_6265f046b122_18 i e = positive check_6265f046b122_18.mode ↔
    e.scope check_6265f046b122_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6265f046b122_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6265f046b122_18 i e
example : tests check_6265f046b122_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第三十六条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当持以下材料向规划自然资源主管部门申请核发选址意见书：（一）包含项目性质、建设规模、选址意向等情况说明的选址申请书；（二）标绘有拟建项目用地范围的规定比例尺地形图。
按项核对办理要求
-/
def check_6265f046b122_36 : Rule :=
  ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当持以下材料向规划自然资源主管部门申请核发选址意见书：", .duty, ["包含项目性质、建设规模、选址意向等情况说明的选址申请书", "标绘有拟建项目用地范围的规定比例尺地形图"]⟩
theorem rule_6265f046b122_36 (i : Nat) (e : Evidence) :
    review check_6265f046b122_36 i e = positive check_6265f046b122_36.mode ↔
    e.scope check_6265f046b122_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6265f046b122_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6265f046b122_36 i e
example : tests check_6265f046b122_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第十五条（节选）　特许经营协议可以约定特许经营者通过下列方式取得回报：（一）对提供的公共产品或者服务收费；（二）政府授予与城市基础设施相关的其他开发经营权益；（三）政府给予相应补贴；（四）市人民政府同意的其他方式。
按项核对可选方式
-/
def check_fa34ceb6e8d4_15 : Rule :=
  ⟨"特许经营协议可以约定特许经营者通过下列方式取得回报：", .option, ["对提供的公共产品或者服务收费", "政府授予与城市基础设施相关的其他开发经营权益", "政府给予相应补贴", "市人民政府同意的其他方式"]⟩
theorem rule_fa34ceb6e8d4_15 (i : Nat) (e : Evidence) :
    review check_fa34ceb6e8d4_15 i e = positive check_fa34ceb6e8d4_15.mode ↔
    e.scope check_fa34ceb6e8d4_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa34ceb6e8d4_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fa34ceb6e8d4_15 i e
example : tests check_fa34ceb6e8d4_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第九条（节选）　下列耕地应当划入基本农田：（一）国务院主管部门和市人民政府批准确定的粮、油生产基地；（二）市人民政府批准确定的蔬菜生产基地；（三）市人民政府批准建立的种子生产基地；（四）本行政区域内高产、稳产、优质农田；（五）名、特、优、新农产品生产基地；（六）农业教学、科研试验基地；（七）市和区人民政府认为需要划定的其他耕地。
按项核对办理要求
-/
def check_afff081e271e_9 : Rule :=
  ⟨"下列耕地应当划入基本农田：", .duty, ["国务院主管部门和市人民政府批准确定的粮、油生产基地", "市人民政府批准确定的蔬菜生产基地", "市人民政府批准建立的种子生产基地", "本行政区域内高产、稳产、优质农田", "名、特、优、新农产品生产基地", "农业教学、科研试验基地", "市和区人民政府认为需要划定的其他耕地"]⟩
theorem rule_afff081e271e_9 (i : Nat) (e : Evidence) :
    review check_afff081e271e_9 i e = positive check_afff081e271e_9.mode ↔
    e.scope check_afff081e271e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_afff081e271e_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_afff081e271e_9 i e
example : tests check_afff081e271e_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第十四条（节选）　市和区人民代表大会代表应当根据本级人民代表大会常务委员会的安排，做好出席代表大会会议前的下列准备工作：（一）围绕会议将要审议的议题进行视察；（二）认真研读讨论拟提请会议审议的议案和报告；（三）讨论酝酿有关选举事项；（四）通过多种方式听取原选区选民或者原选举单位和人民群众的意见和要求；（五）准备向代表大会提出议案以及建议、批评和意见。
按项核对办理要求
-/
def check_c2c574d595ee_14 : Rule :=
  ⟨"市和区人民代表大会代表应当根据本级人民代表大会常务委员会的安排，做好出席代表大会会议前的下列准备工作：", .duty, ["围绕会议将要审议的议题进行视察", "认真研读讨论拟提请会议审议的议案和报告", "讨论酝酿有关选举事项", "通过多种方式听取原选区选民或者原选举单位和人民群众的意见和要求", "准备向代表大会提出议案以及建议、批评和意见"]⟩
theorem rule_c2c574d595ee_14 (i : Nat) (e : Evidence) :
    review check_c2c574d595ee_14 i e = positive check_c2c574d595ee_14.mode ↔
    e.scope check_c2c574d595ee_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2c574d595ee_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2c574d595ee_14 i e
example : tests check_c2c574d595ee_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第三十三条（节选）　作业车辆应当按照下列规定使用箭头指示标志灯：（一）占用左侧车道作业时，开启右箭头指示标志灯，指引后方车辆向右变更车道；（二）占用右侧车道作业时，开启左箭头指示标志灯，指引后方车辆向左变更车道；（三）占用中间车道作业时，开启左右双箭头指示标志灯，指引后方车辆向左右两侧变更车道。
按项核对办理要求
-/
def check_b63be49b9f98_33 : Rule :=
  ⟨"作业车辆应当按照下列规定使用箭头指示标志灯：", .duty, ["占用左侧车道作业时，开启右箭头指示标志灯，指引后方车辆向右变更车道", "占用右侧车道作业时，开启左箭头指示标志灯，指引后方车辆向左变更车道", "占用中间车道作业时，开启左右双箭头指示标志灯，指引后方车辆向左右两侧变更车道"]⟩
theorem rule_b63be49b9f98_33 (i : Nat) (e : Evidence) :
    review check_b63be49b9f98_33 i e = positive check_b63be49b9f98_33.mode ↔
    e.scope check_b63be49b9f98_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b63be49b9f98_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b63be49b9f98_33 i e
example : tests check_b63be49b9f98_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十条（节选）　在高速公路上进行施工、维修、养护等作业的单位，除日常维修、养护外，应当在批准的时间、地点、范围内进行，并遵守下列规定：（一）在距离作业地点来车方向的1000米、500米、300米、100米处分别设置明显的警告标志牌，夜间设置红色示警灯（筒）；（二）作业人员按照规定穿戴反光服饰，横穿车行道时，直行通过，注意避让来往车辆。
按项核对办理要求
-/
def check_b63be49b9f98_60 : Rule :=
  ⟨"在高速公路上进行施工、维修、养护等作业的单位，除日常维修、养护外，应当在批准的时间、地点、范围内进行，并遵守下列规定：", .duty, ["在距离作业地点来车方向的1000米、500米、300米、100米处分别设置明显的警告标志牌，夜间设置红色示警灯（筒）", "作业人员按照规定穿戴反光服饰，横穿车行道时，直行通过，注意避让来往车辆"]⟩
theorem rule_b63be49b9f98_60 (i : Nat) (e : Evidence) :
    review check_b63be49b9f98_60 i e = positive check_b63be49b9f98_60.mode ↔
    e.scope check_b63be49b9f98_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b63be49b9f98_60 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b63be49b9f98_60 i e
example : tests check_b63be49b9f98_60 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十五条（节选）　本市采取下列措施支持建筑绿色发展：（一）在各类建筑工程奖项评审中，优先考虑主动提升绿色建筑等级标准、自愿实施装配式建筑或者提高装配式建筑等级、主动实施超低能耗建筑的项目；（二）个人使用住房公积金贷款购买二星级以上绿色建筑、装配式建筑或者超低能耗建筑的，可以给予适当政策支持，具体办法由市住房公积金管理部门制定；（三）对建筑绿色发展相关活动中的优秀园区、优秀项目、先进单位和个人，按照国家和本市有关规定给予表彰和奖励。
按项核对政策支持
-/
def check_869b4067cc8c_45 : Rule :=
  ⟨"本市采取下列措施支持建筑绿色发展：", .support, ["在各类建筑工程奖项评审中，优先考虑主动提升绿色建筑等级标准、自愿实施装配式建筑或者提高装配式建筑等级、主动实施超低能耗建筑的项目", "个人使用住房公积金贷款购买二星级以上绿色建筑、装配式建筑或者超低能耗建筑的，可以给予适当政策支持，具体办法由市住房公积金管理部门制定", "对建筑绿色发展相关活动中的优秀园区、优秀项目、先进单位和个人，按照国家和本市有关规定给予表彰和奖励"]⟩
theorem rule_869b4067cc8c_45 (i : Nat) (e : Evidence) :
    review check_869b4067cc8c_45 i e = positive check_869b4067cc8c_45.mode ↔
    e.scope check_869b4067cc8c_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_869b4067cc8c_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_869b4067cc8c_45 i e
example : tests check_869b4067cc8c_45 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第四条（节选）　下列工程建设项目包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，符合国家规定的招标范围和规模标准的，必须进行招标：（一）基础设施和公用事业等关系社会公共利益、公众安全的项目；（二）全部或者部分使用国有资金投资或者政府融资的项目；（三）使用国际组织或者外国政府贷款、援助资金的项目。
按项核对办理要求
-/
def check_2acedd4bc502_4 : Rule :=
  ⟨"下列工程建设项目包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，符合国家规定的招标范围和规模标准的，必须进行招标：", .duty, ["基础设施和公用事业等关系社会公共利益、公众安全的项目", "全部或者部分使用国有资金投资或者政府融资的项目", "使用国际组织或者外国政府贷款、援助资金的项目"]⟩
theorem rule_2acedd4bc502_4 (i : Nat) (e : Evidence) :
    review check_2acedd4bc502_4 i e = positive check_2acedd4bc502_4.mode ↔
    e.scope check_2acedd4bc502_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2acedd4bc502_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2acedd4bc502_4 i e
example : tests check_2acedd4bc502_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十五条（节选）　承办单位应当采取下列措施，主动发现问题、解决问题：（一）定期分析诉求办理情况，改进工作薄弱环节；（二）预判季节性、周期性问题，制定工作预案，做好应对准备；（三）研究新业态、新领域问题，加强服务指导和监督管理；（四）积极对接市民、企业和社会组织需求，开展源头治理。
按项核对办理要求
-/
def check_d0b8878945dc_25 : Rule :=
  ⟨"承办单位应当采取下列措施，主动发现问题、解决问题：", .duty, ["定期分析诉求办理情况，改进工作薄弱环节", "预判季节性、周期性问题，制定工作预案，做好应对准备", "研究新业态、新领域问题，加强服务指导和监督管理", "积极对接市民、企业和社会组织需求，开展源头治理"]⟩
theorem rule_d0b8878945dc_25 (i : Nat) (e : Evidence) :
    review check_d0b8878945dc_25 i e = positive check_d0b8878945dc_25.mode ↔
    e.scope check_d0b8878945dc_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0b8878945dc_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d0b8878945dc_25 i e
example : tests check_d0b8878945dc_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第三十四条（节选）　业主大会依照法律法规的规定召开，决定下列事项：（一）制定或者修改管理规约、业主大会议事规则；（二）选举或者更换业主委员会委员和候补委员；（三）确定或者调整物业服务方式、服务内容、服务标准和服务价格；（四）选聘、解聘物业服务人或者不再接受事实服务；（五）筹集、管理和使用专项维修资金；（六）申请改建、重建建筑物及其附属设施；（七）决定共用部分的经营方式，管理、使用共用部分经营收益等共有资金；（八）确定业主委员会委员津贴或者补助的标准，对业主委员会主任实施任期、离任经济责任审计；（九）改变或者撤销业主委员会作出的与业主大会决定相抵触的决议；（十）有关共有和共同管理权利的其他重大物业管理事项。
按项核对审议与决定事项
-/
def check_f6387d871123_34 : Rule :=
  ⟨"业主大会依照法律法规的规定召开，决定下列事项：", .agenda, ["制定或者修改管理规约、业主大会议事规则", "选举或者更换业主委员会委员和候补委员", "确定或者调整物业服务方式、服务内容、服务标准和服务价格", "选聘、解聘物业服务人或者不再接受事实服务", "筹集、管理和使用专项维修资金", "申请改建、重建建筑物及其附属设施", "决定共用部分的经营方式，管理、使用共用部分经营收益等共有资金", "确定业主委员会委员津贴或者补助的标准，对业主委员会主任实施任期、离任经济责任审计", "改变或者撤销业主委员会作出的与业主大会决定相抵触的决议", "有关共有和共同管理权利的其他重大物业管理事项"]⟩
theorem rule_f6387d871123_34 (i : Nat) (e : Evidence) :
    review check_f6387d871123_34 i e = positive check_f6387d871123_34.mode ↔
    e.scope check_f6387d871123_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f6387d871123_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f6387d871123_34 i e
example : tests check_f6387d871123_34 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第三十四条（节选）　产生生活垃圾的单位和个人是生活垃圾分类投放的责任主体，应当按照下列规定分类投放生活垃圾：（一）按照厨余垃圾、可回收物、有害垃圾、其他垃圾的分类，分别投入相应标识的收集容器；（二）废旧家具家电等体积较大的废弃物品，单独堆放在生活垃圾分类管理责任人指定的地点；（三）农村村民日常生活中产生的灰土单独投放在相应的容器或者生活垃圾分类管理责任人指定的地点；（四）国家和本市有关生活垃圾分类投放的其他规定。
按项核对办理要求
-/
def check_1cbc7a1b3f49_34 : Rule :=
  ⟨"产生生活垃圾的单位和个人是生活垃圾分类投放的责任主体，应当按照下列规定分类投放生活垃圾：", .duty, ["按照厨余垃圾、可回收物、有害垃圾、其他垃圾的分类，分别投入相应标识的收集容器", "废旧家具家电等体积较大的废弃物品，单独堆放在生活垃圾分类管理责任人指定的地点", "农村村民日常生活中产生的灰土单独投放在相应的容器或者生活垃圾分类管理责任人指定的地点", "国家和本市有关生活垃圾分类投放的其他规定"]⟩
theorem rule_1cbc7a1b3f49_34 (i : Nat) (e : Evidence) :
    review check_1cbc7a1b3f49_34 i e = positive check_1cbc7a1b3f49_34.mode ↔
    e.scope check_1cbc7a1b3f49_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cbc7a1b3f49_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1cbc7a1b3f49_34 i e
example : tests check_1cbc7a1b3f49_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十条（节选）　集体协商双方可以就下列一项或者多项内容，通过集体协商签订集体合同：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）劳动定额；（五）劳动安全与卫生；（六）补充保险和福利；（七）女职工和未成年工特殊保护；（八）职业技能培训；（九）劳动合同管理；（十）规章制度；（十一）职工就业保障；（十二）集体合同期限；（十三）变更、解除、终止集体合同的条件；（十四）履行集体合同发生争议时的协商处理办法；（十五）违反集体合同的责任；（十六）履行集体合同的监督检查制度；（十七）双方认为应当协商的其他内容。
按项核对可选方式
-/
def check_6c4a53bd9021_20 : Rule :=
  ⟨"集体协商双方可以就下列一项或者多项内容，通过集体协商签订集体合同：", .option, ["劳动报酬", "工作时间", "休息休假", "劳动定额", "劳动安全与卫生", "补充保险和福利", "女职工和未成年工特殊保护", "职业技能培训", "劳动合同管理", "规章制度", "职工就业保障", "集体合同期限", "变更、解除、终止集体合同的条件", "履行集体合同发生争议时的协商处理办法", "违反集体合同的责任", "履行集体合同的监督检查制度", "双方认为应当协商的其他内容"]⟩
theorem rule_6c4a53bd9021_20 (i : Nat) (e : Evidence) :
    review check_6c4a53bd9021_20 i e = positive check_6c4a53bd9021_20.mode ↔
    e.scope check_6c4a53bd9021_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c4a53bd9021_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6c4a53bd9021_20 i e
example : tests check_6c4a53bd9021_20 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十条（节选）　教育、文化和旅游、人力资源和社会保障主管部门应当采取下列措施，培养非物质文化遗产后继人才：（一）在高等学校和中等职业学校间的贯通培养项目中增加非物质文化遗产相关专业；（二）对高等学校和中等职业学校开设的非物质文化遗产相关专业，按照规定实施学费减免等优惠政策；（三）支持代表性传承人与高等学校或者中等职业学校合作，鼓励代表性传承人到学校兼职任教、建立工作室。
按项核对办理要求
-/
def check_b5d83e6244aa_30 : Rule :=
  ⟨"教育、文化和旅游、人力资源和社会保障主管部门应当采取下列措施，培养非物质文化遗产后继人才：", .duty, ["在高等学校和中等职业学校间的贯通培养项目中增加非物质文化遗产相关专业", "对高等学校和中等职业学校开设的非物质文化遗产相关专业，按照规定实施学费减免等优惠政策", "支持代表性传承人与高等学校或者中等职业学校合作，鼓励代表性传承人到学校兼职任教、建立工作室"]⟩
theorem rule_b5d83e6244aa_30 (i : Nat) (e : Evidence) :
    review check_b5d83e6244aa_30 i e = positive check_b5d83e6244aa_30.mode ↔
    e.scope check_b5d83e6244aa_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5d83e6244aa_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b5d83e6244aa_30 i e
example : tests check_b5d83e6244aa_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
