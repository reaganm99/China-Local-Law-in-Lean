import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二十七条（节选）　对承办单位按照本条例第二十四条规定反馈的热线事项，市热线工作机构应当逐一审核，并向来电人回访核实办理情况，请来电人对办理情况予以评价。
应为事项正反记录核对
-/
def check_55188a4fd589_27 : Rule :=
  ⟨"对承办单位按照本条例第二十四条规定反馈的热线事项，市热线工作机构", .duty, "逐一审核，并向来电人回访核实办理情况，请来电人对办理情况予以评价"⟩
theorem rule_55188a4fd589_27 (e : Evidence) :
    (review check_55188a4fd589_27 e = present check_55188a4fd589_27.mode ↔ eligible check_55188a4fd589_27 e ∧
      e.confirms check_55188a4fd589_27.conduct = .yes ∧ e.refutes check_55188a4fd589_27.conduct = .no) ∧
    (review check_55188a4fd589_27 e = absent check_55188a4fd589_27.mode ↔ eligible check_55188a4fd589_27 e ∧
      e.confirms check_55188a4fd589_27.conduct = .no ∧ e.refutes check_55188a4fd589_27.conduct = .yes) ∧
    (review check_55188a4fd589_27 e = .conflict ↔ eligible check_55188a4fd589_27 e ∧
      e.confirms check_55188a4fd589_27.conduct = .yes ∧ e.refutes check_55188a4fd589_27.conduct = .yes) :=
  outcomes check_55188a4fd589_27 e
example : tests check_55188a4fd589_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第三十二条（节选）　热线工作机构、承办单位和其他参与热线事项办理的单位及其工作人员，不得将控告、举报材料和来电人信息及有关情况透露或者转交给被控告、举报的单位或者个人。
禁止事项正反记录核对
-/
def check_55188a4fd589_32 : Rule :=
  ⟨"热线工作机构、承办单位和其他参与热线事项办理的单位及其工作人员，", .ban, "将控告、举报材料和来电人信息及有关情况透露或者转交给被控告、举报的单位或者个人"⟩
theorem rule_55188a4fd589_32 (e : Evidence) :
    (review check_55188a4fd589_32 e = present check_55188a4fd589_32.mode ↔ eligible check_55188a4fd589_32 e ∧
      e.confirms check_55188a4fd589_32.conduct = .yes ∧ e.refutes check_55188a4fd589_32.conduct = .no) ∧
    (review check_55188a4fd589_32 e = absent check_55188a4fd589_32.mode ↔ eligible check_55188a4fd589_32 e ∧
      e.confirms check_55188a4fd589_32.conduct = .no ∧ e.refutes check_55188a4fd589_32.conduct = .yes) ∧
    (review check_55188a4fd589_32 e = .conflict ↔ eligible check_55188a4fd589_32 e ∧
      e.confirms check_55188a4fd589_32.conduct = .yes ∧ e.refutes check_55188a4fd589_32.conduct = .yes) :=
  outcomes check_55188a4fd589_32 e
example : tests check_55188a4fd589_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市人工影响天气安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
原文节选
第四条（节选）　人工影响天气作业点建设用地属于公益性事业用地，市、区县人民政府应当予以保障，并依法对所征收或者征用土地给予补偿。
应为事项正反记录核对
-/
def check_db1af6d6b201_4 : Rule :=
  ⟨"人工影响天气作业点建设用地属于公益性事业用地，市、区县人民政府", .duty, "予以保障，并依法对所征收或者征用土地给予补偿"⟩
theorem rule_db1af6d6b201_4 (e : Evidence) :
    (review check_db1af6d6b201_4 e = present check_db1af6d6b201_4.mode ↔ eligible check_db1af6d6b201_4 e ∧
      e.confirms check_db1af6d6b201_4.conduct = .yes ∧ e.refutes check_db1af6d6b201_4.conduct = .no) ∧
    (review check_db1af6d6b201_4 e = absent check_db1af6d6b201_4.mode ↔ eligible check_db1af6d6b201_4 e ∧
      e.confirms check_db1af6d6b201_4.conduct = .no ∧ e.refutes check_db1af6d6b201_4.conduct = .yes) ∧
    (review check_db1af6d6b201_4 e = .conflict ↔ eligible check_db1af6d6b201_4 e ∧
      e.confirms check_db1af6d6b201_4.conduct = .yes ∧ e.refutes check_db1af6d6b201_4.conduct = .yes) :=
  outcomes check_db1af6d6b201_4 e
example : tests check_db1af6d6b201_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第三十一条（节选）　职工代表对所在选举单位的职工负责，其所在选举单位的职工有权监督和罢免本选举单位的职工代表。
权利行使正反记录核对
-/
def check_441b8cf717e2_31 : Rule :=
  ⟨"职工代表对所在选举单位的职工负责，其所在选举单位的职工", .right, "监督和罢免本选举单位的职工代表"⟩
theorem rule_441b8cf717e2_31 (e : Evidence) :
    (review check_441b8cf717e2_31 e = present check_441b8cf717e2_31.mode ↔ eligible check_441b8cf717e2_31 e ∧
      e.confirms check_441b8cf717e2_31.conduct = .yes ∧ e.refutes check_441b8cf717e2_31.conduct = .no) ∧
    (review check_441b8cf717e2_31 e = absent check_441b8cf717e2_31.mode ↔ eligible check_441b8cf717e2_31 e ∧
      e.confirms check_441b8cf717e2_31.conduct = .no ∧ e.refutes check_441b8cf717e2_31.conduct = .yes) ∧
    (review check_441b8cf717e2_31 e = .conflict ↔ eligible check_441b8cf717e2_31 e ∧
      e.confirms check_441b8cf717e2_31.conduct = .yes ∧ e.refutes check_441b8cf717e2_31.conduct = .yes) :=
  outcomes check_441b8cf717e2_31 e
example : tests check_441b8cf717e2_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第三十四条（节选）　政策制定机关可以委托第三方机构进行公平竞争评估。
可选事项正反记录核对
-/
def check_3f81740941e3_34 : Rule :=
  ⟨"政策制定机关", .choice, "委托第三方机构进行公平竞争评估"⟩
theorem rule_3f81740941e3_34 (e : Evidence) :
    (review check_3f81740941e3_34 e = present check_3f81740941e3_34.mode ↔ eligible check_3f81740941e3_34 e ∧
      e.confirms check_3f81740941e3_34.conduct = .yes ∧ e.refutes check_3f81740941e3_34.conduct = .no) ∧
    (review check_3f81740941e3_34 e = absent check_3f81740941e3_34.mode ↔ eligible check_3f81740941e3_34 e ∧
      e.confirms check_3f81740941e3_34.conduct = .no ∧ e.refutes check_3f81740941e3_34.conduct = .yes) ∧
    (review check_3f81740941e3_34 e = .conflict ↔ eligible check_3f81740941e3_34 e ∧
      e.confirms check_3f81740941e3_34.conduct = .yes ∧ e.refutes check_3f81740941e3_34.conduct = .yes) :=
  outcomes check_3f81740941e3_34 e
