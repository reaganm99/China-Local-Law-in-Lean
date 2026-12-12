import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第七条（节选）　撤职案在提请表决前，被提出撤职的人员有权在常委会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常委会会议。
明示承办与办理环节
-/
def check_6075cdd2f89f_7 : Rule :=
  ⟨"撤职案在提请表决前，被提出撤职的人员有权在常委会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发常委会会议"⟩
theorem rule_6075cdd2f89f_7 (e : Evidence) :
    review check_6075cdd2f89f_7 e = .matched ↔ confirmed check_6075cdd2f89f_7 e :=
  matched_iff check_6075cdd2f89f_7 e
example : tests check_6075cdd2f89f_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第十五条（节选）　必要时，由自治区人民代表大会常务委员会主任会议决定提请常务委员会审议，
明示承办与办理环节
-/
def check_f30a440b444a_15 : Rule :=
  ⟨"必要时，", false, .meeting, "自治区人民代表大会常务委员会主任会议", .decision, "决定提请常务委员会审议"⟩
theorem rule_f30a440b444a_15 (e : Evidence) :
    review check_f30a440b444a_15 e = .matched ↔ confirmed check_f30a440b444a_15 e :=
  matched_iff check_f30a440b444a_15 e
example : tests check_f30a440b444a_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第六条（节选）　自治区人民代表大会会议由自治区人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_e0f536742ce6_6 : Rule :=
  ⟨"自治区人民代表大会会议", false, .standing, "自治区人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_e0f536742ce6_6 (e : Evidence) :
    review check_e0f536742ce6_6 e = .matched ↔ confirmed check_e0f536742ce6_6 e :=
  matched_iff check_e0f536742ce6_6 e
example : tests check_e0f536742ce6_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第十一条（节选）　预备会议由自治区人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_e0f536742ce6_11 : Rule :=
  ⟨"预备会议", false, .standing, "自治区人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_e0f536742ce6_11 (e : Evidence) :
    review check_e0f536742ce6_11 e = .matched ↔ confirmed check_e0f536742ce6_11 e :=
  matched_iff check_e0f536742ce6_11 e
example : tests check_e0f536742ce6_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第三十六条（节选）　自治区人民代表大会每年举行会议的时候，自治区人民代表大会常务委员会、自治区人民政府、自治区高级人民法院、自治区人民检察院向会议提出的工作报告，经各代表团审议后，由主席团决定提请大会全体会议作出相应的决议。
明示承办与办理环节
-/
def check_e0f536742ce6_36 : Rule :=
  ⟨"自治区人民代表大会每年举行会议的时候，自治区人民代表大会常务委员会、自治区人民政府、自治区高级人民法院、自治区人民检察院向会议提出的工作报告，经各代表团审议后，", false, .presidium, "主席团", .decision, "决定提请大会全体会议作出相应的决议"⟩
theorem rule_e0f536742ce6_36 (e : Evidence) :
    review check_e0f536742ce6_36 e = .matched ↔ confirmed check_e0f536742ce6_36 e :=
  matched_iff check_e0f536742ce6_36 e
example : tests check_e0f536742ce6_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十二条（节选）　选举结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_e0f536742ce6_42 : Rule :=
  ⟨"选举结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_e0f536742ce6_42 (e : Evidence) :
    review check_e0f536742ce6_42 e = .matched ↔ confirmed check_e0f536742ce6_42 e :=
  matched_iff check_e0f536742ce6_42 e
example : tests check_e0f536742ce6_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十一条（节选）　补充吸收宗教教职人员或者处置违规宗教教职人员、聘任经师等主要教职、举行大型宗教活动、重大经济决策、集体资金大额收支、资产处置、建设修缮等重大事项，应当由宗教活动场所管理机构讨论决定，
明示承办与办理环节
-/
def check_72b689561d53_21 : Rule :=
  ⟨"补充吸收宗教教职人员或者处置违规宗教教职人员、聘任经师等主要教职、举行大型宗教活动、重大经济决策、集体资金大额收支、资产处置、建设修缮等重大事项，应当", false, .agency, "宗教活动场所管理机构", .approval, "讨论决定"⟩
