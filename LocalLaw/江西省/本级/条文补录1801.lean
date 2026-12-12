import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第五条（节选）　县级以上人民政府其他有关部门，应当按照各自的职责，共同做好中小企业促进工作。
依明示要求办理
-/
def check_b953d58365b5_5 : Rule := ⟨"县级以上人民政府其他有关部门，", .instruction, "按照各自的职责", "共同做好中小企业促进工作"⟩
theorem rule_b953d58365b5_5 (e : Evidence) :
    review check_b953d58365b5_5 e = .missing ↔ gap check_b953d58365b5_5 e :=
  gap_iff check_b953d58365b5_5 e
example : tests check_b953d58365b5_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当按照竞争中性原则，保护中小企业依法参与市场公平竞争的权利，
依明示要求办理
-/
def check_b953d58365b5_38 : Rule := ⟨"县级以上人民政府及其有关部门", .instruction, "按照竞争中性原则", "保护中小企业依法参与市场公平竞争的权利"⟩
theorem rule_b953d58365b5_38 (e : Evidence) :
    review check_b953d58365b5_38 e = .missing ↔ gap check_b953d58365b5_38 e :=
  gap_iff check_b953d58365b5_38 e
example : tests check_b953d58365b5_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第四条（节选）　县级以上人民政府发展改革、科技、财政、自然资源、生态环境、住房和城乡建设、交通运输、市场监督管理、税务等部门，应当按照各自职责，共同做好促进发展新型墙体材料的工作。
依明示要求办理
-/
def check_5d2f0703a737_4 : Rule := ⟨"县级以上人民政府发展改革、科技、财政、自然资源、生态环境、住房和城乡建设、交通运输、市场监督管理、税务等部门，", .instruction, "按照各自职责", "共同做好促进发展新型墙体材料的工作"⟩
theorem rule_5d2f0703a737_4 (e : Evidence) :
    review check_5d2f0703a737_4 e = .missing ↔ gap check_5d2f0703a737_4 e :=
  gap_iff check_5d2f0703a737_4 e
example : tests check_5d2f0703a737_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第十二条（节选）　已建成的公路应当按照安全、经济、实用的原则，及时完善交通安全设施。
依明示要求办理
-/
def check_831da815302e_12 : Rule := ⟨"已建成的公路", .instruction, "按照安全、经济、实用的原则", "及时完善交通安全设施"⟩
theorem rule_831da815302e_12 (e : Evidence) :
    review check_831da815302e_12 e = .missing ↔ gap check_831da815302e_12 e :=
  gap_iff check_831da815302e_12 e
example : tests check_831da815302e_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第五条（节选）　县级以上人民政府发展改革、科技、公安、财政、自然资源、生态环境、林业、市场监督管理以及其他有关部门应当按照各自职责，依法做好农作物种子相关工作。
依明示要求办理
-/
def check_71ae564d8fc3_5 : Rule := ⟨"县级以上人民政府发展改革、科技、公安、财政、自然资源、生态环境、林业、市场监督管理以及其他有关部门", .instruction, "按照各自职责", "依法做好农作物种子相关工作"⟩
theorem rule_71ae564d8fc3_5 (e : Evidence) :
    review check_71ae564d8fc3_5 e = .missing ↔ gap check_71ae564d8fc3_5 e :=
  gap_iff check_71ae564d8fc3_5 e
example : tests check_71ae564d8fc3_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第五条（节选）　县级以上人民政府财政、市场监督管理、交通运输、自然资源、教育、审计、信访等部门以及监察机关，应当按照各自的职责，依法做好相关的农民负担监督管理工作。
依明示要求办理
-/
def check_56059db365a8_5 : Rule := ⟨"县级以上人民政府财政、市场监督管理、交通运输、自然资源、教育、审计、信访等部门以及监察机关，", .instruction, "按照各自的职责", "依法做好相关的农民负担监督管理工作"⟩
theorem rule_56059db365a8_5 (e : Evidence) :
    review check_56059db365a8_5 e = .missing ↔ gap check_56059db365a8_5 e :=
  gap_iff check_56059db365a8_5 e
