import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第八十二条（节选）　有关的专门委员会和常务委员会工作机构可以对报送备案的省、设区的市人民政府制定的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_acb76ce5812d_82 : Rule :=
  ⟨⟨"有关的专门委员会和常务委员会工作机构", .option, "对报送备案的省、设区的市人民政府制定的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_acb76ce5812d_82 (a b : Evidence) :
    verified check_acb76ce5812d_82.first a (review check_acb76ce5812d_82 a b).1 ∧
    verified check_acb76ce5812d_82.second b (review check_acb76ce5812d_82 a b).2 :=
  verified_pair check_acb76ce5812d_82 a b
example : tests check_acb76ce5812d_82 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五十一条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，禁止以宗教名义进行商业宣传。
禁令和禁令分句分别核对
-/
def check_111af4b3a8ea_51 : Rule :=
  ⟨⟨"", .ban, "投资、承包经营宗教活动场所或者大型露天宗教造像"⟩, ⟨"", .ban, "以宗教名义进行商业宣传"⟩⟩
theorem rule_111af4b3a8ea_51 (a b : Evidence) :
    verified check_111af4b3a8ea_51.first a (review check_111af4b3a8ea_51 a b).1 ∧
    verified check_111af4b3a8ea_51.second b (review check_111af4b3a8ea_51 a b).2 :=
  verified_pair check_111af4b3a8ea_51 a b
example : tests check_111af4b3a8ea_51 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第二十七条（节选）　学校和教师不得以任何名义占用节假日和休息时间组织学生上课或者集体补课，不得要求或者统一组织学生参加各类学科辅导、学科竞赛等活动。
禁令和禁令分句分别核对
-/
def check_f9114d1f9da8_27 : Rule :=
  ⟨⟨"学校和教师", .ban, "以任何名义占用节假日和休息时间组织学生上课或者集体补课"⟩, ⟨"", .ban, "要求或者统一组织学生参加各类学科辅导、学科竞赛等活动"⟩⟩
theorem rule_f9114d1f9da8_27 (a b : Evidence) :
    verified check_f9114d1f9da8_27.first a (review check_f9114d1f9da8_27 a b).1 ∧
    verified check_f9114d1f9da8_27.second b (review check_f9114d1f9da8_27 a b).2 :=
  verified_pair check_f9114d1f9da8_27 a b
example : tests check_f9114d1f9da8_27 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第四十条（节选）　县级以上人民政府教育行政部门和学校应当严格执行国家和本省制定的义务教育课程方案和课程计划，不得随意增加或者减少教学时间，并按照省人民政府教育行政部门关于中小学学期、寒暑假和作息时间的规定，控制学生在校学习时间。
义务和禁令分句分别核对
-/
def check_f9114d1f9da8_40 : Rule :=
  ⟨⟨"县级以上人民政府教育行政部门和学校", .duty, "严格执行国家和本省制定的义务教育课程方案和课程计划"⟩, ⟨"", .ban, "随意增加或者减少教学时间，并按照省人民政府教育行政部门关于中小学学期、寒暑假和作息时间的规定，控制学生在校学习时间"⟩⟩
theorem rule_f9114d1f9da8_40 (a b : Evidence) :
    verified check_f9114d1f9da8_40.first a (review check_f9114d1f9da8_40 a b).1 ∧
    verified check_f9114d1f9da8_40.second b (review check_f9114d1f9da8_40 a b).2 :=
  verified_pair check_f9114d1f9da8_40 a b
example : tests check_f9114d1f9da8_40 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四十六条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_ba99343dfed8_46 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_ba99343dfed8_46 (a b : Evidence) :
    verified check_ba99343dfed8_46.first a (review check_ba99343dfed8_46 a b).1 ∧
    verified check_ba99343dfed8_46.second b (review check_ba99343dfed8_46 a b).2 :=
  verified_pair check_ba99343dfed8_46 a b