theorem rule_72b689561d53_21 (e : Evidence) :
    review check_72b689561d53_21 e = .matched ↔ confirmed check_72b689561d53_21 e :=
  matched_iff check_72b689561d53_21 e
example : tests check_72b689561d53_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第四十二条（节选）　县级以上的各级人民代表大会在选举上一级人民代表大会代表时，由各该级人民代表大会主席团主持。
明示承办与办理环节
-/
def check_758e72528b0c_42 : Rule :=
  ⟨"县级以上的各级人民代表大会在选举上一级人民代表大会代表时，", false, .presidium, "各该级人民代表大会主席团", .operation, "主持"⟩
theorem rule_758e72528b0c_42 (e : Evidence) :
    review check_758e72528b0c_42 e = .matched ↔ confirmed check_758e72528b0c_42 e :=
  matched_iff check_758e72528b0c_42 e
example : tests check_758e72528b0c_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第五十一条（节选）　设区的市（地区）或者县（区、市）人民政府应当自行或者指定有关部门依法管理和处置依法没收的违法建筑物和其他设施，具体办法由自治区人民政府制定。
明示承办与办理环节
-/
def check_b0e19c782bc7_51 : Rule :=
  ⟨"设区的市（地区）或者县（区、市）人民政府应当自行或者指定有关部门依法管理和处置依法没收的违法建筑物和其他设施，具体办法", false, .government, "自治区人民政府", .drafting, "制定"⟩
theorem rule_b0e19c782bc7_51 (e : Evidence) :
    review check_b0e19c782bc7_51 e = .matched ↔ confirmed check_b0e19c782bc7_51 e :=
  matched_iff check_b0e19c782bc7_51 e
example : tests check_b0e19c782bc7_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十六条（节选）　村民自治章程、村规民约以及村民会议或者村民代表会议决定中有侵害妇女合法权益内容的，由乡镇人民政府责令其改正。
明示承办与办理环节
-/
def check_c06d4353a3e2_46 : Rule :=
  ⟨"村民自治章程、村规民约以及村民会议或者村民代表会议决定中有侵害妇女合法权益内容的，", false, .government, "乡镇人民政府", .order, "责令其改正"⟩
theorem rule_c06d4353a3e2_46 (e : Evidence) :
    review check_c06d4353a3e2_46 e = .matched ↔ confirmed check_c06d4353a3e2_46 e :=
  matched_iff check_c06d4353a3e2_46 e
example : tests check_c06d4353a3e2_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第七十四条（节选）　违反本办法规定，职业中介机构向劳动者收取押金的，由人力资源和社会保障行政部门责令限期退还，
明示承办与办理环节
-/
def check_c2c340bb3ca0_74 : Rule :=
  ⟨"违反本办法规定，职业中介机构向劳动者收取押金的，", false, .department, "人力资源和社会保障行政部门", .order, "责令限期退还"⟩
theorem rule_c2c340bb3ca0_74 (e : Evidence) :
    review check_c2c340bb3ca0_74 e = .matched ↔ confirmed check_c2c340bb3ca0_74 e :=
  matched_iff check_c2c340bb3ca0_74 e
example : tests check_c2c340bb3ca0_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第十条（节选）　撤销教师资格的，由认定部门收回教师资格证书。
明示承办与办理环节
-/
def check_6ebbc5830e5a_10 : Rule :=
  ⟨"撤销教师资格的，", false, .department, "认定部门", .response, "收回教师资格证书"⟩
theorem rule_6ebbc5830e5a_10 (e : Evidence) :
    review check_6ebbc5830e5a_10 e = .matched ↔ confirmed check_6ebbc5830e5a_10 e :=
  matched_iff check_6ebbc5830e5a_10 e
example : tests check_6ebbc5830e5a_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第二十六条（节选）　对有破坏民族团结、分裂祖国言行或者向学生灌输破坏民族团结、分裂祖国思想的教师，由认定部门撤销其教师资格。
明示承办与办理环节
-/
def check_6ebbc5830e5a_26 : Rule :=
  ⟨"对有破坏民族团结、分裂祖国言行或者向学生灌输破坏民族团结、分裂祖国思想的教师，", false, .department, "认定部门", .response, "撤销其教师资格"⟩
