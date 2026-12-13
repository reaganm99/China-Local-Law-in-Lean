import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十九条（节选）　企业可以通过综合服务平台一次性递交口岸监管部门需要的标准化电子信息，口岸监管部门应当通过平台反馈处理结果。
选项和义务分句分别核对
-/
def check_717d784f77f3_19 : Rule :=
  ⟨⟨"企业", .option, "通过综合服务平台一次性递交口岸监管部门需要的标准化电子信息"⟩, ⟨"口岸监管部门", .duty, "通过平台反馈处理结果"⟩⟩
theorem rule_717d784f77f3_19 (a b : Evidence) :
    verified check_717d784f77f3_19.first a (review check_717d784f77f3_19 a b).1 ∧
    verified check_717d784f77f3_19.second b (review check_717d784f77f3_19 a b).2 :=
  verified_pair check_717d784f77f3_19 a b
example : tests check_717d784f77f3_19 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十八条（节选）　自贸试验区片区应当创新事中事后监管体制，可以依法探索开展相对集中行政执法，建立集中统一、风险可控、信息化程度高的综合行政执法体系。
义务和选项分句分别核对
-/
def check_717d784f77f3_58 : Rule :=
  ⟨⟨"自贸试验区片区", .duty, "创新事中事后监管体制"⟩, ⟨"", .option, "依法探索开展相对集中行政执法，建立集中统一、风险可控、信息化程度高的综合行政执法体系"⟩⟩
theorem rule_717d784f77f3_58 (a b : Evidence) :
    verified check_717d784f77f3_58.first a (review check_717d784f77f3_58 a b).1 ∧
    verified check_717d784f77f3_58.second b (review check_717d784f77f3_58 a b).2 :=
  verified_pair check_717d784f77f3_58 a b
example : tests check_717d784f77f3_58 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第九条（节选）　省农业农村主管部门应当在农作物种质资源库（圃）、种质资源保护区和保护地设立保护标志，任何单位和个人不得破坏或者擅自移动保护标志。
义务和禁令分句分别核对
-/
def check_84f422e01734_9 : Rule :=
  ⟨⟨"省农业农村主管部门", .duty, "在农作物种质资源库（圃）、种质资源保护区和保护地设立保护标志"⟩, ⟨"任何单位和个人", .ban, "破坏或者擅自移动保护标志"⟩⟩
theorem rule_84f422e01734_9 (a b : Evidence) :
    verified check_84f422e01734_9.first a (review check_84f422e01734_9 a b).1 ∧
    verified check_84f422e01734_9.second b (review check_84f422e01734_9 a b).2 :=
  verified_pair check_84f422e01734_9 a b
example : tests check_84f422e01734_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第十七条（节选）　专门委员会、常务委员会工作机构或者法制工作机构审查中，发现规范性文件可能存在本条例第十条所列情形的，可以通过电话、函询等形式向制定机关进行询问，要求制定机关按时说明有关情况、补充相关材料，制定机关应当予以配合。
选项和义务分句分别核对
-/
def check_21c4442da8a2_17 : Rule :=
  ⟨⟨"专门委员会、常务委员会工作机构或者法制工作机构审查中，发现规范性文件可能存在本条例第十条所列情形的，", .option, "通过电话、函询等形式向制定机关进行询问，要求制定机关按时说明有关情况、补充相关材料"⟩, ⟨"制定机关", .duty, "予以配合"⟩⟩
theorem rule_21c4442da8a2_17 (a b : Evidence) :
    verified check_21c4442da8a2_17.first a (review check_21c4442da8a2_17 a b).1 ∧
    verified check_21c4442da8a2_17.second b (review check_21c4442da8a2_17 a b).2 :=
  verified_pair check_21c4442da8a2_17 a b
example : tests check_21c4442da8a2_17 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第十八条（节选）　供热单位与热源单位、供热单位与用户应当在供热期前分别依法订立供用热合同，供热单位不得拒绝用户合理的订立合同要求。
义务和禁令分句分别核对
-/
def check_0020b69fd860_18 : Rule :=
  ⟨⟨"供热单位与热源单位、供热单位与用户", .duty, "在供热期前分别依法订立供用热合同"⟩, ⟨"供热单位", .ban, "拒绝用户合理的订立合同要求"⟩⟩
theorem rule_0020b69fd860_18 (a b : Evidence) :
    verified check_0020b69fd860_18.first a (review check_0020b69fd860_18 a b).1 ∧
    verified check_0020b69fd860_18.second b (review check_0020b69fd860_18 a b).2 :=
  verified_pair check_0020b69fd860_18 a b