example : tests check_56059db365a8_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第十六条（节选）　建设农田水利工程，应当按照国家和省有关技术规范和标准，编制实施方案。
依明示要求办理
-/
def check_be3134af0827_16 : Rule := ⟨"建设农田水利工程，", .instruction, "按照国家和省有关技术规范和标准", "编制实施方案"⟩
theorem rule_be3134af0827_16 (e : Evidence) :
    review check_be3134af0827_16 e = .missing ↔ gap check_be3134af0827_16 e :=
  gap_iff check_be3134af0827_16 e
example : tests check_be3134af0827_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第九条（节选）　省人民政府出版行政部门，应当根据国家出版规划并结合本省经济社会发展情况，制定全省的出版规划，
根据实际情况办理
-/
def check_246ea1019564_9 : Rule := ⟨"省人民政府出版行政部门，", .circumstance, "根据国家出版规划并结合本省经济社会发展情况", "制定全省的出版规划"⟩
theorem rule_246ea1019564_9 (e : Evidence) :
    review check_246ea1019564_9 e = .missing ↔ gap check_246ea1019564_9 e :=
  gap_iff check_246ea1019564_9 e
example : tests check_246ea1019564_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第十三条（节选）　保密行政管理部门应当按照职责分工，依法做好国家秘密和情报鉴定等工作，
依明示要求办理
-/
def check_a2d805f53855_13 : Rule := ⟨"保密行政管理部门", .instruction, "按照职责分工", "依法做好国家秘密和情报鉴定等工作"⟩
theorem rule_a2d805f53855_13 (e : Evidence) :
    review check_a2d805f53855_13 e = .missing ↔ gap check_a2d805f53855_13 e :=
  gap_iff check_a2d805f53855_13 e
example : tests check_a2d805f53855_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十八条（节选）　县级以上人民政府有关主管部门、单位和乡、镇人民政府应当根据编制城乡规划的需要，及时提供有关基础资料。
根据实际情况办理
-/
def check_e1b3cf9d3cad_18 : Rule := ⟨"县级以上人民政府有关主管部门、单位和乡、镇人民政府", .circumstance, "根据编制城乡规划的需要", "及时提供有关基础资料"⟩
theorem rule_e1b3cf9d3cad_18 (e : Evidence) :
    review check_e1b3cf9d3cad_18 e = .missing ↔ gap check_e1b3cf9d3cad_18 e :=
  gap_iff check_e1b3cf9d3cad_18 e
example : tests check_e1b3cf9d3cad_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第九条（节选）　城市、县人民政府城乡规划行政主管部门和镇人民政府应当根据城市、镇总体规划以及建设发展的需要，制订控制性详细规划的编制计划，
根据实际情况办理
-/
def check_466bca7dd46a_9 : Rule := ⟨"城市、县人民政府城乡规划行政主管部门和镇人民政府", .circumstance, "根据城市、镇总体规划以及建设发展的需要", "制订控制性详细规划的编制计划"⟩
theorem rule_466bca7dd46a_9 (e : Evidence) :
    review check_466bca7dd46a_9 e = .missing ↔ gap check_466bca7dd46a_9 e :=
  gap_iff check_466bca7dd46a_9 e
example : tests check_466bca7dd46a_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十九条（节选）　城市更新项目实施主体应当根据城市更新专项规划和片区策划方案，编制项目实施方案，
依明示要求办理
-/
def check_17ff11528cde_19 : Rule := ⟨"城市更新项目实施主体", .instruction, "根据城市更新专项规划和片区策划方案", "编制项目实施方案"⟩
theorem rule_17ff11528cde_19 (e : Evidence) :
    review check_17ff11528cde_19 e = .missing ↔ gap check_17ff11528cde_19 e :=
  gap_iff check_17ff11528cde_19 e
example : tests check_17ff11528cde_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第十六条（节选）　设区的市和县（市、区）人民政府应当根据全省煤炭消费总量控制规划，制定本行政区域煤炭消费总量控制计划，
依明示要求办理
-/
def check_22c0a992b1de_16 : Rule := ⟨"设区的市和县（市、区）人民政府", .instruction, "根据全省煤炭消费总量控制规划", "制定本行政区域煤炭消费总量控制计划"⟩
theorem rule_22c0a992b1de_16 (e : Evidence) :
    review check_22c0a992b1de_16 e = .missing ↔ gap check_22c0a992b1de_16 e :=
  gap_iff check_22c0a992b1de_16 e