theorem rule_6ebbc5830e5a_26 (e : Evidence) :
    review check_6ebbc5830e5a_26 e = .matched ↔ confirmed check_6ebbc5830e5a_26 e :=
  matched_iff check_6ebbc5830e5a_26 e
example : tests check_6ebbc5830e5a_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十条（节选）　自治区人民政府有关行业主管部门应当制定行业用水定额，报同级水行政主管部门和质量监督检验部门审核同意后，由自治区人民政府公布。
明示承办与办理环节
-/
def check_2a384ddce6c1_20 : Rule :=
  ⟨"自治区人民政府有关行业主管部门应当制定行业用水定额，报同级水行政主管部门和质量监督检验部门审核同意后，", false, .government, "自治区人民政府", .publication, "公布"⟩
theorem rule_2a384ddce6c1_20 (e : Evidence) :
    review check_2a384ddce6c1_20 e = .matched ↔ confirmed check_2a384ddce6c1_20 e :=
  matched_iff check_2a384ddce6c1_20 e
example : tests check_2a384ddce6c1_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第三十一条（节选）　对渔业资源有严重影响的，建设单位应当建造过鱼设施或者采取其他补救措施，造成渔业资源损失的，由有关县级以上人民政府责令赔偿。
明示承办与办理环节
-/
def check_aa2f8c3a4e9c_31 : Rule :=
  ⟨"对渔业资源有严重影响的，建设单位应当建造过鱼设施或者采取其他补救措施，造成渔业资源损失的，", false, .government, "有关县级以上人民政府", .order, "责令赔偿"⟩
theorem rule_aa2f8c3a4e9c_31 (e : Evidence) :
    review check_aa2f8c3a4e9c_31 e = .matched ↔ confirmed check_aa2f8c3a4e9c_31 e :=
  matched_iff check_aa2f8c3a4e9c_31 e
example : tests check_aa2f8c3a4e9c_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第五十九条（节选）　已经投入生产的矿山，不具备安全生产条件而强行开采的，由劳动行政主管部门提请县级以上人民政府决定责令停产整顿或者由地质矿产部门和工商行政管理部门吊销《采矿许可证》和《营业执照》。
明示承办与办理环节
-/
def check_6dd67b2d6b66_59 : Rule :=
  ⟨"已经投入生产的矿山，不具备安全生产条件而强行开采的，", false, .department, "劳动行政主管部门", .submission, "提请县级以上人民政府决定责令停产整顿或者由地质矿产部门和工商行政管理部门吊销《采矿许可证》和《营业执照》"⟩
theorem rule_6dd67b2d6b66_59 (e : Evidence) :
    review check_6dd67b2d6b66_59 e = .matched ↔ confirmed check_6dd67b2d6b66_59 e :=
  matched_iff check_6dd67b2d6b66_59 e
example : tests check_6dd67b2d6b66_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第十八条（节选）　重大国情国力调查由县级以上人民政府组织本级人民政府统计机构和有关部门共同实施。
明示承办与办理环节
-/
def check_e43192586c54_18 : Rule :=
  ⟨"重大国情国力调查", false, .government, "县级以上人民政府", .operation, "组织本级人民政府统计机构和有关部门共同实施"⟩
theorem rule_e43192586c54_18 (e : Evidence) :
    review check_e43192586c54_18 e = .matched ↔ confirmed check_e43192586c54_18 e :=
  matched_iff check_e43192586c54_18 e
example : tests check_e43192586c54_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四十六条（节选）　违反本办法第十六条第二款规定的，由县级人民政府草原行政主管部门责令其限期恢复植被；
明示承办与办理环节
-/
def check_8d22e6f31869_46 : Rule :=
  ⟨"违反本办法第十六条第二款规定的，", false, .department, "县级人民政府草原行政主管部门", .order, "责令其限期恢复植被"⟩
theorem rule_8d22e6f31869_46 (e : Evidence) :
    review check_8d22e6f31869_46 e = .matched ↔ confirmed check_8d22e6f31869_46 e :=
  matched_iff check_8d22e6f31869_46 e