example : tests check_3f81740941e3_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第四十一条（节选）　市、区县人民政府及其有关部门应当根据不同领域特点和风险等级采取差异化分类监管措施。
应为事项正反记录核对
-/
def check_3f81740941e3_41 : Rule :=
  ⟨"市、区县人民政府及其有关部门", .duty, "根据不同领域特点和风险等级采取差异化分类监管措施"⟩
theorem rule_3f81740941e3_41 (e : Evidence) :
    (review check_3f81740941e3_41 e = present check_3f81740941e3_41.mode ↔ eligible check_3f81740941e3_41 e ∧
      e.confirms check_3f81740941e3_41.conduct = .yes ∧ e.refutes check_3f81740941e3_41.conduct = .no) ∧
    (review check_3f81740941e3_41 e = absent check_3f81740941e3_41.mode ↔ eligible check_3f81740941e3_41 e ∧
      e.confirms check_3f81740941e3_41.conduct = .no ∧ e.refutes check_3f81740941e3_41.conduct = .yes) ∧
    (review check_3f81740941e3_41 e = .conflict ↔ eligible check_3f81740941e3_41 e ∧
      e.confirms check_3f81740941e3_41.conduct = .yes ∧ e.refutes check_3f81740941e3_41.conduct = .yes) :=
  outcomes check_3f81740941e3_41 e
example : tests check_3f81740941e3_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第十七条（节选）　乡镇企业发展基金和乡镇企业科技开发资金可以用于财政贴息、担保等。
可选事项正反记录核对
-/
def check_e36ff1fd41be_17 : Rule :=
  ⟨"乡镇企业发展基金和乡镇企业科技开发资金", .choice, "用于财政贴息、担保等"⟩
theorem rule_e36ff1fd41be_17 (e : Evidence) :
    (review check_e36ff1fd41be_17 e = present check_e36ff1fd41be_17.mode ↔ eligible check_e36ff1fd41be_17 e ∧
      e.confirms check_e36ff1fd41be_17.conduct = .yes ∧ e.refutes check_e36ff1fd41be_17.conduct = .no) ∧
    (review check_e36ff1fd41be_17 e = absent check_e36ff1fd41be_17.mode ↔ eligible check_e36ff1fd41be_17 e ∧
      e.confirms check_e36ff1fd41be_17.conduct = .no ∧ e.refutes check_e36ff1fd41be_17.conduct = .yes) ∧
    (review check_e36ff1fd41be_17 e = .conflict ↔ eligible check_e36ff1fd41be_17 e ∧
      e.confirms check_e36ff1fd41be_17.conduct = .yes ∧ e.refutes check_e36ff1fd41be_17.conduct = .yes) :=
  outcomes check_e36ff1fd41be_17 e
example : tests check_e36ff1fd41be_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第三条（节选）　停车工作应当坚持政府主导、社会协同，科学规划、因地制宜，系统治理、方便群众的原则。
应为事项正反记录核对
-/
def check_097c51d32d21_3 : Rule :=
  ⟨"停车工作", .duty, "坚持政府主导、社会协同，科学规划、因地制宜，系统治理、方便群众的原则"⟩
theorem rule_097c51d32d21_3 (e : Evidence) :
    (review check_097c51d32d21_3 e = present check_097c51d32d21_3.mode ↔ eligible check_097c51d32d21_3 e ∧
      e.confirms check_097c51d32d21_3.conduct = .yes ∧ e.refutes check_097c51d32d21_3.conduct = .no) ∧
    (review check_097c51d32d21_3 e = absent check_097c51d32d21_3.mode ↔ eligible check_097c51d32d21_3 e ∧
      e.confirms check_097c51d32d21_3.conduct = .no ∧ e.refutes check_097c51d32d21_3.conduct = .yes) ∧
    (review check_097c51d32d21_3 e = .conflict ↔ eligible check_097c51d32d21_3 e ∧
      e.confirms check_097c51d32d21_3.conduct = .yes ∧ e.refutes check_097c51d32d21_3.conduct = .yes) :=
  outcomes check_097c51d32d21_3 e
example : tests check_097c51d32d21_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十一条（节选）　新建学校、幼儿园，自然资源和规划部门应当将停车泊位设置要求纳入规划条件，为校内教职工停车和接送学生停车提供便利。
应为事项正反记录核对
-/
def check_097c51d32d21_11 : Rule :=
  ⟨"新建学校、幼儿园，自然资源和规划部门", .duty, "将停车泊位设置要求纳入规划条件，为校内教职工停车和接送学生停车提供便利"⟩
theorem rule_097c51d32d21_11 (e : Evidence) :
    (review check_097c51d32d21_11 e = present check_097c51d32d21_11.mode ↔ eligible check_097c51d32d21_11 e ∧
      e.confirms check_097c51d32d21_11.conduct = .yes ∧ e.refutes check_097c51d32d21_11.conduct = .no) ∧
    (review check_097c51d32d21_11 e = absent check_097c51d32d21_11.mode ↔ eligible check_097c51d32d21_11 e ∧
      e.confirms check_097c51d32d21_11.conduct = .no ∧ e.refutes check_097c51d32d21_11.conduct = .yes) ∧
    (review check_097c51d32d21_11 e = .conflict ↔ eligible check_097c51d32d21_11 e ∧
      e.confirms check_097c51d32d21_11.conduct = .yes ∧ e.refutes check_097c51d32d21_11.conduct = .yes) :=
  outcomes check_097c51d32d21_11 e
example : tests check_097c51d32d21_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第十一条（节选）　消费者购买预付卡时，应当理性消费，注意防范风险，提高自我保护意识，依法维护自身合法权益。
应为事项正反记录核对
-/
def check_d69e5555fb81_11 : Rule :=
  ⟨"消费者购买预付卡时，", .duty, "理性消费，注意防范风险，提高自我保护意识，依法维护自身合法权益"⟩
theorem rule_d69e5555fb81_11 (e : Evidence) :
    (review check_d69e5555fb81_11 e = present check_d69e5555fb81_11.mode ↔ eligible check_d69e5555fb81_11 e ∧
      e.confirms check_d69e5555fb81_11.conduct = .yes ∧ e.refutes check_d69e5555fb81_11.conduct = .no) ∧
    (review check_d69e5555fb81_11 e = absent check_d69e5555fb81_11.mode ↔ eligible check_d69e5555fb81_11 e ∧
      e.confirms check_d69e5555fb81_11.conduct = .no ∧ e.refutes check_d69e5555fb81_11.conduct = .yes) ∧
    (review check_d69e5555fb81_11 e = .conflict ↔ eligible check_d69e5555fb81_11 e ∧
      e.confirms check_d69e5555fb81_11.conduct = .yes ∧ e.refutes check_d69e5555fb81_11.conduct = .yes) :=
  outcomes check_d69e5555fb81_11 e
