import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第二十条（节选）　台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工可以加入本省经济、科技、文化、艺术类专业性社会团体组织，并可以按照有关规定受到表彰奖励。
选项和选项分句分别核对
-/
def check_831bb188b522_20 : Rule :=
  ⟨⟨"台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工", .option, "加入本省经济、科技、文化、艺术类专业性社会团体组织"⟩, ⟨"并", .option, "按照有关规定受到表彰奖励"⟩⟩
theorem rule_831bb188b522_20 (a b : Evidence) :
    verified check_831bb188b522_20.first a (review check_831bb188b522_20 a b).1 ∧
    verified check_831bb188b522_20.second b (review check_831bb188b522_20 a b).2 :=
  verified_pair check_831bb188b522_20 a b
example : tests check_831bb188b522_20 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二十二条（节选）　审议意见一般应当包括对专项工作报告的总体评价、存在的主要问题、改进工作的建议、提交研究处理情况报告的期限等内容，并可以附问题清单。
义务和选项分句分别核对
-/
def check_c8f68368cb0a_22 : Rule :=
  ⟨⟨"审议意见一般", .duty, "包括对专项工作报告的总体评价、存在的主要问题、改进工作的建议、提交研究处理情况报告的期限等内容"⟩, ⟨"并", .option, "附问题清单"⟩⟩
theorem rule_c8f68368cb0a_22 (a b : Evidence) :
    verified check_c8f68368cb0a_22.first a (review check_c8f68368cb0a_22 a b).1 ∧
    verified check_c8f68368cb0a_22.second b (review check_c8f68368cb0a_22 a b).2 :=
  verified_pair check_c8f68368cb0a_22 a b
example : tests check_c8f68368cb0a_22 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十四条（节选）　上级人民政府应当对下级人民政府编制和实施国土空间规划情况进行监督检查，上级人民政府自然资源主管部门应当会同有关部门对下级国土空间规划落实情况进行监督检查。
义务和义务分句分别核对
-/
def check_151546df6503_64 : Rule :=
  ⟨⟨"上级人民政府", .duty, "对下级人民政府编制和实施国土空间规划情况进行监督检查"⟩, ⟨"上级人民政府自然资源主管部门", .duty, "会同有关部门对下级国土空间规划落实情况进行监督检查"⟩⟩
theorem rule_151546df6503_64 (a b : Evidence) :
    verified check_151546df6503_64.first a (review check_151546df6503_64 a b).1 ∧
    verified check_151546df6503_64.second b (review check_151546df6503_64 a b).2 :=
  verified_pair check_151546df6503_64 a b
example : tests check_151546df6503_64 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二十七条（节选）　村民会议、村民代表会议、村民小组会议的决定以及村民自治章程、村规民约不得与宪法、法律、法规和国家政策相抵触，不得有侵犯村民人身权利、民主权利和合法财产权利的内容。
禁令和禁令分句分别核对
-/
def check_e485c6895669_27 : Rule :=
  ⟨⟨"村民会议、村民代表会议、村民小组会议的决定以及村民自治章程、村规民约", .ban, "与宪法、法律、法规和国家政策相抵触"⟩, ⟨"", .ban, "有侵犯村民人身权利、民主权利和合法财产权利的内容"⟩⟩
theorem rule_e485c6895669_27 (a b : Evidence) :
    verified check_e485c6895669_27.first a (review check_e485c6895669_27 a b).1 ∧
    verified check_e485c6895669_27.second b (review check_e485c6895669_27 a b).2 :=
  verified_pair check_e485c6895669_27 a b
example : tests check_e485c6895669_27 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第十七条（节选）　民办学校的举办者应当依照申办报告或学校章程履行出资义务，可以以资金、实物、能够依法实行作价出资的土地使用权、知识产权或经评估机构认定的其他无形资产出资。
义务和选项分句分别核对
-/
def check_2d6dc5288e99_17 : Rule :=
  ⟨⟨"民办学校的举办者", .duty, "依照申办报告或学校章程履行出资义务"⟩, ⟨"", .option, "以资金、实物、能够依法实行作价出资的土地使用权、知识产权或经评估机构认定的其他无形资产出资"⟩⟩
theorem rule_2d6dc5288e99_17 (a b : Evidence) :
    verified check_2d6dc5288e99_17.first a (review check_2d6dc5288e99_17 a b).1 ∧
    verified check_2d6dc5288e99_17.second b (review check_2d6dc5288e99_17 a b).2 :=
  verified_pair check_2d6dc5288e99_17 a b