example : tests check_ba99343dfed8_46 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第十条（节选）　人民代表大会专门委员会或者常务委员会工作机构应当将视察、调查中发现的问题和提出的意见，以书面形式交本级人民政府、人民法院、人民检察院研究，本级人民政府、人民法院、人民检察院应当在专项报告中作出回应。
义务和义务分句分别核对
-/
def check_8d5e0ad5b425_10 : Rule :=
  ⟨⟨"人民代表大会专门委员会或者常务委员会工作机构", .duty, "将视察、调查中发现的问题和提出的意见，以书面形式交本级人民政府、人民法院、人民检察院研究"⟩, ⟨"本级人民政府、人民法院、人民检察院", .duty, "在专项报告中作出回应"⟩⟩
theorem rule_8d5e0ad5b425_10 (a b : Evidence) :
    verified check_8d5e0ad5b425_10.first a (review check_8d5e0ad5b425_10 a b).1 ∧
    verified check_8d5e0ad5b425_10.second b (review check_8d5e0ad5b425_10 a b).2 :=
  verified_pair check_8d5e0ad5b425_10 a b
example : tests check_8d5e0ad5b425_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第十五条（节选）　主任会议通过的对人民政府专项工作报告的审议意见，应当由政府常务会议或者由政府办公会议研究处理；主任会议通过的对人民法院、人民检察院专项工作报告的审议意见，应当由审判委员会会议或者院长办公会、检察委员会会议或者检察长办公会研究处理。
义务和义务分句分别核对
-/
def check_8d5e0ad5b425_15 : Rule :=
  ⟨⟨"主任会议通过的对人民政府专项工作报告的审议意见，", .duty, "由政府常务会议或者由政府办公会议研究处理"⟩, ⟨"主任会议通过的对人民法院、人民检察院专项工作报告的审议意见，", .duty, "由审判委员会会议或者院长办公会、检察委员会会议或者检察长办公会研究处理"⟩⟩
theorem rule_8d5e0ad5b425_15 (a b : Evidence) :
    verified check_8d5e0ad5b425_15.first a (review check_8d5e0ad5b425_15 a b).1 ∧
    verified check_8d5e0ad5b425_15.second b (review check_8d5e0ad5b425_15 a b).2 :=
  verified_pair check_8d5e0ad5b425_15 a b
example : tests check_8d5e0ad5b425_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十六条（节选）　执法检查可以采取听取汇报、召开座谈会、实地考察、随机检查、个别走访、调阅案卷、网络调查等方式进行，并可以通过问卷调查、抽样调查、设立专线电话等途径收集情况。
选项和选项分句分别核对
-/
def check_8d5e0ad5b425_36 : Rule :=
  ⟨⟨"执法检查", .option, "采取听取汇报、召开座谈会、实地考察、随机检查、个别走访、调阅案卷、网络调查等方式进行"⟩, ⟨"并", .option, "通过问卷调查、抽样调查、设立专线电话等途径收集情况"⟩⟩
theorem rule_8d5e0ad5b425_36 (a b : Evidence) :
    verified check_8d5e0ad5b425_36.first a (review check_8d5e0ad5b425_36 a b).1 ∧
    verified check_8d5e0ad5b425_36.second b (review check_8d5e0ad5b425_36 a b).2 :=
  verified_pair check_8d5e0ad5b425_36 a b
example : tests check_8d5e0ad5b425_36 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第七十一条（节选）　常务委员会行使监督职权的情况，应当通过当地主要新闻媒体、常务委员会公报、网站、刊物等途径向社会公布，也可以通过召开新闻发布会或者记者招待会等方式向社会公布。
义务和选项分句分别核对
-/
def check_8d5e0ad5b425_71 : Rule :=
  ⟨⟨"常务委员会行使监督职权的情况，", .duty, "通过当地主要新闻媒体、常务委员会公报、网站、刊物等途径向社会公布"⟩, ⟨"也", .option, "通过召开新闻发布会或者记者招待会等方式向社会公布"⟩⟩