example : tests check_d69e5555fb81_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第十四条（节选）　市人民政府及水行政、自然资源和规划、园林和林业绿化等部门和有关区县人民政府，应当依据名泉保护规划要求，按照职能分工，对规划明确的保护范围实施严格管控，做好名泉保护相关工作。
应为事项正反记录核对
-/
def check_c423a8a4710f_14 : Rule :=
  ⟨"市人民政府及水行政、自然资源和规划、园林和林业绿化等部门和有关区县人民政府，", .duty, "依据名泉保护规划要求，按照职能分工，对规划明确的保护范围实施严格管控，做好名泉保护相关工作"⟩
theorem rule_c423a8a4710f_14 (e : Evidence) :
    (review check_c423a8a4710f_14 e = present check_c423a8a4710f_14.mode ↔ eligible check_c423a8a4710f_14 e ∧
      e.confirms check_c423a8a4710f_14.conduct = .yes ∧ e.refutes check_c423a8a4710f_14.conduct = .no) ∧
    (review check_c423a8a4710f_14 e = absent check_c423a8a4710f_14.mode ↔ eligible check_c423a8a4710f_14 e ∧
      e.confirms check_c423a8a4710f_14.conduct = .no ∧ e.refutes check_c423a8a4710f_14.conduct = .yes) ∧
    (review check_c423a8a4710f_14 e = .conflict ↔ eligible check_c423a8a4710f_14 e ∧
      e.confirms check_c423a8a4710f_14.conduct = .yes ∧ e.refutes check_c423a8a4710f_14.conduct = .yes) :=
  outcomes check_c423a8a4710f_14 e
example : tests check_c423a8a4710f_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第三十六条（节选）　市人民政府及有关部门应当建立地下水开采管控机制，对枯水期、丰水期的地下水开采实施管控调节。
应为事项正反记录核对
-/
def check_c423a8a4710f_36 : Rule :=
  ⟨"市人民政府及有关部门", .duty, "建立地下水开采管控机制，对枯水期、丰水期的地下水开采实施管控调节"⟩
theorem rule_c423a8a4710f_36 (e : Evidence) :
    (review check_c423a8a4710f_36 e = present check_c423a8a4710f_36.mode ↔ eligible check_c423a8a4710f_36 e ∧
      e.confirms check_c423a8a4710f_36.conduct = .yes ∧ e.refutes check_c423a8a4710f_36.conduct = .no) ∧
    (review check_c423a8a4710f_36 e = absent check_c423a8a4710f_36.mode ↔ eligible check_c423a8a4710f_36 e ∧
      e.confirms check_c423a8a4710f_36.conduct = .no ∧ e.refutes check_c423a8a4710f_36.conduct = .yes) ∧
    (review check_c423a8a4710f_36 e = .conflict ↔ eligible check_c423a8a4710f_36 e ∧
      e.confirms check_c423a8a4710f_36.conduct = .yes ∧ e.refutes check_c423a8a4710f_36.conduct = .yes) :=
  outcomes check_c423a8a4710f_36 e
example : tests check_c423a8a4710f_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第十一条（节选）　对自然地理实体和市区内城市道路、桥梁的命名，民政部门或有关部门应当组织专家论证，并经市地名委员会评议。
应为事项正反记录核对
-/
def check_d29f06259dff_11 : Rule :=
  ⟨"对自然地理实体和市区内城市道路、桥梁的命名，民政部门或有关部门", .duty, "组织专家论证，并经市地名委员会评议"⟩
theorem rule_d29f06259dff_11 (e : Evidence) :
    (review check_d29f06259dff_11 e = present check_d29f06259dff_11.mode ↔ eligible check_d29f06259dff_11 e ∧
      e.confirms check_d29f06259dff_11.conduct = .yes ∧ e.refutes check_d29f06259dff_11.conduct = .no) ∧
    (review check_d29f06259dff_11 e = absent check_d29f06259dff_11.mode ↔ eligible check_d29f06259dff_11 e ∧
      e.confirms check_d29f06259dff_11.conduct = .no ∧ e.refutes check_d29f06259dff_11.conduct = .yes) ∧
    (review check_d29f06259dff_11 e = .conflict ↔ eligible check_d29f06259dff_11 e ∧
      e.confirms check_d29f06259dff_11.conduct = .yes ∧ e.refutes check_d29f06259dff_11.conduct = .yes) :=
  outcomes check_d29f06259dff_11 e
example : tests check_d29f06259dff_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第六条（节选）　地方立法应当科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_c6e29f0666d5_6 : Rule :=
  ⟨"地方立法", .duty, "科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_c6e29f0666d5_6 (e : Evidence) :
    (review check_c6e29f0666d5_6 e = present check_c6e29f0666d5_6.mode ↔ eligible check_c6e29f0666d5_6 e ∧
      e.confirms check_c6e29f0666d5_6.conduct = .yes ∧ e.refutes check_c6e29f0666d5_6.conduct = .no) ∧
    (review check_c6e29f0666d5_6 e = absent check_c6e29f0666d5_6.mode ↔ eligible check_c6e29f0666d5_6 e ∧
      e.confirms check_c6e29f0666d5_6.conduct = .no ∧ e.refutes check_c6e29f0666d5_6.conduct = .yes) ∧
    (review check_c6e29f0666d5_6 e = .conflict ↔ eligible check_c6e29f0666d5_6 e ∧
      e.confirms check_c6e29f0666d5_6.conduct = .yes ∧ e.refutes check_c6e29f0666d5_6.conduct = .yes) :=
  outcomes check_c6e29f0666d5_6 e
example : tests check_c6e29f0666d5_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第七条（节选）　地方立法应当从本市实际出发，突出地方特色，解决实际问题。
应为事项正反记录核对
-/
def check_c6e29f0666d5_7 : Rule :=
  ⟨"地方立法", .duty, "从本市实际出发，突出地方特色，解决实际问题"⟩
theorem rule_c6e29f0666d5_7 (e : Evidence) :
    (review check_c6e29f0666d5_7 e = present check_c6e29f0666d5_7.mode ↔ eligible check_c6e29f0666d5_7 e ∧
      e.confirms check_c6e29f0666d5_7.conduct = .yes ∧ e.refutes check_c6e29f0666d5_7.conduct = .no) ∧
    (review check_c6e29f0666d5_7 e = absent check_c6e29f0666d5_7.mode ↔ eligible check_c6e29f0666d5_7 e ∧
      e.confirms check_c6e29f0666d5_7.conduct = .no ∧ e.refutes check_c6e29f0666d5_7.conduct = .yes) ∧
    (review check_c6e29f0666d5_7 e = .conflict ↔ eligible check_c6e29f0666d5_7 e ∧
      e.confirms check_c6e29f0666d5_7.conduct = .yes ∧ e.refutes check_c6e29f0666d5_7.conduct = .yes) :=
  outcomes check_c6e29f0666d5_7 e