example : tests check_2d6dc5288e99_17 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十七条（节选）　上级水行政主管部门必要时可以直接查处下级水行政主管部门管辖范围的水事案件；下级水行政主管部门也可以受上级水行政主管部门委托查处指定的水事案件。
选项和选项分句分别核对
-/
def check_86573cdf3649_37 : Rule :=
  ⟨⟨"上级水行政主管部门必要时", .option, "直接查处下级水行政主管部门管辖范围的水事案件"⟩, ⟨"下级水行政主管部门也", .option, "受上级水行政主管部门委托查处指定的水事案件"⟩⟩
theorem rule_86573cdf3649_37 (a b : Evidence) :
    verified check_86573cdf3649_37.first a (review check_86573cdf3649_37 a b).1 ∧
    verified check_86573cdf3649_37.second b (review check_86573cdf3649_37 a b).2 :=
  verified_pair check_86573cdf3649_37 a b
example : tests check_86573cdf3649_37 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第二十七条（节选）　（二）所提问题已经列入近期工作计划，自交办之日起三年内能够基本解决的，应当将解决问题的方案明确答复代表；所提问题已经列入工作规划的，应当将解决问题的时间安排、工作措施、责任部门明确答复代表。
义务和义务分句分别核对
-/
def check_fd90b509d8b8_27 : Rule :=
  ⟨⟨"（二）所提问题已经列入近期工作计划，自交办之日起三年内能够基本解决的，", .duty, "将解决问题的方案明确答复代表"⟩, ⟨"所提问题已经列入工作规划的，", .duty, "将解决问题的时间安排、工作措施、责任部门明确答复代表"⟩⟩
theorem rule_fd90b509d8b8_27 (a b : Evidence) :
    verified check_fd90b509d8b8_27.first a (review check_fd90b509d8b8_27 a b).1 ∧
    verified check_fd90b509d8b8_27.second b (review check_fd90b509d8b8_27 a b).2 :=
  verified_pair check_fd90b509d8b8_27 a b
example : tests check_fd90b509d8b8_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十二条（节选）　省人民代表大会专门委员会、常务委员会工作机构可以对报送备案的省、设区的市、自治州人民政府制定的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_1760ab9b4aa8_72 : Rule :=
  ⟨⟨"省人民代表大会专门委员会、常务委员会工作机构", .option, "对报送备案的省、设区的市、自治州人民政府制定的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_1760ab9b4aa8_72 (a b : Evidence) :
    verified check_1760ab9b4aa8_72.first a (review check_1760ab9b4aa8_72 a b).1 ∧
    verified check_1760ab9b4aa8_72.second b (review check_1760ab9b4aa8_72 a b).2 :=
  verified_pair check_1760ab9b4aa8_72 a b
example : tests check_1760ab9b4aa8_72 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十一条（节选）　乡镇、街道、村民委员会、社区居民委员会人民调解委员会委员和人民调解员的任期应当与村民委员会、社区居民委员会的每届任期一致，可以连任或者续聘。
义务和选项分句分别核对
-/
def check_93e482a949c5_11 : Rule :=
  ⟨⟨"乡镇、街道、村民委员会、社区居民委员会人民调解委员会委员和人民调解员的任期", .duty, "与村民委员会、社区居民委员会的每届任期一致"⟩, ⟨"", .option, "连任或者续聘"⟩⟩
theorem rule_93e482a949c5_11 (a b : Evidence) :
    verified check_93e482a949c5_11.first a (review check_93e482a949c5_11 a b).1 ∧
    verified check_93e482a949c5_11.second b (review check_93e482a949c5_11 a b).2 :=
  verified_pair check_93e482a949c5_11 a b
example : tests check_93e482a949c5_11 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第三十七条（节选）　公共图书馆应当通过其网站或者其他方式将服务范围、内容、时间及借阅规则等基本服务信息向社会公众公示；除遇不可抗力外，闭馆或者变更开放时间应当提前公告。
义务和义务分句分别核对
-/
def check_34b61cae5968_37 : Rule :=
  ⟨⟨"公共图书馆", .duty, "通过其网站或者其他方式将服务范围、内容、时间及借阅规则等基本服务信息向社会公众公示"⟩, ⟨"除遇不可抗力外，闭馆或者变更开放时间", .duty, "提前公告"⟩⟩