example : tests check_22c0a992b1de_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第四条（节选）　平台经济等新兴行业、领域的生产经营单位应当根据本行业、领域的特点，建立健全并落实全员安全生产责任制，
根据实际情况办理
-/
def check_3dc590c7f321_4 : Rule := ⟨"平台经济等新兴行业、领域的生产经营单位", .circumstance, "根据本行业、领域的特点", "建立健全并落实全员安全生产责任制"⟩
theorem rule_3dc590c7f321_4 (e : Evidence) :
    review check_3dc590c7f321_4 e = .missing ↔ gap check_3dc590c7f321_4 e :=
  gap_iff check_3dc590c7f321_4 e
example : tests check_3dc590c7f321_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第十六条（节选）　被列为文物保护单位的宗教活动场所，应当按照有关文物保护的法律、法规的规定，保护、管理好文物，
依明示要求办理
-/
def check_6d7e5fd787dc_16 : Rule := ⟨"被列为文物保护单位的宗教活动场所，", .instruction, "按照有关文物保护的法律、法规的规定", "保护、管理好文物"⟩
theorem rule_6d7e5fd787dc_16 (e : Evidence) :
    review check_6d7e5fd787dc_16 e = .missing ↔ gap check_6d7e5fd787dc_16 e :=
  gap_iff check_6d7e5fd787dc_16 e
example : tests check_6d7e5fd787dc_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第十五条（节选）　各级人民政府应当按照水土保持规划，采取封育保护、自然修复等措施，
依明示要求办理
-/
def check_9635c3aa9001_15 : Rule := ⟨"各级人民政府", .instruction, "按照水土保持规划", "采取封育保护、自然修复等措施"⟩
theorem rule_9635c3aa9001_15 (e : Evidence) :
    review check_9635c3aa9001_15 e = .missing ↔ gap check_9635c3aa9001_15 e :=
  gap_iff check_9635c3aa9001_15 e
example : tests check_9635c3aa9001_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第二十一条（节选）　省人民政府医疗保障主管部门、卫生健康主管部门应当按照国家和本省有关规定，逐步扩大老年人常用药品和医疗康复项目的基本医疗保险支付范围，
依明示要求办理
-/
def check_a0a3e8b3a550_21 : Rule := ⟨"省人民政府医疗保障主管部门、卫生健康主管部门", .instruction, "按照国家和本省有关规定", "逐步扩大老年人常用药品和医疗康复项目的基本医疗保险支付范围"⟩
theorem rule_a0a3e8b3a550_21 (e : Evidence) :
    review check_a0a3e8b3a550_21 e = .missing ↔ gap check_a0a3e8b3a550_21 e :=
  gap_iff check_a0a3e8b3a550_21 e
example : tests check_a0a3e8b3a550_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第三条（节选）　公民依法举行的集会、游行、示威，各级人民政府应当依照《中华人民共和国集会游行示威法》和本办法，予以保障。
依明示要求办理
-/
def check_406dceff1c4c_3 : Rule := ⟨"公民依法举行的集会、游行、示威，各级人民政府", .instruction, "依照《中华人民共和国集会游行示威法》和本办法", "予以保障"⟩
theorem rule_406dceff1c4c_3 (e : Evidence) :
    review check_406dceff1c4c_3 e = .missing ↔ gap check_406dceff1c4c_3 e :=
  gap_iff check_406dceff1c4c_3 e
example : tests check_406dceff1c4c_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第八条（节选）　机关、团体、企业事业单位以及其他组织应当根据工作职责，明确工作目标，
依明示要求办理
-/
def check_27be0a16f300_8 : Rule := ⟨"机关、团体、企业事业单位以及其他组织", .instruction, "根据工作职责", "明确工作目标"⟩
theorem rule_27be0a16f300_8 (e : Evidence) :
    review check_27be0a16f300_8 e = .missing ↔ gap check_27be0a16f300_8 e :=
  gap_iff check_27be0a16f300_8 e