example : tests check_c6e29f0666d5_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_c6e29f0666d5_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_c6e29f0666d5_8 (e : Evidence) :
    (review check_c6e29f0666d5_8 e = present check_c6e29f0666d5_8.mode ↔ eligible check_c6e29f0666d5_8 e ∧
      e.confirms check_c6e29f0666d5_8.conduct = .yes ∧ e.refutes check_c6e29f0666d5_8.conduct = .no) ∧
    (review check_c6e29f0666d5_8 e = absent check_c6e29f0666d5_8.mode ↔ eligible check_c6e29f0666d5_8 e ∧
      e.confirms check_c6e29f0666d5_8.conduct = .no ∧ e.refutes check_c6e29f0666d5_8.conduct = .yes) ∧
    (review check_c6e29f0666d5_8 e = .conflict ↔ eligible check_c6e29f0666d5_8 e ∧
      e.confirms check_c6e29f0666d5_8.conduct = .yes ∧ e.refutes check_c6e29f0666d5_8.conduct = .yes) :=
  outcomes check_c6e29f0666d5_8 e
example : tests check_c6e29f0666d5_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四十八条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_c6e29f0666d5_48 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_c6e29f0666d5_48 (e : Evidence) :
    (review check_c6e29f0666d5_48 e = present check_c6e29f0666d5_48.mode ↔ eligible check_c6e29f0666d5_48 e ∧
      e.confirms check_c6e29f0666d5_48.conduct = .yes ∧ e.refutes check_c6e29f0666d5_48.conduct = .no) ∧
    (review check_c6e29f0666d5_48 e = absent check_c6e29f0666d5_48.mode ↔ eligible check_c6e29f0666d5_48 e ∧
      e.confirms check_c6e29f0666d5_48.conduct = .no ∧ e.refutes check_c6e29f0666d5_48.conduct = .yes) ∧
    (review check_c6e29f0666d5_48 e = .conflict ↔ eligible check_c6e29f0666d5_48 e ∧
      e.confirms check_c6e29f0666d5_48.conduct = .yes ∧ e.refutes check_c6e29f0666d5_48.conduct = .yes) :=
  outcomes check_c6e29f0666d5_48 e
example : tests check_c6e29f0666d5_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五十一条（节选）　经审定的修建性详细规划、建设工程设计方案或者建筑方案应当作为建设工程规划许可证或者乡村建设规划许可证的附件，与许可证具有同等效力。
应为事项正反记录核对
-/
def check_e171b07aa5df_51 : Rule :=
  ⟨"经审定的修建性详细规划、建设工程设计方案或者建筑方案", .duty, "作为建设工程规划许可证或者乡村建设规划许可证的附件，与许可证具有同等效力"⟩
theorem rule_e171b07aa5df_51 (e : Evidence) :
    (review check_e171b07aa5df_51 e = present check_e171b07aa5df_51.mode ↔ eligible check_e171b07aa5df_51 e ∧
      e.confirms check_e171b07aa5df_51.conduct = .yes ∧ e.refutes check_e171b07aa5df_51.conduct = .no) ∧
    (review check_e171b07aa5df_51 e = absent check_e171b07aa5df_51.mode ↔ eligible check_e171b07aa5df_51 e ∧
      e.confirms check_e171b07aa5df_51.conduct = .no ∧ e.refutes check_e171b07aa5df_51.conduct = .yes) ∧
    (review check_e171b07aa5df_51 e = .conflict ↔ eligible check_e171b07aa5df_51 e ∧
      e.confirms check_e171b07aa5df_51.conduct = .yes ∧ e.refutes check_e171b07aa5df_51.conduct = .yes) :=
  outcomes check_e171b07aa5df_51 e
example : tests check_e171b07aa5df_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第六十九条（节选）　市发展改革、国土资源、环境保护、园林绿化、水利、林业、农业、文物等主管部门应当按照各自职责，会同市城乡规划主管部门，组织编制山体、湖泊、湿地、名泉、河道水系、水源地保护、水土保持等专项规划。
应为事项正反记录核对
-/
def check_e171b07aa5df_69 : Rule :=
  ⟨"市发展改革、国土资源、环境保护、园林绿化、水利、林业、农业、文物等主管部门", .duty, "按照各自职责，会同市城乡规划主管部门，组织编制山体、湖泊、湿地、名泉、河道水系、水源地保护、水土保持等专项规划"⟩
theorem rule_e171b07aa5df_69 (e : Evidence) :
    (review check_e171b07aa5df_69 e = present check_e171b07aa5df_69.mode ↔ eligible check_e171b07aa5df_69 e ∧
      e.confirms check_e171b07aa5df_69.conduct = .yes ∧ e.refutes check_e171b07aa5df_69.conduct = .no) ∧
    (review check_e171b07aa5df_69 e = absent check_e171b07aa5df_69.mode ↔ eligible check_e171b07aa5df_69 e ∧
      e.confirms check_e171b07aa5df_69.conduct = .no ∧ e.refutes check_e171b07aa5df_69.conduct = .yes) ∧
    (review check_e171b07aa5df_69 e = .conflict ↔ eligible check_e171b07aa5df_69 e ∧
      e.confirms check_e171b07aa5df_69.conduct = .yes ∧ e.refutes check_e171b07aa5df_69.conduct = .yes) :=
  outcomes check_e171b07aa5df_69 e
example : tests check_e171b07aa5df_69 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十三条（节选）　对于不符合济南市南部山区保护与发展规划要求的现状建设工程，市人民政府应当组织逐步迁建、改造、拆除。
应为事项正反记录核对
-/
def check_e171b07aa5df_73 : Rule :=
  ⟨"对于不符合济南市南部山区保护与发展规划要求的现状建设工程，市人民政府", .duty, "组织逐步迁建、改造、拆除"⟩
theorem rule_e171b07aa5df_73 (e : Evidence) :
    (review check_e171b07aa5df_73 e = present check_e171b07aa5df_73.mode ↔ eligible check_e171b07aa5df_73 e ∧
      e.confirms check_e171b07aa5df_73.conduct = .yes ∧ e.refutes check_e171b07aa5df_73.conduct = .no) ∧
    (review check_e171b07aa5df_73 e = absent check_e171b07aa5df_73.mode ↔ eligible check_e171b07aa5df_73 e ∧
      e.confirms check_e171b07aa5df_73.conduct = .no ∧ e.refutes check_e171b07aa5df_73.conduct = .yes) ∧
    (review check_e171b07aa5df_73 e = .conflict ↔ eligible check_e171b07aa5df_73 e ∧
      e.confirms check_e171b07aa5df_73.conduct = .yes ∧ e.refutes check_e171b07aa5df_73.conduct = .yes) :=
  outcomes check_e171b07aa5df_73 e
example : tests check_e171b07aa5df_73 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第三条（节选）　市、区人民政府必须加强对中小学校校舍、场地及其周边环境的规划、建设和管理。
应为事项正反记录核对
-/
def check_321077a1d650_3 : Rule :=
  ⟨"市、区人民政府", .duty, "加强对中小学校校舍、场地及其周边环境的规划、建设和管理"⟩
