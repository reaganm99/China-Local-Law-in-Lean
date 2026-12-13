import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四十二条（节选）　在历史文化街区、名镇保护范围内新建、改建、扩建和拆除既有建筑或者改变既有建筑的外立面、屋顶或者结构的，应当向规划和自然资源主管部门申请核发规划许可，并同时提交保护设计方案；规划和自然资源主管部门核发规划许可应当征求同级住房和城乡建设、文物主管部门的意见。
义务和义务分句分别核对
-/
def check_dfbd274d6aa0_42 : Rule :=
  ⟨⟨"在历史文化街区、名镇保护范围内新建、改建、扩建和拆除既有建筑或者改变既有建筑的外立面、屋顶或者结构的，", .duty, "向规划和自然资源主管部门申请核发规划许可，并同时提交保护设计方案"⟩, ⟨"规划和自然资源主管部门核发规划许可", .duty, "征求同级住房和城乡建设、文物主管部门的意见"⟩⟩
theorem rule_dfbd274d6aa0_42 (a b : Evidence) :
    verified check_dfbd274d6aa0_42.first a (review check_dfbd274d6aa0_42 a b).1 ∧
    verified check_dfbd274d6aa0_42.second b (review check_dfbd274d6aa0_42 a b).2 :=
  verified_pair check_dfbd274d6aa0_42 a b
example : tests check_dfbd274d6aa0_42 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十六条（节选）　专利权人或者利害关系人应当合理运用专利制度，不得滥用专利权限制技术竞争和技术发展，维护公平竞争的市场秩序、公共利益以及他人合法权益。
义务和禁令分句分别核对
-/
def check_a8bf81800eda_16 : Rule :=
  ⟨⟨"专利权人或者利害关系人", .duty, "合理运用专利制度"⟩, ⟨"", .ban, "滥用专利权限制技术竞争和技术发展，维护公平竞争的市场秩序、公共利益以及他人合法权益"⟩⟩
theorem rule_a8bf81800eda_16 (a b : Evidence) :
    verified check_a8bf81800eda_16.first a (review check_a8bf81800eda_16 a b).1 ∧
    verified check_a8bf81800eda_16.second b (review check_a8bf81800eda_16 a b).2 :=
  verified_pair check_a8bf81800eda_16 a b
example : tests check_a8bf81800eda_16 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第二十九条（节选）　乡、民族乡、镇人民代表大会主席，乡长、镇长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。
选项和选项分句分别核对
-/
def check_e99c62bae113_29 : Rule :=
  ⟨⟨"乡、民族乡、镇人民代表大会主席，乡长、镇长的候选人数", .option, "多一人，进行差额选举"⟩, ⟨"如果提名的候选人只有一人，也", .option, "等额选举"⟩⟩
theorem rule_e99c62bae113_29 (a b : Evidence) :
    verified check_e99c62bae113_29.first a (review check_e99c62bae113_29 a b).1 ∧
    verified check_e99c62bae113_29.second b (review check_e99c62bae113_29 a b).2 :=
  verified_pair check_e99c62bae113_29 a b
example : tests check_e99c62bae113_29 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第二十二条（节选）　职工个人股是指本企业职工投资购买或者投劳形成的股份，可以继承，可以在本合作社内部转让。
选项和选项分句分别核对
-/
def check_60370634f57d_22 : Rule :=
  ⟨⟨"职工个人股是指本企业职工投资购买或者投劳形成的股份，", .option, "继承"⟩, ⟨"", .option, "在本合作社内部转让"⟩⟩
theorem rule_60370634f57d_22 (a b : Evidence) :
    verified check_60370634f57d_22.first a (review check_60370634f57d_22 a b).1 ∧
    verified check_60370634f57d_22.second b (review check_60370634f57d_22 a b).2 :=
  verified_pair check_60370634f57d_22 a b
example : tests check_60370634f57d_22 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第二十三条（节选）　社员个人股是指在合作社内部募集的非本企业职工购买的股份，可以继承，可以在本合作社内部转让。
选项和选项分句分别核对
-/
def check_60370634f57d_23 : Rule :=
  ⟨⟨"社员个人股是指在合作社内部募集的非本企业职工购买的股份，", .option, "继承"⟩, ⟨"", .option, "在本合作社内部转让"⟩⟩
theorem rule_60370634f57d_23 (a b : Evidence) :
    verified check_60370634f57d_23.first a (review check_60370634f57d_23 a b).1 ∧
    verified check_60370634f57d_23.second b (review check_60370634f57d_23 a b).2 :=
  verified_pair check_60370634f57d_23 a b