example : tests check_27be0a16f300_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十五条（节选）　开发区应当按照国家和省有关要求，建立和完善生态环境安全防控体系，
依明示要求办理
-/
def check_6acfc96cd556_15 : Rule := ⟨"开发区", .instruction, "按照国家和省有关要求", "建立和完善生态环境安全防控体系"⟩
theorem rule_6acfc96cd556_15 (e : Evidence) :
    review check_6acfc96cd556_15 e = .missing ↔ gap check_6acfc96cd556_15 e :=
  gap_iff check_6acfc96cd556_15 e
example : tests check_6acfc96cd556_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第二十五条（节选）　开发区管理机构应当按照国家和省有关规定，制定并公布权力清单、责任清单和负面清单。
依明示要求办理
-/
def check_6acfc96cd556_25 : Rule := ⟨"开发区管理机构", .instruction, "按照国家和省有关规定", "制定并公布权力清单、责任清单和负面清单"⟩
theorem rule_6acfc96cd556_25 (e : Evidence) :
    review check_6acfc96cd556_25 e = .missing ↔ gap check_6acfc96cd556_25 e :=
  gap_iff check_6acfc96cd556_25 e
example : tests check_6acfc96cd556_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十三条（节选）　运输部门应当根据新兵运输方案，保证新兵安全、按时到达指定地点。
依明示要求办理
-/
def check_b1f4b07838ae_23 : Rule := ⟨"运输部门", .instruction, "根据新兵运输方案", "保证新兵安全、按时到达指定地点"⟩
theorem rule_b1f4b07838ae_23 (e : Evidence) :
    review check_b1f4b07838ae_23 e = .missing ↔ gap check_b1f4b07838ae_23 e :=
  gap_iff check_b1f4b07838ae_23 e
example : tests check_b1f4b07838ae_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第十五条（节选）　设区的市、县（市、区）人民政府应当根据法律、法规的规定和听证会、征求意见的情况，修改征地补偿安置方案并予以公告。
根据实际情况办理
-/
def check_d6a105acbdd2_15 : Rule := ⟨"设区的市、县（市、区）人民政府", .circumstance, "根据法律、法规的规定和听证会、征求意见的情况", "修改征地补偿安置方案并予以公告"⟩
theorem rule_d6a105acbdd2_15 (e : Evidence) :
    review check_d6a105acbdd2_15 e = .missing ↔ gap check_d6a105acbdd2_15 e :=
  gap_iff check_d6a105acbdd2_15 e
example : tests check_d6a105acbdd2_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十二条（节选）　发生干旱灾害，县级以上人民政府防汛抗旱指挥机构应当按照抗旱预案规定的权限，及时作出启动相应等级抗旱应急响应的决定，
依明示要求办理
-/
def check_71cb889bf1d7_22 : Rule := ⟨"发生干旱灾害，县级以上人民政府防汛抗旱指挥机构", .instruction, "按照抗旱预案规定的权限", "及时作出启动相应等级抗旱应急响应的决定"⟩
theorem rule_71cb889bf1d7_22 (e : Evidence) :
    review check_71cb889bf1d7_22 e = .missing ↔ gap check_71cb889bf1d7_22 e :=
  gap_iff check_71cb889bf1d7_22 e
example : tests check_71cb889bf1d7_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十二条（节选）　报刊、广播、电视、互联网等媒体应当按照有关规定，加强无障碍环境建设、服务的公益宣传。
依明示要求办理
-/
def check_5a223fca4f85_32 : Rule := ⟨"报刊、广播、电视、互联网等媒体", .instruction, "按照有关规定", "加强无障碍环境建设、服务的公益宣传"⟩
theorem rule_5a223fca4f85_32 (e : Evidence) :
    review check_5a223fca4f85_32 e = .missing ↔ gap check_5a223fca4f85_32 e :=
  gap_iff check_5a223fca4f85_32 e
example : tests check_5a223fca4f85_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十五条（节选）　在建制镇规划区进行的各类工程建设，在申请办理用地审批手续前，应当按照《中华人民共和国城乡规划法》的规定，办理建设用地规划许可证。
依明示要求办理
-/
def check_c1bc5351dba3_15 : Rule := ⟨"在建制镇规划区进行的各类工程建设，在申请办理用地审批手续前，", .instruction, "按照《中华人民共和国城乡规划法》的规定", "办理建设用地规划许可证"⟩
theorem rule_c1bc5351dba3_15 (e : Evidence) :
    review check_c1bc5351dba3_15 e = .missing ↔ gap check_c1bc5351dba3_15 e :=
  gap_iff check_c1bc5351dba3_15 e