example : tests check_8d22e6f31869_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四十九条（节选）　违反本办法第三十条第二款规定的，由县级人民政府草原行政主管部门责令限期退还、拆除，
明示承办与办理环节
-/
def check_8d22e6f31869_49 : Rule :=
  ⟨"违反本办法第三十条第二款规定的，", false, .department, "县级人民政府草原行政主管部门", .order, "责令限期退还、拆除"⟩
theorem rule_8d22e6f31869_49 (e : Evidence) :
    review check_8d22e6f31869_49 e = .matched ↔ confirmed check_8d22e6f31869_49 e :=
  matched_iff check_8d22e6f31869_49 e
example : tests check_8d22e6f31869_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十二条（节选）　在野生动物资源遭受严重破坏或资源贫乏的地区，由县级人民政府划定限期性的禁止猎捕区，
明示承办与办理环节
-/
def check_87584af74f84_12 : Rule :=
  ⟨"在野生动物资源遭受严重破坏或资源贫乏的地区，", false, .government, "县级人民政府", .decision, "划定限期性的禁止猎捕区"⟩
theorem rule_87584af74f84_12 (e : Evidence) :
    review check_87584af74f84_12 e = .matched ↔ confirmed check_87584af74f84_12 e :=
  matched_iff check_87584af74f84_12 e
example : tests check_87584af74f84_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十三条（节选）　由财政部门监督使用。
明示承办与办理环节
-/
def check_87584af74f84_13 : Rule :=
  ⟨"", false, .department, "财政部门", .supervision, "监督使用"⟩
theorem rule_87584af74f84_13 (e : Evidence) :
    review check_87584af74f84_13 e = .matched ↔ confirmed check_87584af74f84_13 e :=
  matched_iff check_87584af74f84_13 e
example : tests check_87584af74f84_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十条（节选）　其他河流的防御洪水方案，由所在地防汛指挥机构制定，
明示承办与办理环节
-/
def check_ccf0a55f88fc_20 : Rule :=
  ⟨"其他河流的防御洪水方案，", false, .agency, "所在地防汛指挥机构", .drafting, "制定"⟩
theorem rule_ccf0a55f88fc_20 (e : Evidence) :
    review check_ccf0a55f88fc_20 e = .matched ↔ confirmed check_ccf0a55f88fc_20 e :=
  matched_iff check_ccf0a55f88fc_20 e
example : tests check_ccf0a55f88fc_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第三十五条（节选）　本办法应用中的具体问题，由自治区人民政府水行政主管部门解释。
明示承办与办理环节
-/
def check_ccf0a55f88fc_35 : Rule :=
  ⟨"本办法应用中的具体问题，", false, .department, "自治区人民政府水行政主管部门", .response, "解释"⟩
theorem rule_ccf0a55f88fc_35 (e : Evidence) :
    review check_ccf0a55f88fc_35 e = .matched ↔ confirmed check_ccf0a55f88fc_35 e :=
  matched_iff check_ccf0a55f88fc_35 e
example : tests check_ccf0a55f88fc_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四十七条（节选）　违反本办法规定，截留、挪用、挤占非物质文化遗产保护、保存经费的，由文化主管部门责令返还，
明示承办与办理环节
-/
def check_2f78473c90f6_47 : Rule :=
  ⟨"违反本办法规定，截留、挪用、挤占非物质文化遗产保护、保存经费的，", false, .department, "文化主管部门", .order, "责令返还"⟩
theorem rule_2f78473c90f6_47 (e : Evidence) :
    review check_2f78473c90f6_47 e = .matched ↔ confirmed check_2f78473c90f6_47 e :=
  matched_iff check_2f78473c90f6_47 e