example : tests check_60370634f57d_23 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二十一条（节选）　起草法规案可以吸收相关领域的人大代表和专家学者等参与，可以组建专家顾问小组，提供咨询意见。
选项和选项分句分别核对
-/
def check_8d2ac0144783_21 : Rule :=
  ⟨⟨"起草法规案", .option, "吸收相关领域的人大代表和专家学者等参与"⟩, ⟨"", .option, "组建专家顾问小组，提供咨询意见"⟩⟩
theorem rule_8d2ac0144783_21 (a b : Evidence) :
    verified check_8d2ac0144783_21.first a (review check_8d2ac0144783_21 a b).1 ∧
    verified check_8d2ac0144783_21.second b (review check_8d2ac0144783_21 a b).2 :=
  verified_pair check_8d2ac0144783_21 a b
example : tests check_8d2ac0144783_21 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第三十一条（节选）　户口在外省市现居住在本市的人员，一般应当在户口所在地参加选举；不能回户口所在地参加选举的，由本人提供户口所在地出具的选民资格证明，也可以在现居住地进行登记。
义务和选项分句分别核对
-/
def check_ca5e1d356da0_31 : Rule :=
  ⟨⟨"户口在外省市现居住在本市的人员，一般", .duty, "在户口所在地参加选举"⟩, ⟨"不能回户口所在地参加选举的，由本人提供户口所在地出具的选民资格证明，也", .option, "在现居住地进行登记"⟩⟩
theorem rule_ca5e1d356da0_31 (a b : Evidence) :
    verified check_ca5e1d356da0_31.first a (review check_ca5e1d356da0_31 a b).1 ∧
    verified check_ca5e1d356da0_31.second b (review check_ca5e1d356da0_31 a b).2 :=
  verified_pair check_ca5e1d356da0_31 a b
example : tests check_ca5e1d356da0_31 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第六十二条（节选）　补选代表，代表候选人的人数可以多于应选代表的名额，也可以同应选代表的名额相等，代表候选人的具体人数由区人民代表大会常务委员会决定。
选项和选项分句分别核对
-/
def check_ca5e1d356da0_62 : Rule :=
  ⟨⟨"补选代表，代表候选人的人数", .option, "多于应选代表的名额"⟩, ⟨"也", .option, "同应选代表的名额相等，代表候选人的具体人数由区人民代表大会常务委员会决定"⟩⟩
theorem rule_ca5e1d356da0_62 (a b : Evidence) :
    verified check_ca5e1d356da0_62.first a (review check_ca5e1d356da0_62 a b).1 ∧
    verified check_ca5e1d356da0_62.second b (review check_ca5e1d356da0_62 a b).2 :=
  verified_pair check_ca5e1d356da0_62 a b
example : tests check_ca5e1d356da0_62 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第五十五条（节选）　市或者区人民政府、监察委员会、人民法院、人民检察院认为属于本级人民代表大会常务委员会备案范围的规范性文件，存在本条例第五十二条所列情形的，可以书面提出审查要求；区人民代表大会常务委员会认为属于市人民代表大会常务委员会备案范围的规范性文件，存在本条例第五十二条所列情形的，可以向市人民代表大会常务委员会书面提出审查要求。
选项和选项分句分别核对
-/
def check_40a96db71e92_55 : Rule :=
  ⟨⟨"市或者区人民政府、监察委员会、人民法院、人民检察院认为属于本级人民代表大会常务委员会备案范围的规范性文件，存在本条例第五十二条所列情形的，", .option, "书面提出审查要求"⟩, ⟨"区人民代表大会常务委员会认为属于市人民代表大会常务委员会备案范围的规范性文件，存在本条例第五十二条所列情形的，", .option, "向市人民代表大会常务委员会书面提出审查要求"⟩⟩
theorem rule_40a96db71e92_55 (a b : Evidence) :
    verified check_40a96db71e92_55.first a (review check_40a96db71e92_55 a b).1 ∧
    verified check_40a96db71e92_55.second b (review check_40a96db71e92_55 a b).2 :=
  verified_pair check_40a96db71e92_55 a b
example : tests check_40a96db71e92_55 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第二十一条（节选）　任何单位和个人可以依法查阅经批准的城乡规划，规划的组织编制机关应当为查阅提供便利。
选项和义务分句分别核对
-/
def check_6265f046b122_21 : Rule :=
  ⟨⟨"任何单位和个人", .option, "依法查阅经批准的城乡规划"⟩, ⟨"规划的组织编制机关", .duty, "为查阅提供便利"⟩⟩
