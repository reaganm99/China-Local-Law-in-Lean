import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第四条（节选）　县级以上地方各级人民代表大会举行会议期间补选代表，可以由各政党、各人民团体联合或者单独提名，也可以由代表十人以上联合提名，向大会主席团推荐代表候选人。
选项和选项分句分别核对
-/
def check_41dd7a62095c_4 : Rule :=
  ⟨⟨"县级以上地方各级人民代表大会举行会议期间补选代表，", .option, "由各政党、各人民团体联合或者单独提名"⟩, ⟨"也", .option, "由代表十人以上联合提名，向大会主席团推荐代表候选人"⟩⟩
theorem rule_41dd7a62095c_4 (a b : Evidence) :
    verified check_41dd7a62095c_4.first a (review check_41dd7a62095c_4 a b).1 ∧
    verified check_41dd7a62095c_4.second b (review check_41dd7a62095c_4 a b).2 :=
  verified_pair check_41dd7a62095c_4 a b
example : tests check_41dd7a62095c_4 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十条（节选）　人大常委会对受监督机关所作的工作汇报或专题工作报告，可以作出相应的决议、决定，也可以提出变更意见。
选项和选项分句分别核对
-/
def check_89497bbd3ef3_10 : Rule :=
  ⟨⟨"人大常委会对受监督机关所作的工作汇报或专题工作报告，", .option, "作出相应的决议、决定"⟩, ⟨"也", .option, "提出变更意见"⟩⟩
theorem rule_89497bbd3ef3_10 (a b : Evidence) :
    verified check_89497bbd3ef3_10.first a (review check_89497bbd3ef3_10 a b).1 ∧
    verified check_89497bbd3ef3_10.second b (review check_89497bbd3ef3_10 a b).2 :=
  verified_pair check_89497bbd3ef3_10 a b
example : tests check_89497bbd3ef3_10 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第八条（节选）　藏族干部职工在学习使用藏语文的同时，应当学习使用国家通用的语言文字；汉族和其他少数民族干部职工也应当学习使用藏语文。
义务和义务分句分别核对
-/
def check_530fdc978db8_8 : Rule :=
  ⟨⟨"藏族干部职工在学习使用藏语文的同时，", .duty, "学习使用国家通用的语言文字"⟩, ⟨"汉族和其他少数民族干部职工也", .duty, "学习使用藏语文"⟩⟩
theorem rule_530fdc978db8_8 (a b : Evidence) :
    verified check_530fdc978db8_8.first a (review check_530fdc978db8_8 a b).1 ∧
    verified check_530fdc978db8_8.second b (review check_530fdc978db8_8 a b).2 :=
  verified_pair check_530fdc978db8_8 a b
example : tests check_530fdc978db8_8 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十九条（节选）　自治区和设区的市人民代表大会举行会议期间补选代表，可以由政党、人民团体联合或者单独提名，也可以由代表十人以上联合提名，向本级人民代表大会主席团推荐代表候选人。
选项和选项分句分别核对
-/
def check_758e72528b0c_59 : Rule :=
  ⟨⟨"自治区和设区的市人民代表大会举行会议期间补选代表，", .option, "由政党、人民团体联合或者单独提名"⟩, ⟨"也", .option, "由代表十人以上联合提名，向本级人民代表大会主席团推荐代表候选人"⟩⟩
theorem rule_758e72528b0c_59 (a b : Evidence) :
    verified check_758e72528b0c_59.first a (review check_758e72528b0c_59 a b).1 ∧
    verified check_758e72528b0c_59.second b (review check_758e72528b0c_59 a b).2 :=
  verified_pair check_758e72528b0c_59 a b
example : tests check_758e72528b0c_59 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第十四条（节选）　县级以上人民政府应当把职业教育经费，列入同级财政年度预算，专款专用，任何组织和个人不得侵占、挪用或者克扣。
义务和禁令分句分别核对
-/
def check_35d7427320a8_14 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "把职业教育经费，列入同级财政年度预算，专款专用"⟩, ⟨"任何组织和个人", .ban, "侵占、挪用或者克扣"⟩⟩
theorem rule_35d7427320a8_14 (a b : Evidence) :
    verified check_35d7427320a8_14.first a (review check_35d7427320a8_14 a b).1 ∧
    verified check_35d7427320a8_14.second b (review check_35d7427320a8_14 a b).2 :=
  verified_pair check_35d7427320a8_14 a b
example : tests check_35d7427320a8_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二十七条（节选）　依法必须实行监理的建筑工程，建设单位应当与监理单位签订书面委托监理合同，监理单位按照合同约定向委托方负责。
义务和义务分句分别核对
-/
def check_06ac4c5cfcec_27 : Rule :=
  ⟨⟨"依法", .duty, "实行监理的建筑工程"⟩, ⟨"建设单位", .duty, "与监理单位签订书面委托监理合同，监理单位按照合同约定向委托方负责"⟩⟩