example : tests check_2f78473c90f6_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第二十九条（节选）　负有文物保护管理职责的单位和个人，违反本条例规定，玩忽职守、失职渎职、滥用职权造成文物损失、损坏、损毁的，依法予以赔偿，并由文物行政部门提请监察或者任免机关给予行政处分；
明示承办与办理环节
-/
def check_bc75d3aab00d_29 : Rule :=
  ⟨"负有文物保护管理职责的单位和个人，违反本条例规定，玩忽职守、失职渎职、滥用职权造成文物损失、损坏、损毁的，依法予以赔偿，并", false, .department, "文物行政部门", .submission, "提请监察或者任免机关给予行政处分"⟩
theorem rule_bc75d3aab00d_29 (e : Evidence) :
    review check_bc75d3aab00d_29 e = .matched ↔ confirmed check_bc75d3aab00d_29 e :=
  matched_iff check_bc75d3aab00d_29 e
example : tests check_bc75d3aab00d_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第七十一条（节选）　4A级以上旅游景区应当设立景区管理部门，管理部门的职责由地（市）以上人民政府确定。
明示承办与办理环节
-/
def check_88912db05c36_71 : Rule :=
  ⟨"4A级以上旅游景区应当设立景区管理部门，管理部门的职责", false, .government, "地（市）以上人民政府", .decision, "确定"⟩
theorem rule_88912db05c36_71 (e : Evidence) :
    review check_88912db05c36_71 e = .matched ↔ confirmed check_88912db05c36_71 e :=
  matched_iff check_88912db05c36_71 e
example : tests check_88912db05c36_71 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十五条（节选）　境外无线电频率与自治区行政区域内无线电频率产生相互干扰的，所在地无线电主管部门应当测定其特性和方位，由自治区人民政府无线电主管部门提出协调方案，
明示承办与办理环节
-/
def check_0bb85db506d1_45 : Rule :=
  ⟨"境外无线电频率与自治区行政区域内无线电频率产生相互干扰的，所在地无线电主管部门应当测定其特性和方位，", false, .department, "自治区人民政府无线电主管部门", .drafting, "提出协调方案"⟩
theorem rule_0bb85db506d1_45 (e : Evidence) :
    review check_0bb85db506d1_45 e = .matched ↔ confirmed check_0bb85db506d1_45 e :=
  matched_iff check_0bb85db506d1_45 e
example : tests check_0bb85db506d1_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十八条（节选）　违反本条例规定，调整、变更村民委员会成员候选人，或者指定、委派、撤换村民委员会成员的，由上一级人民政府予以纠正；
明示承办与办理环节
-/
def check_86caae73d734_38 : Rule :=
  ⟨"违反本条例规定，调整、变更村民委员会成员候选人，或者指定、委派、撤换村民委员会成员的，", false, .government, "上一级人民政府", .response, "予以纠正"⟩
theorem rule_86caae73d734_38 (e : Evidence) :
    review check_86caae73d734_38 e = .matched ↔ confirmed check_86caae73d734_38 e :=
  matched_iff check_86caae73d734_38 e
example : tests check_86caae73d734_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第十一条（节选）　民用机场新建、扩建的公告发布后，在依法划定的民用机场规划用地保护区域、净空保护区域和电磁环境保护区域内，修建、种植或者设置影响飞行安全的建筑物、构筑物、树木、灯光和其他障碍物体的，由民用机场所在地县级以上人民政府责令清除；
明示承办与办理环节
-/
def check_655d09f74285_11 : Rule :=
  ⟨"民用机场新建、扩建的公告发布后，在依法划定的民用机场规划用地保护区域、净空保护区域和电磁环境保护区域内，修建、种植或者设置影响飞行安全的建筑物、构筑物、树木、灯光和其他障碍物体的，", false, .government, "民用机场所在地县级以上人民政府", .order, "责令清除"⟩
theorem rule_655d09f74285_11 (e : Evidence) :
    review check_655d09f74285_11 e = .matched ↔ confirmed check_655d09f74285_11 e :=
  matched_iff check_655d09f74285_11 e
example : tests check_655d09f74285_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第三十五条（节选）　本条例应用中的具体问题，由自治区气象主管机构负责解释。
明示承办与办理环节
-/
def check_dab0a617fa17_35 : Rule :=
  ⟨"本条例应用中的具体问题，", false, .agency, "自治区气象主管机构", .response, "负责解释"⟩