example : tests check_c1bc5351dba3_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十条（节选）　林木良种基地、林木种质资源库等公益性、基础性林木育种单位应当根据县级以上人民政府林业主管部门的要求，收集和保存珍稀、优良林木种质资源，
依明示要求办理
-/
def check_061885a49bbc_10 : Rule := ⟨"林木良种基地、林木种质资源库等公益性、基础性林木育种单位", .instruction, "根据县级以上人民政府林业主管部门的要求", "收集和保存珍稀、优良林木种质资源"⟩
theorem rule_061885a49bbc_10 (e : Evidence) :
    review check_061885a49bbc_10 e = .missing ↔ gap check_061885a49bbc_10 e :=
  gap_iff check_061885a49bbc_10 e
example : tests check_061885a49bbc_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三十六条（节选）　档案馆应当根据工作需要和社会需求，加强档案的研究整理、编研资政，
根据实际情况办理
-/
def check_df63097d177b_36 : Rule := ⟨"档案馆", .circumstance, "根据工作需要和社会需求", "加强档案的研究整理、编研资政"⟩
theorem rule_df63097d177b_36 (e : Evidence) :
    review check_df63097d177b_36 e = .missing ↔ gap check_df63097d177b_36 e :=
  gap_iff check_df63097d177b_36 e
example : tests check_df63097d177b_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四条（节选）　县级以上人民政府有关部门、乡镇人民政府和街道办事处应当按照各自职责，做好残疾人工作。
依明示要求办理
-/
def check_2d81521eaaf1_4 : Rule := ⟨"县级以上人民政府有关部门、乡镇人民政府和街道办事处", .instruction, "按照各自职责", "做好残疾人工作"⟩
theorem rule_2d81521eaaf1_4 (e : Evidence) :
    review check_2d81521eaaf1_4 e = .missing ↔ gap check_2d81521eaaf1_4 e :=
  gap_iff check_2d81521eaaf1_4 e
example : tests check_2d81521eaaf1_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第十一条（节选）　省气象主管机构应当根据本省的气候资源探测情况，定期向社会发布包括本省基本气候概况、气候资源状况、主要气候事件、气候影响评价等内容的气候状况公报。
根据实际情况办理
-/
def check_0e237a72c83b_11 : Rule := ⟨"省气象主管机构", .circumstance, "根据本省的气候资源探测情况", "定期向社会发布包括本省基本气候概况、气候资源状况、主要气候事件、气候影响评价等内容的气候状况公报"⟩
theorem rule_0e237a72c83b_11 (e : Evidence) :
    review check_0e237a72c83b_11 e = .missing ↔ gap check_0e237a72c83b_11 e :=
  gap_iff check_0e237a72c83b_11 e
example : tests check_0e237a72c83b_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第二十一条（节选）　县级以上人民政府、有关部门和单位应当根据本地大雾、霾的发生情况，加强对机场、港口、高速公路、航道、铁路、渔场等重要场所和交通要道的大雾、霾的监测设施建设，
根据实际情况办理
-/
def check_161f3c56700e_21 : Rule := ⟨"县级以上人民政府、有关部门和单位", .circumstance, "根据本地大雾、霾的发生情况", "加强对机场、港口、高速公路、航道、铁路、渔场等重要场所和交通要道的大雾、霾的监测设施建设"⟩
theorem rule_161f3c56700e_21 (e : Evidence) :
    review check_161f3c56700e_21 e = .missing ↔ gap check_161f3c56700e_21 e :=
  gap_iff check_161f3c56700e_21 e
example : tests check_161f3c56700e_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第二十三条（节选）　各级人民政府、有关部门和单位应当根据本地气象灾害发生情况，加强农村地区气象灾害预防、监测、信息传播等基础设施建设，
根据实际情况办理
-/
def check_161f3c56700e_23 : Rule := ⟨"各级人民政府、有关部门和单位", .circumstance, "根据本地气象灾害发生情况", "加强农村地区气象灾害预防、监测、信息传播等基础设施建设"⟩
theorem rule_161f3c56700e_23 (e : Evidence) :
    review check_161f3c56700e_23 e = .missing ↔ gap check_161f3c56700e_23 e :=
  gap_iff check_161f3c56700e_23 e