theorem rule_06ac4c5cfcec_27 (a b : Evidence) :
    verified check_06ac4c5cfcec_27.first a (review check_06ac4c5cfcec_27 a b).1 ∧
    verified check_06ac4c5cfcec_27.second b (review check_06ac4c5cfcec_27 a b).2 :=
  verified_pair check_06ac4c5cfcec_27 a b
example : tests check_06ac4c5cfcec_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第六十一条（节选）　任何单位和个人不得因建设施工损毁机场设施设备，施工单位应当采取措施确保机场设施设备安全。
禁令和义务分句分别核对
-/
def check_655d09f74285_61 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "因建设施工损毁机场设施设备"⟩, ⟨"施工单位", .duty, "采取措施确保机场设施设备安全"⟩⟩
theorem rule_655d09f74285_61 (a b : Evidence) :
    verified check_655d09f74285_61.first a (review check_655d09f74285_61 a b).1 ∧
    verified check_655d09f74285_61.second b (review check_655d09f74285_61 a b).2 :=
  verified_pair check_655d09f74285_61 a b
example : tests check_655d09f74285_61 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第二十九条（节选）　因见义勇为牺牲、伤残导致家庭生活困难，符合城乡低保条件的见义勇为人员及其家庭成员，应当优先纳入低保范围；符合相关条件的还可以申请相应的临时救助。
义务和选项分句分别核对
-/
def check_9964549933cd_29 : Rule :=
  ⟨⟨"因见义勇为牺牲、伤残导致家庭生活困难，符合城乡低保条件的见义勇为人员及其家庭成员，", .duty, "优先纳入低保范围"⟩, ⟨"符合相关条件的还", .option, "申请相应的临时救助"⟩⟩
theorem rule_9964549933cd_29 (a b : Evidence) :
    verified check_9964549933cd_29.first a (review check_9964549933cd_29 a b).1 ∧
    verified check_9964549933cd_29.second b (review check_9964549933cd_29 a b).2 :=
  verified_pair check_9964549933cd_29 a b
example : tests check_9964549933cd_29 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第四条（节选）　上级财政部门在必要时，可以将其管辖范围内的财政监督事项，委托下级财政部门监督；上级财政部门对下级财政部门管辖范围内的重大财政事项，可以直接监督。
选项和选项分句分别核对
-/
def check_0ca0e597db78_4 : Rule :=
  ⟨⟨"上级财政部门在必要时，", .option, "将其管辖范围内的财政监督事项，委托下级财政部门监督"⟩, ⟨"上级财政部门对下级财政部门管辖范围内的重大财政事项，", .option, "直接监督"⟩⟩
theorem rule_0ca0e597db78_4 (a b : Evidence) :
    verified check_0ca0e597db78_4.first a (review check_0ca0e597db78_4 a b).1 ∧
    verified check_0ca0e597db78_4.second b (review check_0ca0e597db78_4 a b).2 :=
  verified_pair check_0ca0e597db78_4 a b
example : tests check_0ca0e597db78_4 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十三条（节选）　新建、改建城市道路、桥梁、隧道时，城建部门应根据城镇建设规划的需要和国家规定的电信技术标准，必须预设电信通信地下管线或预留足够的位置，邮电部门应向市政工程部门提供有关设计资料，市政工程部门必须依照地下管线综合计划，负责综合协调，组织施工。
义务和义务分句分别核对
-/
def check_c351da1cef2c_13 : Rule :=
  ⟨⟨"新建、改建城市道路、桥梁、隧道时，城建部门应根据城镇建设规划的需要和国家规定的电信技术标准，", .duty, "预设电信通信地下管线或预留足够的位置，邮电部门应向市政工程部门提供有关设计资料"⟩, ⟨"市政工程部门", .duty, "依照地下管线综合计划，负责综合协调，组织施工"⟩⟩
theorem rule_c351da1cef2c_13 (a b : Evidence) :
    verified check_c351da1cef2c_13.first a (review check_c351da1cef2c_13 a b).1 ∧
    verified check_c351da1cef2c_13.second b (review check_c351da1cef2c_13 a b).2 :=
  verified_pair check_c351da1cef2c_13 a b
example : tests check_c351da1cef2c_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第三十三条（节选）　自治区人民政府应当在每年七月，设区的市、县（区）人民政府应当在每年七月至九月期间，将上一年度本级决算草案及其报告提请本级人民代表大会常务委员会审查和批准。
义务和义务分句分别核对
-/
def check_fff913ea8e78_33 : Rule :=
  ⟨⟨"自治区人民政府", .duty, "在每年七月"⟩, ⟨"设区的市、县（区）人民政府", .duty, "在每年七月至九月期间，将上一年度本级决算草案及其报告提请本级人民代表大会常务委员会审查和批准"⟩⟩
theorem rule_fff913ea8e78_33 (a b : Evidence) :
    verified check_fff913ea8e78_33.first a (review check_fff913ea8e78_33 a b).1 ∧
    verified check_fff913ea8e78_33.second b (review check_fff913ea8e78_33 a b).2 :=
  verified_pair check_fff913ea8e78_33 a b
example : tests check_fff913ea8e78_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