theorem rule_dab0a617fa17_35 (e : Evidence) :
    review check_dab0a617fa17_35 e = .matched ↔ confirmed check_dab0a617fa17_35 e :=
  matched_iff check_dab0a617fa17_35 e
example : tests check_dab0a617fa17_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十四条（节选）　在堤防工程管理范围内，经科学论证严重影响工程安全、行洪安全、抗洪抢险的设施，由工程所在地县级以上人民政府组织防汛主管部门和有关部门划定清障边线，
明示承办与办理环节
-/
def check_f40b13485c62_24 : Rule :=
  ⟨"在堤防工程管理范围内，经科学论证严重影响工程安全、行洪安全、抗洪抢险的设施，", false, .government, "工程所在地县级以上人民政府", .operation, "组织防汛主管部门和有关部门划定清障边线"⟩
theorem rule_f40b13485c62_24 (e : Evidence) :
    review check_f40b13485c62_24 e = .matched ↔ confirmed check_f40b13485c62_24 e :=
  matched_iff check_f40b13485c62_24 e
example : tests check_f40b13485c62_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第三十五条（节选）　因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，由县级以上人民政府组织实施修复。
明示承办与办理环节
-/
def check_78fb7a790ec8_35 : Rule :=
  ⟨"因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，", false, .government, "县级以上人民政府", .operation, "组织实施修复"⟩
theorem rule_78fb7a790ec8_35 (e : Evidence) :
    review check_78fb7a790ec8_35 e = .matched ↔ confirmed check_78fb7a790ec8_35 e :=
  matched_iff check_78fb7a790ec8_35 e
example : tests check_78fb7a790ec8_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第二十四条（节选）　个人采挖生活自用的少量矿产，可不登记，采挖地点由乡（镇）人民政府指定。
明示承办与办理环节
-/
def check_94352a7cabee_24 : Rule :=
  ⟨"个人采挖生活自用的少量矿产，可不登记，采挖地点", false, .government, "乡（镇）人民政府", .decision, "指定"⟩
theorem rule_94352a7cabee_24 (e : Evidence) :
    review check_94352a7cabee_24 e = .matched ↔ confirmed check_94352a7cabee_24 e :=
  matched_iff check_94352a7cabee_24 e
example : tests check_94352a7cabee_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五十九条（节选）　自治区地方性法规、自治条例、单行条例需要进一步明确具体含义或者制定后出现新情况，需要明确适用法规、条例依据的，由自治区人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_53969ad9ee78_59 : Rule :=
  ⟨"自治区地方性法规、自治条例、单行条例需要进一步明确具体含义或者制定后出现新情况，需要明确适用法规、条例依据的，", false, .standing, "自治区人民代表大会常务委员会", .response, "解释"⟩
theorem rule_53969ad9ee78_59 (e : Evidence) :
    review check_53969ad9ee78_59 e = .matched ↔ confirmed check_53969ad9ee78_59 e :=
  matched_iff check_53969ad9ee78_59 e
example : tests check_53969ad9ee78_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第二十二条（节选）　同级行政执法机关之间发生权力归属等行政执法争议的，由司法行政部门报请本级人民政府决定。
明示承办与办理环节
-/
def check_d6e4d08b4c84_22 : Rule :=
  ⟨"同级行政执法机关之间发生权力归属等行政执法争议的，", false, .department, "司法行政部门", .submission, "报请本级人民政府决定"⟩
theorem rule_d6e4d08b4c84_22 (e : Evidence) :
    review check_d6e4d08b4c84_22 e = .matched ↔ confirmed check_d6e4d08b4c84_22 e :=
  matched_iff check_d6e4d08b4c84_22 e
example : tests check_d6e4d08b4c84_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三十六条（节选）　不符合享受工伤保险待遇条件的，按照《伤残抚恤管理办法》及有关规定，由民政部门评定伤残等级并落实相应待遇。
明示承办与办理环节
-/
def check_9964549933cd_36 : Rule :=
  ⟨"不符合享受工伤保险待遇条件的，按照《伤残抚恤管理办法》及有关规定，", false, .department, "民政部门", .decision, "评定伤残等级并落实相应待遇"⟩