example : tests check_161f3c56700e_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十八条（节选）　国民经济和社会发展规划、城市总体规划、镇总体规划的编制，工业园区、经济开发区的设立、扩展以及重大建设项目等布局，应当根据当地水资源条件和防洪要求，进行科学论证，
依明示要求办理
-/
def check_a0bbe7789089_18 : Rule := ⟨"国民经济和社会发展规划、城市总体规划、镇总体规划的编制，工业园区、经济开发区的设立、扩展以及重大建设项目等布局，", .instruction, "根据当地水资源条件和防洪要求", "进行科学论证"⟩
theorem rule_a0bbe7789089_18 (e : Evidence) :
    review check_a0bbe7789089_18 e = .missing ↔ gap check_a0bbe7789089_18 e :=
  gap_iff check_a0bbe7789089_18 e
example : tests check_a0bbe7789089_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府应当根据河道采砂监督管理任务的需要，组织水利、交通运输、公安、农业农村等主管部门和乡镇人民政府组成现场监督管理队伍，
根据实际情况办理
-/
def check_7414f8ad09ff_27 : Rule := ⟨"设区的市、县（市、区）人民政府", .circumstance, "根据河道采砂监督管理任务的需要", "组织水利、交通运输、公安、农业农村等主管部门和乡镇人民政府组成现场监督管理队伍"⟩
theorem rule_7414f8ad09ff_27 (e : Evidence) :
    review check_7414f8ad09ff_27 e = .missing ↔ gap check_7414f8ad09ff_27 e :=
  gap_iff check_7414f8ad09ff_27 e
example : tests check_7414f8ad09ff_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第六条（节选）　县级以上人民政府发展改革、财政、工业和信息化、生态环境、农业农村、林业、自然资源、住房和城乡建设、交通运输、文化和旅游、商务等部门，应当按照各自职责，承担湖泊保护的有关工作。
依明示要求办理
-/
def check_9fd83f97aa05_6 : Rule := ⟨"县级以上人民政府发展改革、财政、工业和信息化、生态环境、农业农村、林业、自然资源、住房和城乡建设、交通运输、文化和旅游、商务等部门，", .instruction, "按照各自职责", "承担湖泊保护的有关工作"⟩
theorem rule_9fd83f97aa05_6 (e : Evidence) :
    review check_9fd83f97aa05_6 e = .missing ↔ gap check_9fd83f97aa05_6 e :=
  gap_iff check_9fd83f97aa05_6 e
example : tests check_9fd83f97aa05_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当根据国家禁捕退捕的有关规定，做好退捕渔民的补偿、转产和社会保障工作，
依明示要求办理
-/
def check_9fd83f97aa05_29 : Rule := ⟨"县级以上人民政府及其有关部门", .instruction, "根据国家禁捕退捕的有关规定", "做好退捕渔民的补偿、转产和社会保障工作"⟩
theorem rule_9fd83f97aa05_29 (e : Evidence) :
    review check_9fd83f97aa05_29 e = .missing ↔ gap check_9fd83f97aa05_29 e :=
  gap_iff check_9fd83f97aa05_29 e
example : tests check_9fd83f97aa05_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四十四条（节选）　省人民政府林业主管部门和鄱阳湖湿地区域人民政府，应当依照国家和省有关规定，加强湿地保护工作的国际交流与合作，
依明示要求办理
-/
def check_017f367cf7cb_44 : Rule := ⟨"省人民政府林业主管部门和鄱阳湖湿地区域人民政府，", .instruction, "依照国家和省有关规定", "加强湿地保护工作的国际交流与合作"⟩
theorem rule_017f367cf7cb_44 (e : Evidence) :
    review check_017f367cf7cb_44 e = .missing ↔ gap check_017f367cf7cb_44 e :=
  gap_iff check_017f367cf7cb_44 e