theorem rule_34b61cae5968_37 (a b : Evidence) :
    verified check_34b61cae5968_37.first a (review check_34b61cae5968_37 a b).1 ∧
    verified check_34b61cae5968_37.second b (review check_34b61cae5968_37 a b).2 :=
  verified_pair check_34b61cae5968_37 a b
example : tests check_34b61cae5968_37 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第三十四条（节选）　项目申报不得虚构或者伪造扶贫开发项目，也不得在同一年度以相同内容向不同部门重复申报。
禁令和禁令分句分别核对
-/
def check_e3cbfb10407a_34 : Rule :=
  ⟨⟨"项目申报", .ban, "虚构或者伪造扶贫开发项目"⟩, ⟨"也", .ban, "在同一年度以相同内容向不同部门重复申报"⟩⟩
theorem rule_e3cbfb10407a_34 (a b : Evidence) :
    verified check_e3cbfb10407a_34.first a (review check_e3cbfb10407a_34 a b).1 ∧
    verified check_e3cbfb10407a_34.second b (review check_e3cbfb10407a_34 a b).2 :=
  verified_pair check_e3cbfb10407a_34 a b
example : tests check_e3cbfb10407a_34 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十五条（节选）　有关部门处理本条例规定的涉侨事项，应当告知同级人民政府负责侨务工作的机构和归国华侨联合会；对重大涉侨事件的处理，应当事先告知省级人民政府负责侨务工作的机构和归国华侨联合会。
义务和义务分句分别核对
-/
def check_3b792411e3e0_35 : Rule :=
  ⟨⟨"有关部门处理本条例规定的涉侨事项，", .duty, "告知同级人民政府负责侨务工作的机构和归国华侨联合会"⟩, ⟨"对重大涉侨事件的处理，", .duty, "事先告知省级人民政府负责侨务工作的机构和归国华侨联合会"⟩⟩
theorem rule_3b792411e3e0_35 (a b : Evidence) :
    verified check_3b792411e3e0_35.first a (review check_3b792411e3e0_35 a b).1 ∧
    verified check_3b792411e3e0_35.second b (review check_3b792411e3e0_35 a b).2 :=
  verified_pair check_3b792411e3e0_35 a b
example : tests check_3b792411e3e0_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第二十四条（节选）　县级以上地方人民政府应当按照古树名木等级给予日常养护责任人适当养护补助，可以根据养护状况、费用支出等情况给予养护责任人适当奖励。
义务和选项分句分别核对
-/
def check_b4d576b45b1a_24 : Rule :=
  ⟨⟨"县级以上地方人民政府", .duty, "按照古树名木等级给予日常养护责任人适当养护补助"⟩, ⟨"", .option, "根据养护状况、费用支出等情况给予养护责任人适当奖励"⟩⟩
theorem rule_b4d576b45b1a_24 (a b : Evidence) :
    verified check_b4d576b45b1a_24.first a (review check_b4d576b45b1a_24 a b).1 ∧
    verified check_b4d576b45b1a_24.second b (review check_b4d576b45b1a_24 a b).2 :=
  verified_pair check_b4d576b45b1a_24 a b
example : tests check_b4d576b45b1a_24 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第三条（节选）　嘉陵江流域生态环境保护应当坚持统筹协调、科学规划、创新驱动、系统治理；嘉陵江流域经济社会发展，应当坚持生态优先、绿色发展，共抓大保护、不搞大开发。
义务和义务分句分别核对
-/
def check_2776517efd7d_3 : Rule :=
  ⟨⟨"嘉陵江流域生态环境保护", .duty, "坚持统筹协调、科学规划、创新驱动、系统治理"⟩, ⟨"嘉陵江流域经济社会发展，", .duty, "坚持生态优先、绿色发展，共抓大保护、不搞大开发"⟩⟩
theorem rule_2776517efd7d_3 (a b : Evidence) :
    verified check_2776517efd7d_3.first a (review check_2776517efd7d_3 a b).1 ∧
    verified check_2776517efd7d_3.second b (review check_2776517efd7d_3 a b).2 :=
  verified_pair check_2776517efd7d_3 a b