theorem rule_321077a1d650_3 (e : Evidence) :
    (review check_321077a1d650_3 e = present check_321077a1d650_3.mode ↔ eligible check_321077a1d650_3 e ∧
      e.confirms check_321077a1d650_3.conduct = .yes ∧ e.refutes check_321077a1d650_3.conduct = .no) ∧
    (review check_321077a1d650_3 e = absent check_321077a1d650_3.mode ↔ eligible check_321077a1d650_3 e ∧
      e.confirms check_321077a1d650_3.conduct = .no ∧ e.refutes check_321077a1d650_3.conduct = .yes) ∧
    (review check_321077a1d650_3 e = .conflict ↔ eligible check_321077a1d650_3 e ∧
      e.confirms check_321077a1d650_3.conduct = .yes ∧ e.refutes check_321077a1d650_3.conduct = .yes) :=
  outcomes check_321077a1d650_3 e
example : tests check_321077a1d650_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第二十条（节选）　城市轨道交通设施应当按照标准配套建设无障碍设施，与城市轨道交通主体工程同步施工、同步验收、同步交付使用，并与周边的无障碍设施有效衔接、实现贯通。
应为事项正反记录核对
-/
def check_43b306a64e48_20 : Rule :=
  ⟨"城市轨道交通设施", .duty, "按照标准配套建设无障碍设施，与城市轨道交通主体工程同步施工、同步验收、同步交付使用，并与周边的无障碍设施有效衔接、实现贯通"⟩
theorem rule_43b306a64e48_20 (e : Evidence) :
    (review check_43b306a64e48_20 e = present check_43b306a64e48_20.mode ↔ eligible check_43b306a64e48_20 e ∧
      e.confirms check_43b306a64e48_20.conduct = .yes ∧ e.refutes check_43b306a64e48_20.conduct = .no) ∧
    (review check_43b306a64e48_20 e = absent check_43b306a64e48_20.mode ↔ eligible check_43b306a64e48_20 e ∧
      e.confirms check_43b306a64e48_20.conduct = .no ∧ e.refutes check_43b306a64e48_20.conduct = .yes) ∧
    (review check_43b306a64e48_20 e = .conflict ↔ eligible check_43b306a64e48_20 e ∧
      e.confirms check_43b306a64e48_20.conduct = .yes ∧ e.refutes check_43b306a64e48_20.conduct = .yes) :=
  outcomes check_43b306a64e48_20 e
example : tests check_43b306a64e48_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十二条（节选）　工会应当通过多种形式和途径，促进职工再就业和社会保障制度的完善，参与监督社会保险基金的管理、使用以及职工最低生活保障标准的实施。
应为事项正反记录核对
-/
def check_8565113714bb_22 : Rule :=
  ⟨"工会", .duty, "通过多种形式和途径，促进职工再就业和社会保障制度的完善，参与监督社会保险基金的管理、使用以及职工最低生活保障标准的实施"⟩
theorem rule_8565113714bb_22 (e : Evidence) :
    (review check_8565113714bb_22 e = present check_8565113714bb_22.mode ↔ eligible check_8565113714bb_22 e ∧
      e.confirms check_8565113714bb_22.conduct = .yes ∧ e.refutes check_8565113714bb_22.conduct = .no) ∧
    (review check_8565113714bb_22 e = absent check_8565113714bb_22.mode ↔ eligible check_8565113714bb_22 e ∧
      e.confirms check_8565113714bb_22.conduct = .no ∧ e.refutes check_8565113714bb_22.conduct = .yes) ∧
    (review check_8565113714bb_22 e = .conflict ↔ eligible check_8565113714bb_22 e ∧
      e.confirms check_8565113714bb_22.conduct = .yes ∧ e.refutes check_8565113714bb_22.conduct = .yes) :=
  outcomes check_8565113714bb_22 e
example : tests check_8565113714bb_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第二十九条（节选）　董事会、监事会中的职工代表在任期内，非因法定或者合同约定事由，公司不得与其解除劳动合同。
禁止事项正反记录核对
-/
def check_8565113714bb_29 : Rule :=
  ⟨"董事会、监事会中的职工代表在任期内，非因法定或者合同约定事由，公司", .ban, "与其解除劳动合同"⟩
theorem rule_8565113714bb_29 (e : Evidence) :
    (review check_8565113714bb_29 e = present check_8565113714bb_29.mode ↔ eligible check_8565113714bb_29 e ∧
      e.confirms check_8565113714bb_29.conduct = .yes ∧ e.refutes check_8565113714bb_29.conduct = .no) ∧
    (review check_8565113714bb_29 e = absent check_8565113714bb_29.mode ↔ eligible check_8565113714bb_29 e ∧
      e.confirms check_8565113714bb_29.conduct = .no ∧ e.refutes check_8565113714bb_29.conduct = .yes) ∧
    (review check_8565113714bb_29 e = .conflict ↔ eligible check_8565113714bb_29 e ∧
      e.confirms check_8565113714bb_29.conduct = .yes ∧ e.refutes check_8565113714bb_29.conduct = .yes) :=
  outcomes check_8565113714bb_29 e
example : tests check_8565113714bb_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第六条（节选）　房屋登记应当按照基本单元进行。
应为事项正反记录核对
-/
def check_94a182d77e32_6 : Rule :=
  ⟨"房屋登记", .duty, "按照基本单元进行"⟩
theorem rule_94a182d77e32_6 (e : Evidence) :
    (review check_94a182d77e32_6 e = present check_94a182d77e32_6.mode ↔ eligible check_94a182d77e32_6 e ∧
      e.confirms check_94a182d77e32_6.conduct = .yes ∧ e.refutes check_94a182d77e32_6.conduct = .no) ∧
    (review check_94a182d77e32_6 e = absent check_94a182d77e32_6.mode ↔ eligible check_94a182d77e32_6 e ∧
      e.confirms check_94a182d77e32_6.conduct = .no ∧ e.refutes check_94a182d77e32_6.conduct = .yes) ∧
    (review check_94a182d77e32_6 e = .conflict ↔ eligible check_94a182d77e32_6 e ∧
      e.confirms check_94a182d77e32_6.conduct = .yes ∧ e.refutes check_94a182d77e32_6.conduct = .yes) :=
  outcomes check_94a182d77e32_6 e
example : tests check_94a182d77e32_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八条（节选）　房屋权利涉及双方或者多方当事人的，应当由双方或者多方当事人共同申请房屋登记。
应为事项正反记录核对
-/
def check_94a182d77e32_8 : Rule :=
  ⟨"房屋权利涉及双方或者多方当事人的，", .duty, "由双方或者多方当事人共同申请房屋登记"⟩