example : tests check_017f367cf7cb_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第二十三条（节选）　市、县（区）人民政府应当根据批准的江河、湖泊的流域水污染防治规划和全省地下水污染防治规划，组织制定本行政区域的水污染防治规划和地下水污染防治规划，
依明示要求办理
-/
def check_d9d8aef24565_23 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据批准的江河、湖泊的流域水污染防治规划和全省地下水污染防治规划", "组织制定本行政区域的水污染防治规划和地下水污染防治规划"⟩
theorem rule_d9d8aef24565_23 (e : Evidence) :
    review check_d9d8aef24565_23 e = .missing ↔ gap check_d9d8aef24565_23 e :=
  gap_iff check_d9d8aef24565_23 e
example : tests check_d9d8aef24565_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第十三条（节选）　县（市、区）人民政府生活垃圾管理部门应当按照上级生活垃圾专项规划，采取听证会、论证会等形式听取意见，
依明示要求办理
-/
def check_65e1f07e5d9b_13 : Rule := ⟨"县（市、区）人民政府生活垃圾管理部门", .instruction, "按照上级生活垃圾专项规划", "采取听证会、论证会等形式听取意见"⟩
theorem rule_65e1f07e5d9b_13 (e : Evidence) :
    review check_65e1f07e5d9b_13 e = .missing ↔ gap check_65e1f07e5d9b_13 e :=
  gap_iff check_65e1f07e5d9b_13 e
example : tests check_65e1f07e5d9b_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第十八条（节选）　新（改、扩）建住宅小区、公共建筑、公共场所等建设项目，以及机场、码头、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，应当按照城乡规划和国家有关环境卫生的规定，配套建设生活垃圾分类投放、收集设施，
依明示要求办理
-/
def check_65e1f07e5d9b_18 : Rule := ⟨"新（改、扩）建住宅小区、公共建筑、公共场所等建设项目，以及机场、码头、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，", .instruction, "按照城乡规划和国家有关环境卫生的规定", "配套建设生活垃圾分类投放、收集设施"⟩
theorem rule_65e1f07e5d9b_18 (e : Evidence) :
    review check_65e1f07e5d9b_18 e = .missing ↔ gap check_65e1f07e5d9b_18 e :=
  gap_iff check_65e1f07e5d9b_18 e
example : tests check_65e1f07e5d9b_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四十八条（节选）　设区的市、县（市、区）人民政府生活垃圾管理部门应当按照属地管理的原则，建立生活垃圾网格化管理制度。
依明示要求办理
-/
def check_65e1f07e5d9b_48 : Rule := ⟨"设区的市、县（市、区）人民政府生活垃圾管理部门", .instruction, "按照属地管理的原则", "建立生活垃圾网格化管理制度"⟩
theorem rule_65e1f07e5d9b_48 (e : Evidence) :
    review check_65e1f07e5d9b_48 e = .missing ↔ gap check_65e1f07e5d9b_48 e :=
  gap_iff check_65e1f07e5d9b_48 e
example : tests check_65e1f07e5d9b_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当按照国家和省有关规定，公布社会保障卡一卡通应用服务事项的申请条件、基本流程、办理时限等。
依明示要求办理
-/
def check_d885dd701812_14 : Rule := ⟨"市、县（区）人民政府及其有关部门", .instruction, "按照国家和省有关规定", "公布社会保障卡一卡通应用服务事项的申请条件、基本流程、办理时限等"⟩
theorem rule_d885dd701812_14 (e : Evidence) :
    review check_d885dd701812_14 e = .missing ↔ gap check_d885dd701812_14 e :=
  gap_iff check_d885dd701812_14 e
example : tests check_d885dd701812_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十三条（节选）　自然资源、生态环境、卫生健康、应急管理、气象等部门和单位，应当按照各自的职责，做好节约资源、保护环境、医疗保健、优生优育和防灾减灾等方面的科普工作。
依明示要求办理
-/
def check_3e9b7ef3c1a1_23 : Rule := ⟨"自然资源、生态环境、卫生健康、应急管理、气象等部门和单位，", .instruction, "按照各自的职责", "做好节约资源、保护环境、医疗保健、优生优育和防灾减灾等方面的科普工作"⟩
theorem rule_3e9b7ef3c1a1_23 (e : Evidence) :
    review check_3e9b7ef3c1a1_23 e = .missing ↔ gap check_3e9b7ef3c1a1_23 e :=
  gap_iff check_3e9b7ef3c1a1_23 e