theorem rule_8d5e0ad5b425_71 (a b : Evidence) :
    verified check_8d5e0ad5b425_71.first a (review check_8d5e0ad5b425_71 a b).1 ∧
    verified check_8d5e0ad5b425_71.second b (review check_8d5e0ad5b425_71 a b).2 :=
  verified_pair check_8d5e0ad5b425_71 a b
example : tests check_8d5e0ad5b425_71 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第十三条（节选）　工会有权对用人单位侵犯职工合法权益的问题进行调查，有关单位及人员应当予以协助，并如实提供情况和资料。
权利和义务分句分别核对
-/
def check_a3679e52960b_13 : Rule :=
  ⟨⟨"工会", .right, "对用人单位侵犯职工合法权益的问题进行调查"⟩, ⟨"有关单位及人员", .duty, "予以协助，并如实提供情况和资料"⟩⟩
theorem rule_a3679e52960b_13 (a b : Evidence) :
    verified check_a3679e52960b_13.first a (review check_a3679e52960b_13 a b).1 ∧
    verified check_a3679e52960b_13.second b (review check_a3679e52960b_13 a b).2 :=
  verified_pair check_a3679e52960b_13 a b
example : tests check_a3679e52960b_13 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第十六条（节选）　依法必须进行公开招标的项目的招标公告，必须通过国务院发展计划部门或者省人民政府发展计划部门指定的报刊、信息网络或者其他媒介发布。
义务和义务分句分别核对
-/
def check_8362e02d1fea_16 : Rule :=
  ⟨⟨"依法", .duty, "进行公开招标的项目的招标公告"⟩, ⟨"", .duty, "通过国务院发展计划部门或者省人民政府发展计划部门指定的报刊、信息网络或者其他媒介发布"⟩⟩
theorem rule_8362e02d1fea_16 (a b : Evidence) :
    verified check_8362e02d1fea_16.first a (review check_8362e02d1fea_16 a b).1 ∧
    verified check_8362e02d1fea_16.second b (review check_8362e02d1fea_16 a b).2 :=
  verified_pair check_8362e02d1fea_16 a b
example : tests check_8362e02d1fea_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第二十二条（节选）　开标应当在招标文件确定的提交投标文件截止时间的同一时间公开进行；开标地点应当为招标文件预先确定的地点。
义务和义务分句分别核对
-/
def check_8362e02d1fea_22 : Rule :=
  ⟨⟨"开标", .duty, "在招标文件确定的提交投标文件截止时间的同一时间公开进行"⟩, ⟨"开标地点", .duty, "为招标文件预先确定的地点"⟩⟩
theorem rule_8362e02d1fea_22 (a b : Evidence) :
    verified check_8362e02d1fea_22.first a (review check_8362e02d1fea_22 a b).1 ∧
    verified check_8362e02d1fea_22.second b (review check_8362e02d1fea_22 a b).2 :=
  verified_pair check_8362e02d1fea_22 a b
example : tests check_8362e02d1fea_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第二十三条（节选）　依法必须招标项目的开标，应当接受有关行政监督部门的监督。
义务和义务分句分别核对
-/
def check_8362e02d1fea_23 : Rule :=
  ⟨⟨"依法", .duty, "招标项目的开标"⟩, ⟨"", .duty, "接受有关行政监督部门的监督"⟩⟩
theorem rule_8362e02d1fea_23 (a b : Evidence) :
    verified check_8362e02d1fea_23.first a (review check_8362e02d1fea_23 a b).1 ∧
    verified check_8362e02d1fea_23.second b (review check_8362e02d1fea_23 a b).2 :=
  verified_pair check_8362e02d1fea_23 a b
example : tests check_8362e02d1fea_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第五条（节选）　律师依法执业受法律保护，任何组织和个人不得干涉、阻碍律师依法执业，不得侵害律师的合法权益。
禁令和禁令分句分别核对
-/
def check_bc4e25ffa328_5 : Rule :=
  ⟨⟨"律师依法执业受法律保护，任何组织和个人", .ban, "干涉、阻碍律师依法执业"⟩, ⟨"", .ban, "侵害律师的合法权益"⟩⟩