example : tests check_0020b69fd860_18 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十三条（节选）　学前教育经费应当纳入县以上人民政府财政预算，已拨付的各级教育经费用于学前教育的比例，应当与本地区学前教育基本公共服务的需要相适应。
义务和义务分句分别核对
-/
def check_c9f258317277_33 : Rule :=
  ⟨⟨"学前教育经费", .duty, "纳入县以上人民政府财政预算，已拨付的各级教育经费用于学前教育的比例"⟩, ⟨"", .duty, "与本地区学前教育基本公共服务的需要相适应"⟩⟩
theorem rule_c9f258317277_33 (a b : Evidence) :
    verified check_c9f258317277_33.first a (review check_c9f258317277_33 a b).1 ∧
    verified check_c9f258317277_33.second b (review check_c9f258317277_33 a b).2 :=
  verified_pair check_c9f258317277_33 a b
example : tests check_c9f258317277_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第十九条（节选）　学校租用经营性车辆的，应当选择合法的车辆运输经营者，其车辆和从业人员应当符合行业有关规定，并与租用单位签订安全责任书。
义务和义务分句分别核对
-/
def check_343cf70ce6f5_19 : Rule :=
  ⟨⟨"学校租用经营性车辆的，", .duty, "选择合法的车辆运输经营者"⟩, ⟨"其车辆和从业人员", .duty, "符合行业有关规定，并与租用单位签订安全责任书"⟩⟩
theorem rule_343cf70ce6f5_19 (a b : Evidence) :
    verified check_343cf70ce6f5_19.first a (review check_343cf70ce6f5_19 a b).1 ∧
    verified check_343cf70ce6f5_19.second b (review check_343cf70ce6f5_19 a b).2 :=
  verified_pair check_343cf70ce6f5_19 a b
example : tests check_343cf70ce6f5_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第三十二条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，禁止以宗教名义进行商业宣传。
禁令和禁令分句分别核对
-/
def check_882c7199b59d_32 : Rule :=
  ⟨⟨"", .ban, "投资、承包经营宗教活动场所或者大型露天宗教造像"⟩, ⟨"", .ban, "以宗教名义进行商业宣传"⟩⟩
theorem rule_882c7199b59d_32 (a b : Evidence) :
    verified check_882c7199b59d_32.first a (review check_882c7199b59d_32 a b).1 ∧
    verified check_882c7199b59d_32.second b (review check_882c7199b59d_32 a b).2 :=
  verified_pair check_882c7199b59d_32 a b
example : tests check_882c7199b59d_32 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第九条（节选）　各级人民政府用于基本建设和技术改造的经费，应当有一定比例用于科技成果转化；用于科学技术的经费，应当有不低于50％的比例用于科技成果转化。
义务和义务分句分别核对
-/
def check_41c39ffe8a20_9 : Rule :=
  ⟨⟨"各级人民政府用于基本建设和技术改造的经费，", .duty, "有一定比例用于科技成果转化"⟩, ⟨"用于科学技术的经费，", .duty, "有不低于50％的比例用于科技成果转化"⟩⟩
theorem rule_41c39ffe8a20_9 (a b : Evidence) :
    verified check_41c39ffe8a20_9.first a (review check_41c39ffe8a20_9 a b).1 ∧
    verified check_41c39ffe8a20_9.second b (review check_41c39ffe8a20_9 a b).2 :=
  verified_pair check_41c39ffe8a20_9 a b
example : tests check_41c39ffe8a20_9 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第二十四条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_fb49ccef8641_24 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_fb49ccef8641_24 (a b : Evidence) :
    verified check_fb49ccef8641_24.first a (review check_fb49ccef8641_24 a b).1 ∧
    verified check_fb49ccef8641_24.second b (review check_fb49ccef8641_24 a b).2 :=
  verified_pair check_fb49ccef8641_24 a b
example : tests check_fb49ccef8641_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第二十二条（节选）　因土地承包经营发生纠纷，当事人请求村民委员会或者乡（镇）人民政府调解的，村民委员会或者乡（镇）人民政府应当受理，不得拒绝，并在查明事实的基础上，积极促成当事人和解。
义务和禁令分句分别核对
-/
def check_06a8b8388e5b_22 : Rule :=
  ⟨⟨"因土地承包经营发生纠纷，当事人请求村民委员会或者乡（镇）人民政府调解的，村民委员会或者乡（镇）人民政府", .duty, "受理"⟩, ⟨"", .ban, "拒绝，并在查明事实的基础上，积极促成当事人和解"⟩⟩
theorem rule_06a8b8388e5b_22 (a b : Evidence) :
    verified check_06a8b8388e5b_22.first a (review check_06a8b8388e5b_22 a b).1 ∧
    verified check_06a8b8388e5b_22.second b (review check_06a8b8388e5b_22 a b).2 :=
  verified_pair check_06a8b8388e5b_22 a b