example : tests check_2776517efd7d_3 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第七十二条（节选）　嘉陵江流域县级以上地方人民政府生态环境主管部门应当加强污染地块风险管控与修复活动过程监管，防止在风险管控与修复过程中对地块及其周边环境造成二次污染，治理与修复过程中产生的废水、废气和固体废物，应当按照国家有关规定进行处理或者处置，并达到国家或者地方规定的环境标准和要求。
义务和义务分句分别核对
-/
def check_2776517efd7d_72 : Rule :=
  ⟨⟨"嘉陵江流域县级以上地方人民政府生态环境主管部门", .duty, "加强污染地块风险管控与修复活动过程监管，防止在风险管控与修复过程中对地块及其周边环境造成二次污染，治理与修复过程中产生的废水、废气和固体废物"⟩, ⟨"", .duty, "按照国家有关规定进行处理或者处置，并达到国家或者地方规定的环境标准和要求"⟩⟩
theorem rule_2776517efd7d_72 (a b : Evidence) :
    verified check_2776517efd7d_72.first a (review check_2776517efd7d_72 a b).1 ∧
    verified check_2776517efd7d_72.second b (review check_2776517efd7d_72 a b).2 :=
  verified_pair check_2776517efd7d_72 a b
example : tests check_2776517efd7d_72 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十三条（节选）　因大风、大雨、大雪、大雾等恶劣气象条件危及生产、施工、经营场所安全的，应当停止作业；因特殊情况确需作业的，应当采取保证安全的专门措施。
义务和义务分句分别核对
-/
def check_57de30009e03_33 : Rule :=
  ⟨⟨"因大风、大雨、大雪、大雾等恶劣气象条件危及生产、施工、经营场所安全的，", .duty, "停止作业"⟩, ⟨"因特殊情况确需作业的，", .duty, "采取保证安全的专门措施"⟩⟩
theorem rule_57de30009e03_33 (a b : Evidence) :
    verified check_57de30009e03_33.first a (review check_57de30009e03_33 a b).1 ∧
    verified check_57de30009e03_33.second b (review check_57de30009e03_33 a b).2 :=
  verified_pair check_57de30009e03_33 a b
example : tests check_57de30009e03_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十条（节选）　禁止任何组织或者个人以宗教名义进行广告活动、市场营销等商业宣传，禁止投资、承包经营宗教活动场所或者大型露天宗教造像。
禁令和禁令分句分别核对
-/
def check_41b71eea06fb_60 : Rule :=
  ⟨⟨"", .ban, "任何组织或者个人以宗教名义进行广告活动、市场营销等商业宣传"⟩, ⟨"", .ban, "投资、承包经营宗教活动场所或者大型露天宗教造像"⟩⟩
theorem rule_41b71eea06fb_60 (a b : Evidence) :
    verified check_41b71eea06fb_60.first a (review check_41b71eea06fb_60 a b).1 ∧
    verified check_41b71eea06fb_60.second b (review check_41b71eea06fb_60 a b).2 :=
  verified_pair check_41b71eea06fb_60 a b
example : tests check_41b71eea06fb_60 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十八条（节选）　外国人可以在本省境内依法参加宗教活动；可以邀请中国宗教教职人员为其举行洗礼、婚礼、葬礼和道场法会等宗教仪式。
选项和选项分句分别核对
-/
def check_41b71eea06fb_68 : Rule :=
  ⟨⟨"外国人", .option, "在本省境内依法参加宗教活动"⟩, ⟨"", .option, "邀请中国宗教教职人员为其举行洗礼、婚礼、葬礼和道场法会等宗教仪式"⟩⟩
theorem rule_41b71eea06fb_68 (a b : Evidence) :
    verified check_41b71eea06fb_68.first a (review check_41b71eea06fb_68 a b).1 ∧
    verified check_41b71eea06fb_68.second b (review check_41b71eea06fb_68 a b).2 :=
  verified_pair check_41b71eea06fb_68 a b
example : tests check_41b71eea06fb_68 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第二十六条（节选）　县级以上地方人民政府对本级人民政府有关部门和下级人民政府应当每五年至少实施一次专项督导或者综合督导；县级人民政府教育督导机构对本行政区域内的学校，应当每三至五年实施一次综合督导。
义务和义务分句分别核对
-/
def check_caffaa55116a_26 : Rule :=
  ⟨⟨"县级以上地方人民政府对本级人民政府有关部门和下级人民政府", .duty, "每五年至少实施一次专项督导或者综合督导"⟩, ⟨"县级人民政府教育督导机构对本行政区域内的学校，", .duty, "每三至五年实施一次综合督导"⟩⟩