theorem rule_94a182d77e32_8 (e : Evidence) :
    (review check_94a182d77e32_8 e = present check_94a182d77e32_8.mode ↔ eligible check_94a182d77e32_8 e ∧
      e.confirms check_94a182d77e32_8.conduct = .yes ∧ e.refutes check_94a182d77e32_8.conduct = .no) ∧
    (review check_94a182d77e32_8 e = absent check_94a182d77e32_8.mode ↔ eligible check_94a182d77e32_8 e ∧
      e.confirms check_94a182d77e32_8.conduct = .no ∧ e.refutes check_94a182d77e32_8.conduct = .yes) ∧
    (review check_94a182d77e32_8 e = .conflict ↔ eligible check_94a182d77e32_8 e ∧
      e.confirms check_94a182d77e32_8.conduct = .yes ∧ e.refutes check_94a182d77e32_8.conduct = .yes) :=
  outcomes check_94a182d77e32_8 e
example : tests check_94a182d77e32_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第十八条（节选）　市、区县人民政府应当发挥国家历史文化名城优势，依托明府城、老商埠等特色文化片区和文物保护单位、历史建筑、传统风貌建筑等，依法推进历史文化街区、传统风貌区、旅游休闲街区保护利用，扩大城市旅游休闲空间。
应为事项正反记录核对
-/
def check_ea6bed7598ef_18 : Rule :=
  ⟨"市、区县人民政府", .duty, "发挥国家历史文化名城优势，依托明府城、老商埠等特色文化片区和文物保护单位、历史建筑、传统风貌建筑等，依法推进历史文化街区、传统风貌区、旅游休闲街区保护利用，扩大城市旅游休闲空间"⟩
theorem rule_ea6bed7598ef_18 (e : Evidence) :
    (review check_ea6bed7598ef_18 e = present check_ea6bed7598ef_18.mode ↔ eligible check_ea6bed7598ef_18 e ∧
      e.confirms check_ea6bed7598ef_18.conduct = .yes ∧ e.refutes check_ea6bed7598ef_18.conduct = .no) ∧
    (review check_ea6bed7598ef_18 e = absent check_ea6bed7598ef_18.mode ↔ eligible check_ea6bed7598ef_18 e ∧
      e.confirms check_ea6bed7598ef_18.conduct = .no ∧ e.refutes check_ea6bed7598ef_18.conduct = .yes) ∧
    (review check_ea6bed7598ef_18 e = .conflict ↔ eligible check_ea6bed7598ef_18 e ∧
      e.confirms check_ea6bed7598ef_18.conduct = .yes ∧ e.refutes check_ea6bed7598ef_18.conduct = .yes) :=
  outcomes check_ea6bed7598ef_18 e
example : tests check_ea6bed7598ef_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第十三条（节选）　在用机动车和非道路移动机械的所有人、使用人，应当保证装用的排放控制系统正常运行。
应为事项正反记录核对
-/
def check_e93ddb2ef599_13 : Rule :=
  ⟨"在用机动车和非道路移动机械的所有人、使用人，", .duty, "保证装用的排放控制系统正常运行"⟩
theorem rule_e93ddb2ef599_13 (e : Evidence) :
    (review check_e93ddb2ef599_13 e = present check_e93ddb2ef599_13.mode ↔ eligible check_e93ddb2ef599_13 e ∧
      e.confirms check_e93ddb2ef599_13.conduct = .yes ∧ e.refutes check_e93ddb2ef599_13.conduct = .no) ∧
    (review check_e93ddb2ef599_13 e = absent check_e93ddb2ef599_13.mode ↔ eligible check_e93ddb2ef599_13 e ∧
      e.confirms check_e93ddb2ef599_13.conduct = .no ∧ e.refutes check_e93ddb2ef599_13.conduct = .yes) ∧
    (review check_e93ddb2ef599_13 e = .conflict ↔ eligible check_e93ddb2ef599_13 e ∧
      e.confirms check_e93ddb2ef599_13.conduct = .yes ∧ e.refutes check_e93ddb2ef599_13.conduct = .yes) :=
  outcomes check_e93ddb2ef599_13 e
example : tests check_e93ddb2ef599_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十五条（节选）　经批准的水土保持方案应当由生产建设单位在施工现场进行公示，接受社会监督。
应为事项正反记录核对
-/
def check_3c9b7394c1ce_15 : Rule :=
  ⟨"经批准的水土保持方案", .duty, "由生产建设单位在施工现场进行公示，接受社会监督"⟩
theorem rule_3c9b7394c1ce_15 (e : Evidence) :
    (review check_3c9b7394c1ce_15 e = present check_3c9b7394c1ce_15.mode ↔ eligible check_3c9b7394c1ce_15 e ∧
      e.confirms check_3c9b7394c1ce_15.conduct = .yes ∧ e.refutes check_3c9b7394c1ce_15.conduct = .no) ∧
    (review check_3c9b7394c1ce_15 e = absent check_3c9b7394c1ce_15.mode ↔ eligible check_3c9b7394c1ce_15 e ∧
      e.confirms check_3c9b7394c1ce_15.conduct = .no ∧ e.refutes check_3c9b7394c1ce_15.conduct = .yes) ∧
    (review check_3c9b7394c1ce_15 e = .conflict ↔ eligible check_3c9b7394c1ce_15 e ∧
      e.confirms check_3c9b7394c1ce_15.conduct = .yes ∧ e.refutes check_3c9b7394c1ce_15.conduct = .yes) :=
  outcomes check_3c9b7394c1ce_15 e
example : tests check_3c9b7394c1ce_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十二条（节选）　市、区县水行政主管部门应当根据上一级水行政主管部门确定的水量分配指标和年度预测水资源可利用总量，制定辖区内年度水资源配置方案，对水资源实施统一调度。
应为事项正反记录核对
-/
def check_c2dd07cbd482_12 : Rule :=
  ⟨"市、区县水行政主管部门", .duty, "根据上一级水行政主管部门确定的水量分配指标和年度预测水资源可利用总量，制定辖区内年度水资源配置方案，对水资源实施统一调度"⟩
theorem rule_c2dd07cbd482_12 (e : Evidence) :
    (review check_c2dd07cbd482_12 e = present check_c2dd07cbd482_12.mode ↔ eligible check_c2dd07cbd482_12 e ∧
      e.confirms check_c2dd07cbd482_12.conduct = .yes ∧ e.refutes check_c2dd07cbd482_12.conduct = .no) ∧
    (review check_c2dd07cbd482_12 e = absent check_c2dd07cbd482_12.mode ↔ eligible check_c2dd07cbd482_12 e ∧
      e.confirms check_c2dd07cbd482_12.conduct = .no ∧ e.refutes check_c2dd07cbd482_12.conduct = .yes) ∧
    (review check_c2dd07cbd482_12 e = .conflict ↔ eligible check_c2dd07cbd482_12 e ∧
      e.confirms check_c2dd07cbd482_12.conduct = .yes ∧ e.refutes check_c2dd07cbd482_12.conduct = .yes) :=
  outcomes check_c2dd07cbd482_12 e
example : tests check_c2dd07cbd482_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第二十八条（节选）　新建、改建、扩建建设项目直接从地表或者地下取水的，应当进行建设项目水资源论证。
应为事项正反记录核对
-/
def check_c2dd07cbd482_28 : Rule :=
  ⟨"新建、改建、扩建建设项目直接从地表或者地下取水的，", .duty, "进行建设项目水资源论证"⟩
