import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三条（节选）　常务委员会审议议案、决定问题，应当充分发扬民主，实行民主集中制的原则；应当实事求是，严格依法办事。
义务和义务分句分别核对
-/
def check_b034799a37f9_3 : Rule :=
  ⟨⟨"常务委员会审议议案、决定问题，", .duty, "充分发扬民主，实行民主集中制的原则"⟩, ⟨"", .duty, "实事求是，严格依法办事"⟩⟩
theorem rule_b034799a37f9_3 (a b : Evidence) :
    verified check_b034799a37f9_3.first a (review check_b034799a37f9_3 a b).1 ∧
    verified check_b034799a37f9_3.second b (review check_b034799a37f9_3 a b).2 :=
  verified_pair check_b034799a37f9_3 a b
example : tests check_b034799a37f9_3 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第二十五条（节选）　企业工会应当在工资集体协商开始的五个工作日之前向上级工会报告，上级工会可以指派人员对职工协商代表进行业务培训、指导，或者参与协商。
义务和选项分句分别核对
-/
def check_4a1dbb6d9782_25 : Rule :=
  ⟨⟨"企业工会", .duty, "在工资集体协商开始的五个工作日之前向上级工会报告"⟩, ⟨"上级工会", .option, "指派人员对职工协商代表进行业务培训、指导，或者参与协商"⟩⟩
theorem rule_4a1dbb6d9782_25 (a b : Evidence) :
    verified check_4a1dbb6d9782_25.first a (review check_4a1dbb6d9782_25 a b).1 ∧
    verified check_4a1dbb6d9782_25.second b (review check_4a1dbb6d9782_25 a b).2 :=
  verified_pair check_4a1dbb6d9782_25 a b
example : tests check_4a1dbb6d9782_25 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第三十五条（节选）　工资集体协商过程中发生争议时，经双方协商不能达成一致的，一方或者双方可以向人力资源社会保障行政部门申请调解；未提出申请的，人力资源社会保障行政部门认为必要时，也可以会同同级工会、企业代表组织和双方协商代表，共同处理工资集体协商争议。
选项和选项分句分别核对
-/
def check_4a1dbb6d9782_35 : Rule :=
  ⟨⟨"工资集体协商过程中发生争议时，经双方协商不能达成一致的，一方或者双方", .option, "向人力资源社会保障行政部门申请调解"⟩, ⟨"未提出申请的，人力资源社会保障行政部门认为必要时，也", .option, "会同同级工会、企业代表组织和双方协商代表，共同处理工资集体协商争议"⟩⟩
theorem rule_4a1dbb6d9782_35 (a b : Evidence) :
    verified check_4a1dbb6d9782_35.first a (review check_4a1dbb6d9782_35 a b).1 ∧
    verified check_4a1dbb6d9782_35.second b (review check_4a1dbb6d9782_35 a b).2 :=
  verified_pair check_4a1dbb6d9782_35 a b
example : tests check_4a1dbb6d9782_35 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第六十三条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_527de15b9cc5_63 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_527de15b9cc5_63 (a b : Evidence) :
    verified check_527de15b9cc5_63.first a (review check_527de15b9cc5_63 a b).1 ∧
    verified check_527de15b9cc5_63.second b (review check_527de15b9cc5_63 a b).2 :=
  verified_pair check_527de15b9cc5_63 a b
example : tests check_527de15b9cc5_63 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十三条（节选）　国土空间规划应当严格执行，任何单位和个人不得擅自修改。
义务和禁令分句分别核对
-/
def check_6e04ed47fe64_13 : Rule :=
  ⟨⟨"国土空间规划", .duty, "严格执行"⟩, ⟨"任何单位和个人", .ban, "擅自修改"⟩⟩
theorem rule_6e04ed47fe64_13 (a b : Evidence) :
    verified check_6e04ed47fe64_13.first a (review check_6e04ed47fe64_13 a b).1 ∧
    verified check_6e04ed47fe64_13.second b (review check_6e04ed47fe64_13 a b).2 :=
  verified_pair check_6e04ed47fe64_13 a b