theorem rule_caffaa55116a_26 (a b : Evidence) :
    verified check_caffaa55116a_26.first a (review check_caffaa55116a_26 a b).1 ∧
    verified check_caffaa55116a_26.second b (review check_caffaa55116a_26 a b).2 :=
  verified_pair check_caffaa55116a_26 a b
example : tests check_caffaa55116a_26 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十八条（节选）　承担本条例第二十三条所列建设项目的设计、施工单位，必须具有相应的资质等级证书，并按照资质等级所核定的经营范围承担设计、施工任务，严禁无证或越级承担设计、施工任务。
义务和禁令分句分别核对
-/
def check_2ae89507143a_28 : Rule :=
  ⟨⟨"承担本条例第二十三条所列建设项目的设计、施工单位，", .duty, "具有相应的资质等级证书，并按照资质等级所核定的经营范围承担设计、施工任务"⟩, ⟨"", .ban, "无证或越级承担设计、施工任务"⟩⟩
theorem rule_2ae89507143a_28 (a b : Evidence) :
    verified check_2ae89507143a_28.first a (review check_2ae89507143a_28 a b).1 ∧
    verified check_2ae89507143a_28.second b (review check_2ae89507143a_28 a b).2 :=
  verified_pair check_2ae89507143a_28 a b
example : tests check_2ae89507143a_28 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第八条（节选）　自愿实行火葬的，依照本条例执行，他人不得干涉；（二）宗教教职人员死亡后，可以按宗教习俗安置、处理遗体。
禁令和选项分句分别核对
-/
def check_9ebfc8ee6000_8 : Rule :=
  ⟨⟨"自愿实行火葬的，依照本条例执行，他人", .ban, "干涉"⟩, ⟨"（二）宗教教职人员死亡后，", .option, "按宗教习俗安置、处理遗体"⟩⟩
theorem rule_9ebfc8ee6000_8 (a b : Evidence) :
    verified check_9ebfc8ee6000_8.first a (review check_9ebfc8ee6000_8 a b).1 ∧
    verified check_9ebfc8ee6000_8.second b (review check_9ebfc8ee6000_8 a b).2 :=
  verified_pair check_9ebfc8ee6000_8 a b