theorem rule_c2dd07cbd482_28 (e : Evidence) :
    (review check_c2dd07cbd482_28 e = present check_c2dd07cbd482_28.mode ↔ eligible check_c2dd07cbd482_28 e ∧
      e.confirms check_c2dd07cbd482_28.conduct = .yes ∧ e.refutes check_c2dd07cbd482_28.conduct = .no) ∧
    (review check_c2dd07cbd482_28 e = absent check_c2dd07cbd482_28.mode ↔ eligible check_c2dd07cbd482_28 e ∧
      e.confirms check_c2dd07cbd482_28.conduct = .no ∧ e.refutes check_c2dd07cbd482_28.conduct = .yes) ∧
    (review check_c2dd07cbd482_28 e = .conflict ↔ eligible check_c2dd07cbd482_28 e ∧
      e.confirms check_c2dd07cbd482_28.conduct = .yes ∧ e.refutes check_c2dd07cbd482_28.conduct = .yes) :=
  outcomes check_c2dd07cbd482_28 e
example : tests check_c2dd07cbd482_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十二条（节选）　建设单位应当在物业管理区域内配置物业服务用房。
应为事项正反记录核对
-/
def check_6a0924ef5b6d_12 : Rule :=
  ⟨"建设单位", .duty, "在物业管理区域内配置物业服务用房"⟩
theorem rule_6a0924ef5b6d_12 (e : Evidence) :
    (review check_6a0924ef5b6d_12 e = present check_6a0924ef5b6d_12.mode ↔ eligible check_6a0924ef5b6d_12 e ∧
      e.confirms check_6a0924ef5b6d_12.conduct = .yes ∧ e.refutes check_6a0924ef5b6d_12.conduct = .no) ∧
    (review check_6a0924ef5b6d_12 e = absent check_6a0924ef5b6d_12.mode ↔ eligible check_6a0924ef5b6d_12 e ∧
      e.confirms check_6a0924ef5b6d_12.conduct = .no ∧ e.refutes check_6a0924ef5b6d_12.conduct = .yes) ∧
    (review check_6a0924ef5b6d_12 e = .conflict ↔ eligible check_6a0924ef5b6d_12 e ∧
      e.confirms check_6a0924ef5b6d_12.conduct = .yes ∧ e.refutes check_6a0924ef5b6d_12.conduct = .yes) :=
  outcomes check_6a0924ef5b6d_12 e
example : tests check_6a0924ef5b6d_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第三条（节选）　绩效管理应当坚持围绕大局、突出重点，注重实绩、鼓励创新，科学规范、公开公正，综合评判、奖优罚劣的原则。
应为事项正反记录核对
-/
def check_183554a0a20c_3 : Rule :=
  ⟨"绩效管理", .duty, "坚持围绕大局、突出重点，注重实绩、鼓励创新，科学规范、公开公正，综合评判、奖优罚劣的原则"⟩
theorem rule_183554a0a20c_3 (e : Evidence) :
    (review check_183554a0a20c_3 e = present check_183554a0a20c_3.mode ↔ eligible check_183554a0a20c_3 e ∧
      e.confirms check_183554a0a20c_3.conduct = .yes ∧ e.refutes check_183554a0a20c_3.conduct = .no) ∧
    (review check_183554a0a20c_3 e = absent check_183554a0a20c_3.mode ↔ eligible check_183554a0a20c_3 e ∧
      e.confirms check_183554a0a20c_3.conduct = .no ∧ e.refutes check_183554a0a20c_3.conduct = .yes) ∧
    (review check_183554a0a20c_3 e = .conflict ↔ eligible check_183554a0a20c_3 e ∧
      e.confirms check_183554a0a20c_3.conduct = .yes ∧ e.refutes check_183554a0a20c_3.conduct = .yes) :=
  outcomes check_183554a0a20c_3 e
example : tests check_183554a0a20c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第六条（节选）　绩效管理工作应当运用互联网等现代信息技术，建立绩效全程管理信息化系统，实现信息整合、动态更新、公开共享。
应为事项正反记录核对
-/
def check_183554a0a20c_6 : Rule :=
  ⟨"绩效管理工作", .duty, "运用互联网等现代信息技术，建立绩效全程管理信息化系统，实现信息整合、动态更新、公开共享"⟩
theorem rule_183554a0a20c_6 (e : Evidence) :
    (review check_183554a0a20c_6 e = present check_183554a0a20c_6.mode ↔ eligible check_183554a0a20c_6 e ∧
      e.confirms check_183554a0a20c_6.conduct = .yes ∧ e.refutes check_183554a0a20c_6.conduct = .no) ∧
    (review check_183554a0a20c_6 e = absent check_183554a0a20c_6.mode ↔ eligible check_183554a0a20c_6 e ∧
      e.confirms check_183554a0a20c_6.conduct = .no ∧ e.refutes check_183554a0a20c_6.conduct = .yes) ∧
    (review check_183554a0a20c_6 e = .conflict ↔ eligible check_183554a0a20c_6 e ∧
      e.confirms check_183554a0a20c_6.conduct = .yes ∧ e.refutes check_183554a0a20c_6.conduct = .yes) :=
  outcomes check_183554a0a20c_6 e
example : tests check_183554a0a20c_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第七条（节选）　鼓励村民委员会或者村集体经济组织进行乡村绿化建设，各级人民政府应当根据实际情况给予资金、技术等方面的支持。
应为事项正反记录核对
-/
def check_d875caf8823f_7 : Rule :=
  ⟨"鼓励村民委员会或者村集体经济组织进行乡村绿化建设，各级人民政府", .duty, "根据实际情况给予资金、技术等方面的支持"⟩
theorem rule_d875caf8823f_7 (e : Evidence) :
    (review check_d875caf8823f_7 e = present check_d875caf8823f_7.mode ↔ eligible check_d875caf8823f_7 e ∧
      e.confirms check_d875caf8823f_7.conduct = .yes ∧ e.refutes check_d875caf8823f_7.conduct = .no) ∧
    (review check_d875caf8823f_7 e = absent check_d875caf8823f_7.mode ↔ eligible check_d875caf8823f_7 e ∧
      e.confirms check_d875caf8823f_7.conduct = .no ∧ e.refutes check_d875caf8823f_7.conduct = .yes) ∧
    (review check_d875caf8823f_7 e = .conflict ↔ eligible check_d875caf8823f_7 e ∧
      e.confirms check_d875caf8823f_7.conduct = .yes ∧ e.refutes check_d875caf8823f_7.conduct = .yes) :=
  outcomes check_d875caf8823f_7 e
example : tests check_d875caf8823f_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第二十一条（节选）　新建、改建、扩建城市道路时，应当合理设置绿化分车带，种植行道树，优先保护原有城市树木和绿化景观。
应为事项正反记录核对
-/
def check_d875caf8823f_21 : Rule :=
  ⟨"新建、改建、扩建城市道路时，", .duty, "合理设置绿化分车带，种植行道树，优先保护原有城市树木和绿化景观"⟩