example : tests check_06a8b8388e5b_22 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十二条（节选）　省、市、县人民代表大会常务委员会应当通过执法检查、听取专项工作报告等形式对城乡规划实施情况进行监督，必要时可以作出决议、决定。
义务和选项分句分别核对
-/
def check_13dc0411ae5a_42 : Rule :=
  ⟨⟨"省、市、县人民代表大会常务委员会", .duty, "通过执法检查、听取专项工作报告等形式对城乡规划实施情况进行监督"⟩, ⟨"必要时", .option, "作出决议、决定"⟩⟩
theorem rule_13dc0411ae5a_42 (a b : Evidence) :
    verified check_13dc0411ae5a_42.first a (review check_13dc0411ae5a_42 a b).1 ∧
    verified check_13dc0411ae5a_42.second b (review check_13dc0411ae5a_42 a b).2 :=
  verified_pair check_13dc0411ae5a_42 a b
example : tests check_13dc0411ae5a_42 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第六条（节选）　上级工会依据《工会法》和本规定，可以到基层单位指导、帮助组建工会，任何单位和个人不得阻挠。
选项和禁令分句分别核对
-/
def check_d70e081f13f4_6 : Rule :=
  ⟨⟨"上级工会依据《工会法》和本规定，", .option, "到基层单位指导、帮助组建工会"⟩, ⟨"任何单位和个人", .ban, "阻挠"⟩⟩
theorem rule_d70e081f13f4_6 (a b : Evidence) :
    verified check_d70e081f13f4_6.first a (review check_d70e081f13f4_6 a b).1 ∧
    verified check_d70e081f13f4_6.second b (review check_d70e081f13f4_6 a b).2 :=
  verified_pair check_d70e081f13f4_6 a b
example : tests check_d70e081f13f4_6 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第十一条（节选）　企业、事业单位、社会组织工会应当独立设置，任何组织和个人不得随意撤销、合并工会组织。
义务和禁令分句分别核对
-/
def check_d70e081f13f4_11 : Rule :=
  ⟨⟨"企业、事业单位、社会组织工会", .duty, "独立设置"⟩, ⟨"任何组织和个人", .ban, "随意撤销、合并工会组织"⟩⟩
theorem rule_d70e081f13f4_11 (a b : Evidence) :
    verified check_d70e081f13f4_11.first a (review check_d70e081f13f4_11 a b).1 ∧
    verified check_d70e081f13f4_11.second b (review check_d70e081f13f4_11 a b).2 :=
  verified_pair check_d70e081f13f4_11 a b
example : tests check_d70e081f13f4_11 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第六条（节选）　国民经济的总体规划、城市规划及重大建设项目的布局，必须考虑防洪安全，必须有防洪除涝等方面的专项规划或者进行专项论证。
义务和义务分句分别核对
-/
def check_74cae7631d21_6 : Rule :=
  ⟨⟨"国民经济的总体规划、城市规划及重大建设项目的布局，", .duty, "考虑防洪安全"⟩, ⟨"", .duty, "有防洪除涝等方面的专项规划或者进行专项论证"⟩⟩
theorem rule_74cae7631d21_6 (a b : Evidence) :
    verified check_74cae7631d21_6.first a (review check_74cae7631d21_6 a b).1 ∧
    verified check_74cae7631d21_6.second b (review check_74cae7631d21_6 a b).2 :=
  verified_pair check_74cae7631d21_6 a b
example : tests check_74cae7631d21_6 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第十九条（节选）　施工单位必须按合同约定的工期组织施工，任何单位或个人不得擅自改变工期。
义务和禁令分句分别核对
-/
def check_9b8b0c46fd08_19 : Rule :=
  ⟨⟨"施工单位", .duty, "按合同约定的工期组织施工"⟩, ⟨"任何单位或个人", .ban, "擅自改变工期"⟩⟩
theorem rule_9b8b0c46fd08_19 (a b : Evidence) :
    verified check_9b8b0c46fd08_19.first a (review check_9b8b0c46fd08_19 a b).1 ∧
    verified check_9b8b0c46fd08_19.second b (review check_9b8b0c46fd08_19 a b).2 :=
  verified_pair check_9b8b0c46fd08_19 a b
example : tests check_9b8b0c46fd08_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第十八条（节选）　村民委员会主任、副主任的候选人人数应当分别比应选名额多一人；村民委员会委员候选人人数应当比应选名额多一至三人。
义务和义务分句分别核对
-/
def check_444f7ceef8f3_18 : Rule :=
  ⟨⟨"村民委员会主任、副主任的候选人人数", .duty, "分别比应选名额多一人"⟩, ⟨"村民委员会委员候选人人数", .duty, "比应选名额多一至三人"⟩⟩
theorem rule_444f7ceef8f3_18 (a b : Evidence) :
    verified check_444f7ceef8f3_18.first a (review check_444f7ceef8f3_18 a b).1 ∧
    verified check_444f7ceef8f3_18.second b (review check_444f7ceef8f3_18 a b).2 :=
  verified_pair check_444f7ceef8f3_18 a b