example : tests check_6e04ed47fe64_13 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第三十五条（节选）　保险人及其工作人员、保险代理人、保险经纪人在办理保险业务活动中，不得有欺骗行为，不得隐瞒与保险合同有关的重要情况。
禁令和禁令分句分别核对
-/
def check_ea70e8b522a3_35 : Rule :=
  ⟨⟨"保险人及其工作人员、保险代理人、保险经纪人在办理保险业务活动中，", .ban, "有欺骗行为"⟩, ⟨"", .ban, "隐瞒与保险合同有关的重要情况"⟩⟩
theorem rule_ea70e8b522a3_35 (a b : Evidence) :
    verified check_ea70e8b522a3_35.first a (review check_ea70e8b522a3_35 a b).1 ∧
    verified check_ea70e8b522a3_35.second b (review check_ea70e8b522a3_35 a b).2 :=
  verified_pair check_ea70e8b522a3_35 a b
example : tests check_ea70e8b522a3_35 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第三十四条（节选）　车辆进出道路应当让已在道路内正常通行的车辆、行人优先通行，进出非机动车道、人行道，不得妨碍非机动车、行人通行。
义务和禁令分句分别核对
-/
def check_01492ff1935c_34 : Rule :=
  ⟨⟨"车辆进出道路", .duty, "让已在道路内正常通行的车辆、行人优先通行，进出非机动车道、人行道"⟩, ⟨"", .ban, "妨碍非机动车、行人通行"⟩⟩
theorem rule_01492ff1935c_34 (a b : Evidence) :
    verified check_01492ff1935c_34.first a (review check_01492ff1935c_34 a b).1 ∧
    verified check_01492ff1935c_34.second b (review check_01492ff1935c_34 a b).2 :=
  verified_pair check_01492ff1935c_34 a b
example : tests check_01492ff1935c_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第四条（节选）　教育必须为社会主义现代化建设服务、为人民服务，必须与生产劳动和社会实践相结合，培养德智体美劳全面发展的社会主义建设者和接班人。
义务和义务分句分别核对
-/
def check_b3f9693070ff_4 : Rule :=
  ⟨⟨"教育", .duty, "为社会主义现代化建设服务、为人民服务"⟩, ⟨"", .duty, "与生产劳动和社会实践相结合，培养德智体美劳全面发展的社会主义建设者和接班人"⟩⟩
theorem rule_b3f9693070ff_4 (a b : Evidence) :
    verified check_b3f9693070ff_4.first a (review check_b3f9693070ff_4 a b).1 ∧
    verified check_b3f9693070ff_4.second b (review check_b3f9693070ff_4 a b).2 :=
  verified_pair check_b3f9693070ff_4 a b
example : tests check_b3f9693070ff_4 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第十一条（节选）　坚持教育与宗教相分离，任何组织和个人不得利用宗教进行妨碍国家和自治区教育制度的活动，不得在学校传播宗教、发展教徒、设立宗教活动场所、开展宗教活动、建立宗教组织。
禁令和禁令分句分别核对
-/
def check_b3f9693070ff_11 : Rule :=
  ⟨⟨"坚持教育与宗教相分离，任何组织和个人", .ban, "利用宗教进行妨碍国家和自治区教育制度的活动"⟩, ⟨"", .ban, "在学校传播宗教、发展教徒、设立宗教活动场所、开展宗教活动、建立宗教组织"⟩⟩
theorem rule_b3f9693070ff_11 (a b : Evidence) :
    verified check_b3f9693070ff_11.first a (review check_b3f9693070ff_11 a b).1 ∧
    verified check_b3f9693070ff_11.second b (review check_b3f9693070ff_11 a b).2 :=
  verified_pair check_b3f9693070ff_11 a b
example : tests check_b3f9693070ff_11 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第三十六条（节选）　学校应当关心、爱护学生，不得因家庭、身体、心理、学习能力等情况歧视学生。
义务和禁令分句分别核对
-/
def check_b3f9693070ff_36 : Rule :=
  ⟨⟨"学校", .duty, "关心、爱护学生"⟩, ⟨"", .ban, "因家庭、身体、心理、学习能力等情况歧视学生"⟩⟩
theorem rule_b3f9693070ff_36 (a b : Evidence) :
    verified check_b3f9693070ff_36.first a (review check_b3f9693070ff_36 a b).1 ∧
    verified check_b3f9693070ff_36.second b (review check_b3f9693070ff_36 a b).2 :=
  verified_pair check_b3f9693070ff_36 a b