theorem rule_6265f046b122_21 (a b : Evidence) :
    verified check_6265f046b122_21.first a (review check_6265f046b122_21 a b).1 ∧
    verified check_6265f046b122_21.second b (review check_6265f046b122_21 a b).2 :=
  verified_pair check_6265f046b122_21 a b
example : tests check_6265f046b122_21 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五十条（节选）　在不改变用地主体的条件下，城市更新项目符合更新规划以及国家和本市支持的产业业态的，在五年内可以继续按照原用途和土地权利类型使用土地，可以根据更新改造需要办理建设工程规划许可和建筑工程施工许可手续，暂不办理用地手续和不动产登记。
选项和选项分句分别核对
-/
def check_491eeed24ef3_50 : Rule :=
  ⟨⟨"在不改变用地主体的条件下，城市更新项目符合更新规划以及国家和本市支持的产业业态的，在五年内", .option, "继续按照原用途和土地权利类型使用土地"⟩, ⟨"", .option, "根据更新改造需要办理建设工程规划许可和建筑工程施工许可手续，暂不办理用地手续和不动产登记"⟩⟩
theorem rule_491eeed24ef3_50 (a b : Evidence) :
    verified check_491eeed24ef3_50.first a (review check_491eeed24ef3_50 a b).1 ∧
    verified check_491eeed24ef3_50.second b (review check_491eeed24ef3_50 a b).2 :=
  verified_pair check_491eeed24ef3_50 a b
example : tests check_491eeed24ef3_50 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五十四条（节选）　教育督导机构应当向被督导单位下达督导意见书，被督导单位应当按照要求报告整改情况。
义务和义务分句分别核对
-/
def check_92bcc0147d61_54 : Rule :=
  ⟨⟨"教育督导机构", .duty, "向被督导单位下达督导意见书"⟩, ⟨"被督导单位", .duty, "按照要求报告整改情况"⟩⟩
theorem rule_92bcc0147d61_54 (a b : Evidence) :
    verified check_92bcc0147d61_54.first a (review check_92bcc0147d61_54 a b).1 ∧
    verified check_92bcc0147d61_54.second b (review check_92bcc0147d61_54 a b).2 :=
  verified_pair check_92bcc0147d61_54 a b
example : tests check_92bcc0147d61_54 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十二条（节选）　妇女联合会或者相关妇女组织对侵害特定妇女群体利益的行为，可以通过大众传播媒介揭露、批评，并有权要求有关部门依法查处。
选项和权利分句分别核对
-/
def check_608c67bfe4b5_42 : Rule :=
  ⟨⟨"妇女联合会或者相关妇女组织对侵害特定妇女群体利益的行为，", .option, "通过大众传播媒介揭露、批评"⟩, ⟨"并", .right, "要求有关部门依法查处"⟩⟩
theorem rule_608c67bfe4b5_42 (a b : Evidence) :
    verified check_608c67bfe4b5_42.first a (review check_608c67bfe4b5_42 a b).1 ∧
    verified check_608c67bfe4b5_42.second b (review check_608c67bfe4b5_42 a b).2 :=
  verified_pair check_608c67bfe4b5_42 a b