example : tests check_9ebfc8ee6000_8 =
    [.prohibitedSeen, .chosen, .prohibitedSeen, .unused, .notSeen, .chosen, .notSeen, .unused, .outside, .chosen,
     .notSeen, .outside, .pending, .chosen, .notSeen, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第三十五条（节选）　具有历史文化价值的水利工程，应当按照其原有的功能、建筑特点和历史风貌进行管理和保护，任何单位和个人不得侵占、损毁。
义务和禁令分句分别核对
-/
def check_1ef748246169_35 : Rule :=
  ⟨⟨"具有历史文化价值的水利工程，", .duty, "按照其原有的功能、建筑特点和历史风貌进行管理和保护"⟩, ⟨"任何单位和个人", .ban, "侵占、损毁"⟩⟩
theorem rule_1ef748246169_35 (a b : Evidence) :
    verified check_1ef748246169_35.first a (review check_1ef748246169_35 a b).1 ∧
    verified check_1ef748246169_35.second b (review check_1ef748246169_35 a b).2 :=
  verified_pair check_1ef748246169_35 a b
example : tests check_1ef748246169_35 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第七十六条（节选）　业主专有部分出现危害安全、妨碍公共利益及其他影响物业正常使用情形时，业主或者物业使用人应当及时养护、维修，相邻业主应当提供便利。
义务和义务分句分别核对
-/
def check_c3961b007c34_76 : Rule :=
  ⟨⟨"业主专有部分出现危害安全、妨碍公共利益及其他影响物业正常使用情形时，业主或者物业使用人", .duty, "及时养护、维修"⟩, ⟨"相邻业主", .duty, "提供便利"⟩⟩
theorem rule_c3961b007c34_76 (a b : Evidence) :
    verified check_c3961b007c34_76.first a (review check_c3961b007c34_76 a b).1 ∧
    verified check_c3961b007c34_76.second b (review check_c3961b007c34_76 a b).2 :=
  verified_pair check_c3961b007c34_76 a b
example : tests check_c3961b007c34_76 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十二条（节选）　知识产权纠纷经过行政机关或者依法设立的调解组织调解，当事人达成调解协议的，各方当事人可以共同向有管辖权的人民法院申请确认知识产权调解协议，人民法院应当予以审查并依法作出裁定。
选项和义务分句分别核对
-/
def check_679f42f8e08b_42 : Rule :=
  ⟨⟨"知识产权纠纷经过行政机关或者依法设立的调解组织调解，当事人达成调解协议的，各方当事人", .option, "共同向有管辖权的人民法院申请确认知识产权调解协议"⟩, ⟨"人民法院", .duty, "予以审查并依法作出裁定"⟩⟩
theorem rule_679f42f8e08b_42 (a b : Evidence) :
    verified check_679f42f8e08b_42.first a (review check_679f42f8e08b_42 a b).1 ∧
    verified check_679f42f8e08b_42.second b (review check_679f42f8e08b_42 a b).2 :=
  verified_pair check_679f42f8e08b_42 a b
example : tests check_679f42f8e08b_42 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第十九条（节选）　科技、教育、文化、卫生工作者应当带头向公众传授科学技术知识，新闻工作者应当利用新闻媒体，做好科普宣传工作。
义务和义务分句分别核对
-/
def check_25cf2ed37aa3_19 : Rule :=
  ⟨⟨"科技、教育、文化、卫生工作者", .duty, "带头向公众传授科学技术知识"⟩, ⟨"新闻工作者", .duty, "利用新闻媒体，做好科普宣传工作"⟩⟩
theorem rule_25cf2ed37aa3_19 (a b : Evidence) :
    verified check_25cf2ed37aa3_19.first a (review check_25cf2ed37aa3_19 a b).1 ∧
    verified check_25cf2ed37aa3_19.second b (review check_25cf2ed37aa3_19 a b).2 :=
  verified_pair check_25cf2ed37aa3_19 a b
example : tests check_25cf2ed37aa3_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第二十二条（节选）　建设工程选址，应当尽可能避开不可移动红色资源；因特殊情况不能避开的，对不可移动红色资源应当尽可能实施原址保护。
义务和义务分句分别核对
-/
def check_0896c3aaf8a9_22 : Rule :=
  ⟨⟨"建设工程选址，", .duty, "尽可能避开不可移动红色资源"⟩, ⟨"因特殊情况不能避开的，对不可移动红色资源", .duty, "尽可能实施原址保护"⟩⟩
theorem rule_0896c3aaf8a9_22 (a b : Evidence) :
    verified check_0896c3aaf8a9_22.first a (review check_0896c3aaf8a9_22 a b).1 ∧
    verified check_0896c3aaf8a9_22.second b (review check_0896c3aaf8a9_22 a b).2 :=
  verified_pair check_0896c3aaf8a9_22 a b
example : tests check_0896c3aaf8a9_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十八条（节选）　为保障航道畅通和通航安全，确需上游水工程加大下泄流量的，交通运输主管部门应当会同水行政、能源等部门及时协调处理，相关运行单位应当予以配合。
义务和义务分句分别核对
-/
def check_ffaa3a4b6ce0_28 : Rule :=
  ⟨⟨"为保障航道畅通和通航安全，确需上游水工程加大下泄流量的，交通运输主管部门", .duty, "会同水行政、能源等部门及时协调处理"⟩, ⟨"相关运行单位", .duty, "予以配合"⟩⟩
theorem rule_ffaa3a4b6ce0_28 (a b : Evidence) :
    verified check_ffaa3a4b6ce0_28.first a (review check_ffaa3a4b6ce0_28 a b).1 ∧
    verified check_ffaa3a4b6ce0_28.second b (review check_ffaa3a4b6ce0_28 a b).2 :=
  verified_pair check_ffaa3a4b6ce0_28 a b
example : tests check_ffaa3a4b6ce0_28 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第二十六条（节选）　行政执法监督应当坚持问题导向，以主动监督为主，采取日常监督和专项监督相结合的方式，可以通过抽查、暗访等手段，增强监督的针对性、实效性。
义务和选项分句分别核对
-/
def check_1f564556526d_26 : Rule :=
  ⟨⟨"行政执法监督", .duty, "坚持问题导向，以主动监督为主，采取日常监督和专项监督相结合的方式"⟩, ⟨"", .option, "通过抽查、暗访等手段，增强监督的针对性、实效性"⟩⟩
theorem rule_1f564556526d_26 (a b : Evidence) :
    verified check_1f564556526d_26.first a (review check_1f564556526d_26 a b).1 ∧
    verified check_1f564556526d_26.second b (review check_1f564556526d_26 a b).2 :=
  verified_pair check_1f564556526d_26 a b
example : tests check_1f564556526d_26 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