theorem rule_bc4e25ffa328_5 (a b : Evidence) :
    verified check_bc4e25ffa328_5.first a (review check_bc4e25ffa328_5 a b).1 ∧
    verified check_bc4e25ffa328_5.second b (review check_bc4e25ffa328_5 a b).2 :=
  verified_pair check_bc4e25ffa328_5 a b
example : tests check_bc4e25ffa328_5 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二十七条（节选）　村镇建设不得破坏或者擅自移动国家设立的各种标志和界桩，不得妨碍交通、供排水和毗邻建筑的通风、采光。
禁令和禁令分句分别核对
-/
def check_b963c3a0416f_27 : Rule :=
  ⟨⟨"村镇建设", .ban, "破坏或者擅自移动国家设立的各种标志和界桩"⟩, ⟨"", .ban, "妨碍交通、供排水和毗邻建筑的通风、采光"⟩⟩
theorem rule_b963c3a0416f_27 (a b : Evidence) :
    verified check_b963c3a0416f_27.first a (review check_b963c3a0416f_27 a b).1 ∧
    verified check_b963c3a0416f_27.second b (review check_b963c3a0416f_27 a b).2 :=
  verified_pair check_b963c3a0416f_27 a b
example : tests check_b963c3a0416f_27 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第三十五条（节选）　从建制镇、集镇收取的城市维护建设税，必须按照国家规定用于建制镇、集镇的公用设施建设，任何单位不得截留、挪用。
义务和禁令分句分别核对
-/
def check_b963c3a0416f_35 : Rule :=
  ⟨⟨"从建制镇、集镇收取的城市维护建设税，", .duty, "按照国家规定用于建制镇、集镇的公用设施建设"⟩, ⟨"任何单位", .ban, "截留、挪用"⟩⟩
theorem rule_b963c3a0416f_35 (a b : Evidence) :
    verified check_b963c3a0416f_35.first a (review check_b963c3a0416f_35 a b).1 ∧
    verified check_b963c3a0416f_35.second b (review check_b963c3a0416f_35 a b).2 :=
  verified_pair check_b963c3a0416f_35 a b
example : tests check_b963c3a0416f_35 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十条（节选）　矿山企业和个体采矿户必须在采矿许可证批准的范围和标高内开采矿产资源，禁止越界或者越层开采。
义务和禁令分句分别核对
-/
def check_b5e7776a47e1_20 : Rule :=
  ⟨⟨"矿山企业和个体采矿户", .duty, "在采矿许可证批准的范围和标高内开采矿产资源"⟩, ⟨"", .ban, "越界或者越层开采"⟩⟩
theorem rule_b5e7776a47e1_20 (a b : Evidence) :
    verified check_b5e7776a47e1_20.first a (review check_b5e7776a47e1_20 a b).1 ∧
    verified check_b5e7776a47e1_20.second b (review check_b5e7776a47e1_20 a b).2 :=
  verified_pair check_b5e7776a47e1_20 a b
example : tests check_b5e7776a47e1_20 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十六条（节选）　经营者在农副产品收购和农业生产资料销售过程中，应当正确使用计量器具进行交易和评定等级，不得多收少计，缺秤少量，损害农民利益。
义务和禁令分句分别核对
-/
def check_e319d6a5d829_26 : Rule :=
  ⟨⟨"经营者在农副产品收购和农业生产资料销售过程中，", .duty, "正确使用计量器具进行交易和评定等级"⟩, ⟨"", .ban, "多收少计，缺秤少量，损害农民利益"⟩⟩
theorem rule_e319d6a5d829_26 (a b : Evidence) :
    verified check_e319d6a5d829_26.first a (review check_e319d6a5d829_26 a b).1 ∧
    verified check_e319d6a5d829_26.second b (review check_e319d6a5d829_26 a b).2 :=
  verified_pair check_e319d6a5d829_26 a b
example : tests check_e319d6a5d829_26 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