example : tests check_444f7ceef8f3_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第二十三条（节选）　选举村民委员会，可以由有选举权的村民一次投票选举主任、副主任和委员；也可以分次投票选举主任、副主任和委员。
选项和选项分句分别核对
-/
def check_444f7ceef8f3_23 : Rule :=
  ⟨⟨"选举村民委员会，", .option, "由有选举权的村民一次投票选举主任、副主任和委员"⟩, ⟨"也", .option, "分次投票选举主任、副主任和委员"⟩⟩
theorem rule_444f7ceef8f3_23 (a b : Evidence) :
    verified check_444f7ceef8f3_23.first a (review check_444f7ceef8f3_23 a b).1 ∧
    verified check_444f7ceef8f3_23.second b (review check_444f7ceef8f3_23 a b).2 :=
  verified_pair check_444f7ceef8f3_23 a b
example : tests check_444f7ceef8f3_23 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第三十二条（节选）　自然资源主管部门应当对采矿权人履行矿山地质环境保护与治理恢复义务的情况进行监督检查，相关责任人应当配合检查并提供必要的资料，如实反映情况。
义务和义务分句分别核对
-/
def check_df5549b40c7b_32 : Rule :=
  ⟨⟨"自然资源主管部门", .duty, "对采矿权人履行矿山地质环境保护与治理恢复义务的情况进行监督检查"⟩, ⟨"相关责任人", .duty, "配合检查并提供必要的资料，如实反映情况"⟩⟩
theorem rule_df5549b40c7b_32 (a b : Evidence) :
    verified check_df5549b40c7b_32.first a (review check_df5549b40c7b_32 a b).1 ∧
    verified check_df5549b40c7b_32.second b (review check_df5549b40c7b_32 a b).2 :=
  verified_pair check_df5549b40c7b_32 a b
example : tests check_df5549b40c7b_32 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第三十六条（节选）　发生劳动争议，职工可以与用人单位协商，也可以请工会或者第三方共同与用人单位协商，达成和解协议。
选项和选项分句分别核对
-/
def check_8c9a21e0286c_36 : Rule :=
  ⟨⟨"发生劳动争议，职工", .option, "与用人单位协商"⟩, ⟨"也", .option, "请工会或者第三方共同与用人单位协商，达成和解协议"⟩⟩
theorem rule_8c9a21e0286c_36 (a b : Evidence) :
    verified check_8c9a21e0286c_36.first a (review check_8c9a21e0286c_36 a b).1 ∧
    verified check_8c9a21e0286c_36.second b (review check_8c9a21e0286c_36 a b).2 :=
  verified_pair check_8c9a21e0286c_36 a b
example : tests check_8c9a21e0286c_36 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第五条（节选）　任何组织和个人不得实施危害信息系统安全的行为，不得利用信息系统从事危害国家安全、社会秩序和公共利益，以及侵害公民、法人和其他组织合法权益的活动。
禁令和禁令分句分别核对
-/
def check_f66d40c6aacc_5 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "实施危害信息系统安全的行为"⟩, ⟨"", .ban, "利用信息系统从事危害国家安全、社会秩序和公共利益，以及侵害公民、法人和其他组织合法权益的活动"⟩⟩
theorem rule_f66d40c6aacc_5 (a b : Evidence) :
    verified check_f66d40c6aacc_5.first a (review check_f66d40c6aacc_5 a b).1 ∧
    verified check_f66d40c6aacc_5.second b (review check_f66d40c6aacc_5 a b).2 :=
  verified_pair check_f66d40c6aacc_5 a b
example : tests check_f66d40c6aacc_5 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第二十八条（节选）　客运经营者及其从业人员收取旅客票款时，应当付给客票，并按照客票标明的车次、时间、地点运送旅客；除车辆无法继续行驶外，不得中途更换车辆或者将旅客移交他人运送。
义务和禁令分句分别核对
-/
def check_6d5bdf5144eb_28 : Rule :=
  ⟨⟨"客运经营者及其从业人员收取旅客票款时，", .duty, "付给客票，并按照客票标明的车次、时间、地点运送旅客"⟩, ⟨"除车辆无法继续行驶外，", .ban, "中途更换车辆或者将旅客移交他人运送"⟩⟩
theorem rule_6d5bdf5144eb_28 (a b : Evidence) :
    verified check_6d5bdf5144eb_28.first a (review check_6d5bdf5144eb_28 a b).1 ∧
    verified check_6d5bdf5144eb_28.second b (review check_6d5bdf5144eb_28 a b).2 :=
  verified_pair check_6d5bdf5144eb_28 a b
example : tests check_6d5bdf5144eb_28 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