theorem rule_d875caf8823f_21 (e : Evidence) :
    (review check_d875caf8823f_21 e = present check_d875caf8823f_21.mode ↔ eligible check_d875caf8823f_21 e ∧
      e.confirms check_d875caf8823f_21.conduct = .yes ∧ e.refutes check_d875caf8823f_21.conduct = .no) ∧
    (review check_d875caf8823f_21 e = absent check_d875caf8823f_21.mode ↔ eligible check_d875caf8823f_21 e ∧
      e.confirms check_d875caf8823f_21.conduct = .no ∧ e.refutes check_d875caf8823f_21.conduct = .yes) ∧
    (review check_d875caf8823f_21 e = .conflict ↔ eligible check_d875caf8823f_21 e ∧
      e.confirms check_d875caf8823f_21.conduct = .yes ∧ e.refutes check_d875caf8823f_21.conduct = .yes) :=
  outcomes check_d875caf8823f_21 e
example : tests check_d875caf8823f_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第三十四条（节选）　市人民政府、绿化主管部门和有关部门应当高起点定位、高标准规划，高质量推进新旧动能转换起步区生态建设，形成大型森林带，优化特色公园、林荫道路、慢行系统、滨水空间串联融合的绿化布局。
应为事项正反记录核对
-/
def check_d875caf8823f_34 : Rule :=
  ⟨"市人民政府、绿化主管部门和有关部门", .duty, "高起点定位、高标准规划，高质量推进新旧动能转换起步区生态建设，形成大型森林带，优化特色公园、林荫道路、慢行系统、滨水空间串联融合的绿化布局"⟩
theorem rule_d875caf8823f_34 (e : Evidence) :
    (review check_d875caf8823f_34 e = present check_d875caf8823f_34.mode ↔ eligible check_d875caf8823f_34 e ∧
      e.confirms check_d875caf8823f_34.conduct = .yes ∧ e.refutes check_d875caf8823f_34.conduct = .no) ∧
    (review check_d875caf8823f_34 e = absent check_d875caf8823f_34.mode ↔ eligible check_d875caf8823f_34 e ∧
      e.confirms check_d875caf8823f_34.conduct = .no ∧ e.refutes check_d875caf8823f_34.conduct = .yes) ∧
    (review check_d875caf8823f_34 e = .conflict ↔ eligible check_d875caf8823f_34 e ∧
      e.confirms check_d875caf8823f_34.conduct = .yes ∧ e.refutes check_d875caf8823f_34.conduct = .yes) :=
  outcomes check_d875caf8823f_34 e
example : tests check_d875caf8823f_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十九条（节选）　城镇新区建设、旧城改造和市政基础设施建设应当结合城市雨水、污水管网和排水设施改造，配套建设下沉式绿地、植草沟、雨水湿地、渗透式路面等雨水滞留渗透、收集利用设施。
应为事项正反记录核对
-/
def check_284707f7a9b2_29 : Rule :=
  ⟨"城镇新区建设、旧城改造和市政基础设施建设", .duty, "结合城市雨水、污水管网和排水设施改造，配套建设下沉式绿地、植草沟、雨水湿地、渗透式路面等雨水滞留渗透、收集利用设施"⟩
theorem rule_284707f7a9b2_29 (e : Evidence) :
    (review check_284707f7a9b2_29 e = present check_284707f7a9b2_29.mode ↔ eligible check_284707f7a9b2_29 e ∧
      e.confirms check_284707f7a9b2_29.conduct = .yes ∧ e.refutes check_284707f7a9b2_29.conduct = .no) ∧
    (review check_284707f7a9b2_29 e = absent check_284707f7a9b2_29.mode ↔ eligible check_284707f7a9b2_29 e ∧
      e.confirms check_284707f7a9b2_29.conduct = .no ∧ e.refutes check_284707f7a9b2_29.conduct = .yes) ∧
    (review check_284707f7a9b2_29 e = .conflict ↔ eligible check_284707f7a9b2_29 e ∧
      e.confirms check_284707f7a9b2_29.conduct = .yes ∧ e.refutes check_284707f7a9b2_29.conduct = .yes) :=
  outcomes check_284707f7a9b2_29 e
example : tests check_284707f7a9b2_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第四十六条（节选）　高新区新增建设用地由市人民政府统一征用，对具体建设项目用地市人民政府可以委托高新区管委会负责安排。
可选事项正反记录核对
-/
def check_83f3af86cb9d_46 : Rule :=
  ⟨"高新区新增建设用地由市人民政府统一征用，对具体建设项目用地市人民政府", .choice, "委托高新区管委会负责安排"⟩
theorem rule_83f3af86cb9d_46 (e : Evidence) :
    (review check_83f3af86cb9d_46 e = present check_83f3af86cb9d_46.mode ↔ eligible check_83f3af86cb9d_46 e ∧
      e.confirms check_83f3af86cb9d_46.conduct = .yes ∧ e.refutes check_83f3af86cb9d_46.conduct = .no) ∧
    (review check_83f3af86cb9d_46 e = absent check_83f3af86cb9d_46.mode ↔ eligible check_83f3af86cb9d_46 e ∧
      e.confirms check_83f3af86cb9d_46.conduct = .no ∧ e.refutes check_83f3af86cb9d_46.conduct = .yes) ∧
    (review check_83f3af86cb9d_46 e = .conflict ↔ eligible check_83f3af86cb9d_46 e ∧
      e.confirms check_83f3af86cb9d_46.conduct = .yes ∧ e.refutes check_83f3af86cb9d_46.conduct = .yes) :=
  outcomes check_83f3af86cb9d_46 e
example : tests check_83f3af86cb9d_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第四十九条（节选）　高新区的开发建设应当在规划和建设阶段实施环境影响评价。
应为事项正反记录核对
-/
def check_83f3af86cb9d_49 : Rule :=
  ⟨"高新区的开发建设", .duty, "在规划和建设阶段实施环境影响评价"⟩
theorem rule_83f3af86cb9d_49 (e : Evidence) :
    (review check_83f3af86cb9d_49 e = present check_83f3af86cb9d_49.mode ↔ eligible check_83f3af86cb9d_49 e ∧
      e.confirms check_83f3af86cb9d_49.conduct = .yes ∧ e.refutes check_83f3af86cb9d_49.conduct = .no) ∧
    (review check_83f3af86cb9d_49 e = absent check_83f3af86cb9d_49.mode ↔ eligible check_83f3af86cb9d_49 e ∧
      e.confirms check_83f3af86cb9d_49.conduct = .no ∧ e.refutes check_83f3af86cb9d_49.conduct = .yes) ∧
    (review check_83f3af86cb9d_49 e = .conflict ↔ eligible check_83f3af86cb9d_49 e ∧
      e.confirms check_83f3af86cb9d_49.conduct = .yes ∧ e.refutes check_83f3af86cb9d_49.conduct = .yes) :=
  outcomes check_83f3af86cb9d_49 e
example : tests check_83f3af86cb9d_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