example : tests check_608c67bfe4b5_42 =
    [.chosen, .exercised, .chosen, .unexercised, .unused, .exercised, .unused, .unexercised, .outside, .exercised,
     .unused, .outside, .pending, .exercised, .unused, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十三条（节选）　任何单位和个人对于侵害妇女权益的行为，都可以向有关部门检举、控告，有关部门应当依法查处。
选项和义务分句分别核对
-/
def check_608c67bfe4b5_43 : Rule :=
  ⟨⟨"任何单位和个人对于侵害妇女权益的行为，都", .option, "向有关部门检举、控告"⟩, ⟨"有关部门", .duty, "依法查处"⟩⟩
theorem rule_608c67bfe4b5_43 (a b : Evidence) :
    verified check_608c67bfe4b5_43.first a (review check_608c67bfe4b5_43 a b).1 ∧
    verified check_608c67bfe4b5_43.second b (review check_608c67bfe4b5_43 a b).2 :=
  verified_pair check_608c67bfe4b5_43 a b
example : tests check_608c67bfe4b5_43 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第八条（节选）　大件商品因存在质量问题在保修期内需要修理、更换、退货的，经营者应当承担必要的运输费用，也可以主动上门服务或者提供运输工具。
义务和选项分句分别核对
-/
def check_6a7f1ac0321c_8 : Rule :=
  ⟨⟨"大件商品因存在质量问题在保修期内需要修理、更换、退货的，经营者", .duty, "承担必要的运输费用"⟩, ⟨"也", .option, "主动上门服务或者提供运输工具"⟩⟩
theorem rule_6a7f1ac0321c_8 (a b : Evidence) :
    verified check_6a7f1ac0321c_8.first a (review check_6a7f1ac0321c_8 a b).1 ∧
    verified check_6a7f1ac0321c_8.second b (review check_6a7f1ac0321c_8 a b).2 :=
  verified_pair check_6a7f1ac0321c_8 a b
example : tests check_6a7f1ac0321c_8 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第十一条（节选）　施工单位应当按照工程建设标准、施工图设计文件施工，使用合格的建筑材料、建筑构配件和设备，不得偷工减料，加强施工安全管理，实行绿色施工。
义务和禁令分句分别核对
-/
def check_635dcb8af2d1_11 : Rule :=
  ⟨⟨"施工单位", .duty, "按照工程建设标准、施工图设计文件施工，使用合格的建筑材料、建筑构配件和设备"⟩, ⟨"", .ban, "偷工减料，加强施工安全管理，实行绿色施工"⟩⟩
theorem rule_635dcb8af2d1_11 (a b : Evidence) :
    verified check_635dcb8af2d1_11.first a (review check_635dcb8af2d1_11 a b).1 ∧
    verified check_635dcb8af2d1_11.second b (review check_635dcb8af2d1_11 a b).2 :=
  verified_pair check_635dcb8af2d1_11 a b
example : tests check_635dcb8af2d1_11 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十四条（节选）　开标应当在招标文件确定的提交投标文件截止时间的同一时间公开进行；开标地点应当为招标文件中预先确定的地点。
义务和义务分句分别核对
-/
def check_2acedd4bc502_24 : Rule :=
  ⟨⟨"开标", .duty, "在招标文件确定的提交投标文件截止时间的同一时间公开进行"⟩, ⟨"开标地点", .duty, "为招标文件中预先确定的地点"⟩⟩
theorem rule_2acedd4bc502_24 (a b : Evidence) :
    verified check_2acedd4bc502_24.first a (review check_2acedd4bc502_24 a b).1 ∧
    verified check_2acedd4bc502_24.second b (review check_2acedd4bc502_24 a b).2 :=
  verified_pair check_2acedd4bc502_24 a b
example : tests check_2acedd4bc502_24 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第三十三条（节选）　视力残疾人持视力残疾人证、导盲犬工作证可以携带导盲犬进入公共场所、乘坐公共交通工具，有关单位和个人不得拒绝。
选项和禁令分句分别核对
-/
def check_79c697495497_33 : Rule :=
  ⟨⟨"视力残疾人持视力残疾人证、导盲犬工作证", .option, "携带导盲犬进入公共场所、乘坐公共交通工具"⟩, ⟨"有关单位和个人", .ban, "拒绝"⟩⟩
theorem rule_79c697495497_33 (a b : Evidence) :
    verified check_79c697495497_33.first a (review check_79c697495497_33 a b).1 ∧
    verified check_79c697495497_33.second b (review check_79c697495497_33 a b).2 :=
  verified_pair check_79c697495497_33 a b
example : tests check_79c697495497_33 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十九条（节选）　知识产权权利人或者利害关系人认为参展项目侵犯其知识产权的，可以向展会主办方、承办方投诉，并提供知识产权权利证明；展会主办方、承办方经调查，初步判定参展项目涉嫌侵权的，应当要求相关参展方按照约定采取遮盖、撤展等处理措施。
选项和义务分句分别核对
-/
def check_37cf4ece56e5_29 : Rule :=
  ⟨⟨"知识产权权利人或者利害关系人认为参展项目侵犯其知识产权的，", .option, "向展会主办方、承办方投诉，并提供知识产权权利证明"⟩, ⟨"展会主办方、承办方经调查，初步判定参展项目涉嫌侵权的，", .duty, "要求相关参展方按照约定采取遮盖、撤展等处理措施"⟩⟩
theorem rule_37cf4ece56e5_29 (a b : Evidence) :
    verified check_37cf4ece56e5_29.first a (review check_37cf4ece56e5_29 a b).1 ∧
    verified check_37cf4ece56e5_29.second b (review check_37cf4ece56e5_29 a b).2 :=
  verified_pair check_37cf4ece56e5_29 a b
example : tests check_37cf4ece56e5_29 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