example : tests check_b3f9693070ff_36 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第七十八条（节选）　实施义务教育的公办学校不得举办或者参与举办民办学校，也不得转为民办学校。
禁令和禁令分句分别核对
-/
def check_b3f9693070ff_78 : Rule :=
  ⟨⟨"实施义务教育的公办学校", .ban, "举办或者参与举办民办学校"⟩, ⟨"也", .ban, "转为民办学校"⟩⟩
theorem rule_b3f9693070ff_78 (a b : Evidence) :
    verified check_b3f9693070ff_78.first a (review check_b3f9693070ff_78 a b).1 ∧
    verified check_b3f9693070ff_78.second b (review check_b3f9693070ff_78 a b).2 :=
  verified_pair check_b3f9693070ff_78 a b
example : tests check_b3f9693070ff_78 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十条（节选）　业主行使权利不得危及建筑物的安全，不得损害其他业主的合法权益。
禁令和禁令分句分别核对
-/
def check_3a4804a65aff_10 : Rule :=
  ⟨⟨"业主行使权利", .ban, "危及建筑物的安全"⟩, ⟨"", .ban, "损害其他业主的合法权益"⟩⟩
theorem rule_3a4804a65aff_10 (a b : Evidence) :
    verified check_3a4804a65aff_10.first a (review check_3a4804a65aff_10 a b).1 ∧
    verified check_3a4804a65aff_10.second b (review check_3a4804a65aff_10 a b).2 :=
  verified_pair check_3a4804a65aff_10 a b
example : tests check_3a4804a65aff_10 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第二十三条（节选）　科协的资产、经费和各级人民政府对科协事业投入的不动产，任何组织和个人不得侵占、挪用和任意调拨；科协所属企业、事业单位的隶属关系不得随意改变。
禁令和禁令分句分别核对
-/
def check_f5fc88e3f300_23 : Rule :=
  ⟨⟨"科协的资产、经费和各级人民政府对科协事业投入的不动产，任何组织和个人", .ban, "侵占、挪用和任意调拨"⟩, ⟨"科协所属企业、事业单位的隶属关系", .ban, "随意改变"⟩⟩
theorem rule_f5fc88e3f300_23 (a b : Evidence) :
    verified check_f5fc88e3f300_23.first a (review check_f5fc88e3f300_23 a b).1 ∧
    verified check_f5fc88e3f300_23.second b (review check_f5fc88e3f300_23 a b).2 :=
  verified_pair check_f5fc88e3f300_23 a b
example : tests check_f5fc88e3f300_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第十七条（节选）　家庭成员之间应当相互关爱，创造和睦的家庭环境；发现家庭成员有心理健康问题，应当帮助其及时就诊，做好看护管理。
义务和义务分句分别核对
-/
def check_b498fa8ea938_17 : Rule :=
  ⟨⟨"家庭成员之间", .duty, "相互关爱，创造和睦的家庭环境"⟩, ⟨"发现家庭成员有心理健康问题，", .duty, "帮助其及时就诊，做好看护管理"⟩⟩
theorem rule_b498fa8ea938_17 (a b : Evidence) :
    verified check_b498fa8ea938_17.first a (review check_b498fa8ea938_17 a b).1 ∧
    verified check_b498fa8ea938_17.second b (review check_b498fa8ea938_17 a b).2 :=
  verified_pair check_b498fa8ea938_17 a b
example : tests check_b498fa8ea938_17 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第四条（节选）　任何单位、任何人对统计机构和统计人员依照统计法律、法规提供的统计资料不得修改，不得授意、强迫统计人员修改。
禁令和禁令分句分别核对
-/
def check_1ff5b670963e_4 : Rule :=
  ⟨⟨"任何单位、任何人对统计机构和统计人员依照统计法律、法规提供的统计资料", .ban, "修改"⟩, ⟨"", .ban, "授意、强迫统计人员修改"⟩⟩
theorem rule_1ff5b670963e_4 (a b : Evidence) :
    verified check_1ff5b670963e_4.first a (review check_1ff5b670963e_4 a b).1 ∧
    verified check_1ff5b670963e_4.second b (review check_1ff5b670963e_4 a b).2 :=
  verified_pair check_1ff5b670963e_4 a b
example : tests check_1ff5b670963e_4 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