example : tests check_3e9b7ef3c1a1_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第十九条（节选）　必须根据档案法律、法规的有关规定，建立健全统计资料档案管理制度，
依明示要求办理
-/
def check_a56f8a6a5c0d_19 : Rule := ⟨"", .instruction, "根据档案法律、法规的有关规定", "建立健全统计资料档案管理制度"⟩
theorem rule_a56f8a6a5c0d_19 (e : Evidence) :
    review check_a56f8a6a5c0d_19 e = .missing ↔ gap check_a56f8a6a5c0d_19 e :=
  gap_iff check_a56f8a6a5c0d_19 e
example : tests check_a56f8a6a5c0d_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第二十七条（节选）　省资源综合利用主管部门应当根据国家规定，制定和公布实行资源综合利用工程与主体工程同时设计、同时施工、同时投产的项目目录。
依明示要求办理
-/
def check_2df9c29578e6_27 : Rule := ⟨"省资源综合利用主管部门", .instruction, "根据国家规定", "制定和公布实行资源综合利用工程与主体工程同时设计、同时施工、同时投产的项目目录"⟩
theorem rule_2df9c29578e6_27 (e : Evidence) :
    review check_2df9c29578e6_27 e = .missing ↔ gap check_2df9c29578e6_27 e :=
  gap_iff check_2df9c29578e6_27 e
example : tests check_2df9c29578e6_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第二十五条（节选）　市、县人民政府应当根据城市特点、社会公众出行需要，统筹发展出租汽车客运经营，
根据实际情况办理
-/
def check_27675f8628bd_25 : Rule := ⟨"市、县人民政府", .circumstance, "根据城市特点、社会公众出行需要", "统筹发展出租汽车客运经营"⟩
theorem rule_27675f8628bd_25 (e : Evidence) :
    review check_27675f8628bd_25 e = .missing ↔ gap check_27675f8628bd_25 e :=
  gap_iff check_27675f8628bd_25 e
example : tests check_27675f8628bd_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第五条（节选）　县级以上河长、湖长、林长应当按照河长制、湖长制和林长制的有关规定，督促有关部门履行总磷污染防治的工作职责，
依明示要求办理
-/
def check_cee3b18c0e6e_5 : Rule := ⟨"县级以上河长、湖长、林长", .instruction, "按照河长制、湖长制和林长制的有关规定", "督促有关部门履行总磷污染防治的工作职责"⟩
theorem rule_cee3b18c0e6e_5 (e : Evidence) :
    review check_cee3b18c0e6e_5 e = .missing ↔ gap check_cee3b18c0e6e_5 e :=
  gap_iff check_cee3b18c0e6e_5 e
example : tests check_cee3b18c0e6e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四十二条（节选）　地震灾害发生后，受灾群众需要过渡性安置的，灾区各级人民政府应当按照国家有关规定，合理设置过渡性安置点，
依明示要求办理
-/
def check_ee0c0e3e8790_42 : Rule := ⟨"地震灾害发生后，受灾群众需要过渡性安置的，灾区各级人民政府", .instruction, "按照国家有关规定", "合理设置过渡性安置点"⟩
theorem rule_ee0c0e3e8790_42 (e : Evidence) :
    review check_ee0c0e3e8790_42 e = .missing ↔ gap check_ee0c0e3e8790_42 e :=
  gap_iff check_ee0c0e3e8790_42 e
example : tests check_ee0c0e3e8790_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十六条（节选）　在鄱阳湖生态经济区内，各级人民政府应当根据当地农业资源和农业生态环境状况，制定生态农业发展规划，
根据实际情况办理
-/
def check_ec50cc93b5b7_46 : Rule := ⟨"在鄱阳湖生态经济区内，各级人民政府", .circumstance, "根据当地农业资源和农业生态环境状况", "制定生态农业发展规划"⟩
theorem rule_ec50cc93b5b7_46 (e : Evidence) :
    review check_ec50cc93b5b7_46 e = .missing ↔ gap check_ec50cc93b5b7_46 e :=
  gap_iff check_ec50cc93b5b7_46 e
example : tests check_ec50cc93b5b7_46 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