theorem rule_9964549933cd_36 (e : Evidence) :
    review check_9964549933cd_36 e = .matched ↔ confirmed check_9964549933cd_36 e :=
  matched_iff check_9964549933cd_36 e
example : tests check_9964549933cd_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第九条（节选）　根据社会对邮电通信的需求，各级人民政府应组织有关部门制定本区域内的通信行业规划和分期实施计划，并将其纳入经济和社会发展总体规划，由邮电部门负责组织实施。
明示承办与办理环节
-/
def check_c351da1cef2c_9 : Rule :=
  ⟨"根据社会对邮电通信的需求，各级人民政府应组织有关部门制定本区域内的通信行业规划和分期实施计划，并将其纳入经济和社会发展总体规划，", false, .department, "邮电部门", .operation, "负责组织实施"⟩
theorem rule_c351da1cef2c_9 (e : Evidence) :
    review check_c351da1cef2c_9 e = .matched ↔ confirmed check_c351da1cef2c_9 e :=
  matched_iff check_c351da1cef2c_9 e
example : tests check_c351da1cef2c_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十条（节选）　需要通过禁行路线或在禁止停车地段停车时，由有关部门核准通行、停车。
明示承办与办理环节
-/
def check_c351da1cef2c_40 : Rule :=
  ⟨"需要通过禁行路线或在禁止停车地段停车时，", false, .department, "有关部门", .approval, "核准通行、停车"⟩
theorem rule_c351da1cef2c_40 (e : Evidence) :
    review check_c351da1cef2c_40 e = .matched ↔ confirmed check_c351da1cef2c_40 e :=
  matched_iff check_c351da1cef2c_40 e
example : tests check_c351da1cef2c_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十五条（节选）　涉及违反工商行政管理规定的，由工商行政管理机关处理；
明示承办与办理环节
-/
def check_c351da1cef2c_55 : Rule :=
  ⟨"涉及违反工商行政管理规定的，", false, .body, "工商行政管理机关", .response, "处理"⟩
theorem rule_c351da1cef2c_55 (e : Evidence) :
    review check_c351da1cef2c_55 e = .matched ↔ confirmed check_c351da1cef2c_55 e :=
  matched_iff check_c351da1cef2c_55 e
example : tests check_c351da1cef2c_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十六条（节选）　违反本条例第二十条、第二十一条、第二十二条规定的，由工商行政管理机关处理。
明示承办与办理环节
-/
def check_c351da1cef2c_56 : Rule :=
  ⟨"违反本条例第二十条、第二十一条、第二十二条规定的，", false, .body, "工商行政管理机关", .response, "处理"⟩
theorem rule_c351da1cef2c_56 (e : Evidence) :
    review check_c351da1cef2c_56 e = .matched ↔ confirmed check_c351da1cef2c_56 e :=
  matched_iff check_c351da1cef2c_56 e
example : tests check_c351da1cef2c_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十七条（节选）　涉及违反税收、工商、物价管理规定的，由相关管理机关处理；
明示承办与办理环节
-/
def check_c351da1cef2c_57 : Rule :=
  ⟨"涉及违反税收、工商、物价管理规定的，", false, .body, "相关管理机关", .response, "处理"⟩
theorem rule_c351da1cef2c_57 (e : Evidence) :
    review check_c351da1cef2c_57 e = .matched ↔ confirmed check_c351da1cef2c_57 e :=
  matched_iff check_c351da1cef2c_57 e
example : tests check_c351da1cef2c_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六十六条（节选）　本条例适用中的具体问题，由西藏自治区邮电管理局负责解释。
明示承办与办理环节
-/
def check_c351da1cef2c_66 : Rule :=
  ⟨"本条例适用中的具体问题，", false, .office, "西藏自治区邮电管理局", .response, "负责解释"⟩
theorem rule_c351da1cef2c_66 (e : Evidence) :
    review check_c351da1cef2c_66 e = .matched ↔ confirmed check_c351da1cef2c_66 e :=
  matched_iff check_c351da1cef2c_66 e
example : tests check_c351da1cef2c_66 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
