import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十一条（节选）　各片区管委会应当依据自身职能以及所承担的省、各片区所在地省辖市人民政府下放管理权限，履行创新主体责任。
依明示要求办理
-/
def check_47349151b751_11 : Rule := ⟨"各片区管委会", .instruction, "依据自身职能以及所承担的省、各片区所在地省辖市人民政府下放管理权限", "履行创新主体责任"⟩
theorem rule_47349151b751_11 (e : Evidence) :
    review check_47349151b751_11 e = .missing ↔ gap check_47349151b751_11 e :=
  gap_iff check_47349151b751_11 e
example : tests check_47349151b751_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第三条（节选）　公民行使集会、游行、示威的权利，各级人民政府应当依照《集会游行示威法》和本办法规定，予以保障。
依明示要求办理
-/
def check_8fdd60fcc0de_3 : Rule := ⟨"公民行使集会、游行、示威的权利，各级人民政府", .instruction, "依照《集会游行示威法》和本办法规定", "予以保障"⟩
theorem rule_8fdd60fcc0de_3 (e : Evidence) :
    review check_8fdd60fcc0de_3 e = .missing ↔ gap check_8fdd60fcc0de_3 e :=
  gap_iff check_8fdd60fcc0de_3 e
example : tests check_8fdd60fcc0de_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第十条（节选）　新乡市人民政府应当根据国务院、省人民政府相关要求，统筹中原农谷政策落实、措施制定、资源整合、土地利用管理以及生态环境保护等工作。
依明示要求办理
-/
def check_1fe9cc259ca2_10 : Rule := ⟨"新乡市人民政府", .instruction, "根据国务院、省人民政府相关要求", "统筹中原农谷政策落实、措施制定、资源整合、土地利用管理以及生态环境保护等工作"⟩
theorem rule_1fe9cc259ca2_10 (e : Evidence) :
    review check_1fe9cc259ca2_10 e = .missing ↔ gap check_1fe9cc259ca2_10 e :=
  gap_iff check_1fe9cc259ca2_10 e
example : tests check_1fe9cc259ca2_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十一条（节选）　中原农谷管委会应当根据省人民政府的发展规划和新乡市人民政府的详细规划，组织编制实施方案，
依明示要求办理
-/
def check_1fe9cc259ca2_31 : Rule := ⟨"中原农谷管委会", .instruction, "根据省人民政府的发展规划和新乡市人民政府的详细规划", "组织编制实施方案"⟩
theorem rule_1fe9cc259ca2_31 (e : Evidence) :
    review check_1fe9cc259ca2_31 e = .missing ↔ gap check_1fe9cc259ca2_31 e :=
  gap_iff check_1fe9cc259ca2_31 e
example : tests check_1fe9cc259ca2_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第十条（节选）　县级以上人民政府发展改革、财政部门以及税务机关应当按照各自职责，及时向社会公布国家和本省促进中小微企业发展的行政事业性收费减免、税收优惠等政策，
依明示要求办理
-/
def check_5c94361fb9ef_10 : Rule := ⟨"县级以上人民政府发展改革、财政部门以及税务机关", .instruction, "按照各自职责", "及时向社会公布国家和本省促进中小微企业发展的行政事业性收费减免、税收优惠等政策"⟩
theorem rule_5c94361fb9ef_10 (e : Evidence) :
    review check_5c94361fb9ef_10 e = .missing ↔ gap check_5c94361fb9ef_10 e :=
  gap_iff check_5c94361fb9ef_10 e
example : tests check_5c94361fb9ef_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第十三条（节选）　省、设区的市机构编制部门应当根据经济社会发展和人民群众公益服务需求，统筹研究、合理规划一定时期内本地区事业单位机构编制总量。
根据实际情况办理
-/
def check_c5bf98457382_13 : Rule := ⟨"省、设区的市机构编制部门", .circumstance, "根据经济社会发展和人民群众公益服务需求", "统筹研究、合理规划一定时期内本地区事业单位机构编制总量"⟩
theorem rule_c5bf98457382_13 (e : Evidence) :
    review check_c5bf98457382_13 e = .missing ↔ gap check_c5bf98457382_13 e :=
  gap_iff check_c5bf98457382_13 e
example : tests check_c5bf98457382_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第十六条（节选）　县级以上组织、人力资源社会保障以及行业主管部门应当按照职责分工，健全人事管理配套政策，
依明示要求办理
-/
def check_c5bf98457382_16 : Rule := ⟨"县级以上组织、人力资源社会保障以及行业主管部门", .instruction, "按照职责分工", "健全人事管理配套政策"⟩
theorem rule_c5bf98457382_16 (e : Evidence) :
    review check_c5bf98457382_16 e = .missing ↔ gap check_c5bf98457382_16 e :=
  gap_iff check_c5bf98457382_16 e
example : tests check_c5bf98457382_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第十四条（节选）　国家机关、企业事业单位和其他社会组织应当根据本单位工作、生产特点，制订体育健身计划，
根据实际情况办理
-/
def check_4568346432a9_14 : Rule := ⟨"国家机关、企业事业单位和其他社会组织", .circumstance, "根据本单位工作、生产特点", "制订体育健身计划"⟩
theorem rule_4568346432a9_14 (e : Evidence) :
    review check_4568346432a9_14 e = .missing ↔ gap check_4568346432a9_14 e :=
  gap_iff check_4568346432a9_14 e
example : tests check_4568346432a9_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第十七条（节选）　供销合作社应当结合本地实际，开展农资供应、农业社会化服务、农产品流通、再生资源回收利用、日用消费品经营、电子商务等服务，
结合特定情况办理
-/
def check_c61d383ebe2d_17 : Rule := ⟨"供销合作社", .consider, "结合本地实际", "开展农资供应、农业社会化服务、农产品流通、再生资源回收利用、日用消费品经营、电子商务等服务"⟩
theorem rule_c61d383ebe2d_17 (e : Evidence) :
    review check_c61d383ebe2d_17 e = .missing ↔ gap check_c61d383ebe2d_17 e :=
  gap_iff check_c61d383ebe2d_17 e
example : tests check_c61d383ebe2d_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第三十一条（节选）　供销合作社联合社应当按照法律、法规和章程有关规定，建立财务管理、资产管理和内部审计等制度，
依明示要求办理
-/
def check_c61d383ebe2d_31 : Rule := ⟨"供销合作社联合社", .instruction, "按照法律、法规和章程有关规定", "建立财务管理、资产管理和内部审计等制度"⟩
theorem rule_c61d383ebe2d_31 (e : Evidence) :
    review check_c61d383ebe2d_31 e = .missing ↔ gap check_c61d383ebe2d_31 e :=
  gap_iff check_c61d383ebe2d_31 e
example : tests check_c61d383ebe2d_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第九条（节选）　有关部门和单位应当按照涉税信息交换目录的要求，提供相关涉税信息并对其进行校核、确认，
依明示要求办理
-/
def check_79443357d75e_9 : Rule := ⟨"有关部门和单位", .instruction, "按照涉税信息交换目录的要求", "提供相关涉税信息并对其进行校核、确认"⟩
theorem rule_79443357d75e_9 (e : Evidence) :
    review check_79443357d75e_9 e = .missing ↔ gap check_79443357d75e_9 e :=
  gap_iff check_79443357d75e_9 e
example : tests check_79443357d75e_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第十九条（节选）　供电、供水、供气等单位应当根据税务机关税收征收管理的需要，提供从事生产、经营的纳税人用电、用水和用气量等情况。
根据实际情况办理
-/
def check_79443357d75e_19 : Rule := ⟨"供电、供水、供气等单位", .circumstance, "根据税务机关税收征收管理的需要", "提供从事生产、经营的纳税人用电、用水和用气量等情况"⟩
theorem rule_79443357d75e_19 (e : Evidence) :
    review check_79443357d75e_19 e = .missing ↔ gap check_79443357d75e_19 e :=
  gap_iff check_79443357d75e_19 e
example : tests check_79443357d75e_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第七条（节选）　工会、共青团、妇联、残联、科协、文联、社科联等群团组织应当结合工作实际，发挥各自优势，
结合特定情况办理
-/
def check_b66457cdcfc8_7 : Rule := ⟨"工会、共青团、妇联、残联、科协、文联、社科联等群团组织", .consider, "结合工作实际", "发挥各自优势"⟩
theorem rule_b66457cdcfc8_7 (e : Evidence) :
    review check_b66457cdcfc8_7 e = .missing ↔ gap check_b66457cdcfc8_7 e :=
  gap_iff check_b66457cdcfc8_7 e
example : tests check_b66457cdcfc8_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十六条（节选）　省、设区的市人民政府应当按照节约集约利用的原则，保护和合理开发利用港口岸线资源。
依明示要求办理
-/
def check_35f68b6191dd_16 : Rule := ⟨"省、设区的市人民政府", .instruction, "按照节约集约利用的原则", "保护和合理开发利用港口岸线资源"⟩
theorem rule_35f68b6191dd_16 (e : Evidence) :
    review check_35f68b6191dd_16 e = .missing ↔ gap check_35f68b6191dd_16 e :=
  gap_iff check_35f68b6191dd_16 e
example : tests check_35f68b6191dd_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第五十二条（节选）　船舶应当按照国家有关规定，安装并正常使用船舶自动识别系统、智能监控系统。
依明示要求办理
-/
def check_35f68b6191dd_52 : Rule := ⟨"船舶", .instruction, "按照国家有关规定", "安装并正常使用船舶自动识别系统、智能监控系统"⟩
theorem rule_35f68b6191dd_52 (e : Evidence) :
    review check_35f68b6191dd_52 e = .missing ↔ gap check_35f68b6191dd_52 e :=
  gap_iff check_35f68b6191dd_52 e
example : tests check_35f68b6191dd_52 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第十八条（节选）　县级以上人民政府农业机械行政主管部门和质量技术监督、工商行政管理部门应当按照各自的职责，依法加强对农业机械的产品质量、维修质量和作业质量的监管，
依明示要求办理
-/
def check_479d8f8e07ee_18 : Rule := ⟨"县级以上人民政府农业机械行政主管部门和质量技术监督、工商行政管理部门", .instruction, "按照各自的职责", "依法加强对农业机械的产品质量、维修质量和作业质量的监管"⟩
theorem rule_479d8f8e07ee_18 (e : Evidence) :
    review check_479d8f8e07ee_18 e = .missing ↔ gap check_479d8f8e07ee_18 e :=
  gap_iff check_479d8f8e07ee_18 e
example : tests check_479d8f8e07ee_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第十八条（节选）　农村公路建设、设计、施工和监理单位应当按照职责，明确安全、质量管理责任，
依明示要求办理
-/
def check_9104310cc12f_18 : Rule := ⟨"农村公路建设、设计、施工和监理单位", .instruction, "按照职责", "明确安全、质量管理责任"⟩
theorem rule_9104310cc12f_18 (e : Evidence) :
    review check_9104310cc12f_18 e = .missing ↔ gap check_9104310cc12f_18 e :=
  gap_iff check_9104310cc12f_18 e
example : tests check_9104310cc12f_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第十三条（节选）　县级以上人民政府应当根据需要，制定政策措施，
根据实际情况办理
-/
def check_10eb2a81027e_13 : Rule := ⟨"县级以上人民政府", .circumstance, "根据需要", "制定政策措施"⟩
theorem rule_10eb2a81027e_13 (e : Evidence) :
    review check_10eb2a81027e_13 e = .missing ↔ gap check_10eb2a81027e_13 e :=
  gap_iff check_10eb2a81027e_13 e
example : tests check_10eb2a81027e_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第七条（节选）　发展和改革、财政、旅游、交通、环保、公安、消防等有关部门应当依据各自的职责，共同做好历史文化名城的保护工作。
依明示要求办理
-/
def check_053fc9e6f8cb_7 : Rule := ⟨"发展和改革、财政、旅游、交通、环保、公安、消防等有关部门", .instruction, "依据各自的职责", "共同做好历史文化名城的保护工作"⟩
theorem rule_053fc9e6f8cb_7 (e : Evidence) :
    review check_053fc9e6f8cb_7 e = .missing ↔ gap check_053fc9e6f8cb_7 e :=
  gap_iff check_053fc9e6f8cb_7 e
example : tests check_053fc9e6f8cb_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第三十二条（节选）　对司法鉴定中所涉及的各类鉴定资料、鉴定记录以及鉴定文书，司法鉴定机构应当按照有关规定，建立相关的鉴定档案。
依明示要求办理
-/
def check_d3a4547c00b5_32 : Rule := ⟨"对司法鉴定中所涉及的各类鉴定资料、鉴定记录以及鉴定文书，司法鉴定机构", .instruction, "按照有关规定", "建立相关的鉴定档案"⟩
theorem rule_d3a4547c00b5_32 (e : Evidence) :
    review check_d3a4547c00b5_32 e = .missing ↔ gap check_d3a4547c00b5_32 e :=
  gap_iff check_d3a4547c00b5_32 e
example : tests check_d3a4547c00b5_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第二十一条（节选）　尾矿库运营、管理单位应当按照规定，加强尾矿库的安全管理，
依明示要求办理
-/
def check_e299141fd178_21 : Rule := ⟨"尾矿库运营、管理单位", .instruction, "按照规定", "加强尾矿库的安全管理"⟩
theorem rule_e299141fd178_21 (e : Evidence) :
    review check_e299141fd178_21 e = .missing ↔ gap check_e299141fd178_21 e :=
  gap_iff check_e299141fd178_21 e
example : tests check_e299141fd178_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第三条（节选）　房地产开发经营应当按照社会效益、环境效益、经济效益相统一的原则，实行全面规划、合理布局、综合开发、配套建设。
依明示要求办理
-/
def check_05959a896a9e_3 : Rule := ⟨"房地产开发经营", .instruction, "按照社会效益、环境效益、经济效益相统一的原则", "实行全面规划、合理布局、综合开发、配套建设"⟩
theorem rule_05959a896a9e_3 (e : Evidence) :
    review check_05959a896a9e_3 e = .missing ↔ gap check_05959a896a9e_3 e :=
  gap_iff check_05959a896a9e_3 e
example : tests check_05959a896a9e_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第十三条（节选）　达到国家大气环境质量标准的设区的市、县（市、区）人民政府应当按照国家和本省要求，制定大气环境质量持续改善措施。
依明示要求办理
-/
def check_770015c23e98_13 : Rule := ⟨"达到国家大气环境质量标准的设区的市、县（市、区）人民政府", .instruction, "按照国家和本省要求", "制定大气环境质量持续改善措施"⟩
theorem rule_770015c23e98_13 (e : Evidence) :
    review check_770015c23e98_13 e = .missing ↔ gap check_770015c23e98_13 e :=
  gap_iff check_770015c23e98_13 e
example : tests check_770015c23e98_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三十七条（节选）　向大气排放持久性有机污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施运营单位，应当按照国家有关规定，采取有利于减少污染物排放的技术方法和工艺，
依明示要求办理
-/
def check_770015c23e98_37 : Rule := ⟨"向大气排放持久性有机污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施运营单位，", .instruction, "按照国家有关规定", "采取有利于减少污染物排放的技术方法和工艺"⟩
theorem rule_770015c23e98_37 (e : Evidence) :
    review check_770015c23e98_37 e = .missing ↔ gap check_770015c23e98_37 e :=
  gap_iff check_770015c23e98_37 e
example : tests check_770015c23e98_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五十六条（节选）　向大气排放汞、铅、铬、镉、类金属砷等污染物的企业事业单位和其他生产经营者，应当依照国家和本省相关标准要求，采取有效措施，
依明示要求办理
-/
def check_770015c23e98_56 : Rule := ⟨"向大气排放汞、铅、铬、镉、类金属砷等污染物的企业事业单位和其他生产经营者，", .instruction, "依照国家和本省相关标准要求", "采取有效措施"⟩
theorem rule_770015c23e98_56 (e : Evidence) :
    review check_770015c23e98_56 e = .missing ↔ gap check_770015c23e98_56 e :=
  gap_iff check_770015c23e98_56 e
example : tests check_770015c23e98_56 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五十八条（节选）　市场监督管理、住房城乡建设等主管部门应当根据各自职责，加强对建筑材料、装饰装修材料、家具等生产、销售、使用的监督管理，
依明示要求办理
-/
def check_770015c23e98_58 : Rule := ⟨"市场监督管理、住房城乡建设等主管部门", .instruction, "根据各自职责", "加强对建筑材料、装饰装修材料、家具等生产、销售、使用的监督管理"⟩
theorem rule_770015c23e98_58 (e : Evidence) :
    review check_770015c23e98_58 e = .missing ↔ gap check_770015c23e98_58 e :=
  gap_iff check_770015c23e98_58 e
example : tests check_770015c23e98_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第三十二条（节选）　安阳殷墟保护管理机构应当根据安阳殷墟保护的需要，确定开放区域和参观路线，
根据实际情况办理
-/
def check_76fb7f13717f_32 : Rule := ⟨"安阳殷墟保护管理机构", .circumstance, "根据安阳殷墟保护的需要", "确定开放区域和参观路线"⟩
theorem rule_76fb7f13717f_32 (e : Evidence) :
    review check_76fb7f13717f_32 e = .missing ↔ gap check_76fb7f13717f_32 e :=
  gap_iff check_76fb7f13717f_32 e
example : tests check_76fb7f13717f_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三十二条（节选）　宗教团体应当按照法律、法规和本宗教有关规定，加强对宗教教职人员的日常管理，
依明示要求办理
-/
def check_8ac7202f8442_32 : Rule := ⟨"宗教团体", .instruction, "按照法律、法规和本宗教有关规定", "加强对宗教教职人员的日常管理"⟩
theorem rule_8ac7202f8442_32 (e : Evidence) :
    review check_8ac7202f8442_32 e = .missing ↔ gap check_8ac7202f8442_32 e :=
  gap_iff check_8ac7202f8442_32 e
example : tests check_8ac7202f8442_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第三十一条（节选）　教育行政部门应当按照国家规定完善校长任职资格标准体系和校长持证上岗制度，加强对校长的培训，
依明示要求办理
-/
def check_4f5560a58513_31 : Rule := ⟨"教育行政部门", .instruction, "按照国家规定完善校长任职资格标准体系和校长持证上岗制度", "加强对校长的培训"⟩
theorem rule_4f5560a58513_31 (e : Evidence) :
    review check_4f5560a58513_31 e = .missing ↔ gap check_4f5560a58513_31 e :=
  gap_iff check_4f5560a58513_31 e
example : tests check_4f5560a58513_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第三十四条（节选）　招聘教师应当按照国家有关规定，遵循公开、平等、竞争的原则择优录用。
依明示要求办理
-/
def check_4f5560a58513_34 : Rule := ⟨"招聘教师", .instruction, "按照国家有关规定", "遵循公开、平等、竞争的原则择优录用"⟩
theorem rule_4f5560a58513_34 (e : Evidence) :
    review check_4f5560a58513_34 e = .missing ↔ gap check_4f5560a58513_34 e :=
  gap_iff check_4f5560a58513_34 e
example : tests check_4f5560a58513_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第十七条（节选）　县级以上人民政府乡镇企业行政管理部门和财政部门必须按照国家有关规定，加强对乡镇企业发展基金的管理和监督。
依明示要求办理
-/
def check_40d2b33f9872_17 : Rule := ⟨"县级以上人民政府乡镇企业行政管理部门和财政部门", .instruction, "按照国家有关规定", "加强对乡镇企业发展基金的管理和监督"⟩
theorem rule_40d2b33f9872_17 (e : Evidence) :
    review check_40d2b33f9872_17 e = .missing ↔ gap check_40d2b33f9872_17 e :=
  gap_iff check_40d2b33f9872_17 e
example : tests check_40d2b33f9872_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第十二条（节选）　城市新建民用建筑，应当按照国家、主管大军区和本省有关规定，修建战时可用于防空的地下室。
依明示要求办理
-/
def check_d12e171e09d9_12 : Rule := ⟨"城市新建民用建筑，", .instruction, "按照国家、主管大军区和本省有关规定", "修建战时可用于防空的地下室"⟩
theorem rule_d12e171e09d9_12 (e : Evidence) :
    review check_d12e171e09d9_12 e = .missing ↔ gap check_d12e171e09d9_12 e :=
  gap_iff check_d12e171e09d9_12 e
example : tests check_d12e171e09d9_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第二十四条（节选）　组织编制城市总体规划，应当根据城市发展的需要，编制城市地下空间开发利用规划。
根据实际情况办理
-/
def check_dfa23be1148e_24 : Rule := ⟨"组织编制城市总体规划，", .circumstance, "根据城市发展的需要", "编制城市地下空间开发利用规划"⟩
theorem rule_dfa23be1148e_24 (e : Evidence) :
    review check_dfa23be1148e_24 e = .missing ↔ gap check_dfa23be1148e_24 e :=
  gap_iff check_dfa23be1148e_24 e
example : tests check_dfa23be1148e_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三十二条（节选）　乡、村庄的建设和发展，应当按照规划要求，坚持集约用地，
依明示要求办理
-/
def check_dfa23be1148e_32 : Rule := ⟨"乡、村庄的建设和发展，", .instruction, "按照规划要求", "坚持集约用地"⟩
theorem rule_dfa23be1148e_32 (e : Evidence) :
    review check_dfa23be1148e_32 e = .missing ↔ gap check_dfa23be1148e_32 e :=
  gap_iff check_dfa23be1148e_32 e
example : tests check_dfa23be1148e_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织应当根据实际情况和归侨、侨眷的特点，给予适当照顾。
根据实际情况办理
-/
def check_89606e9ec8ea_6 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织", .circumstance, "根据实际情况和归侨、侨眷的特点", "给予适当照顾"⟩
theorem rule_89606e9ec8ea_6 (e : Evidence) :
    review check_89606e9ec8ea_6 e = .missing ↔ gap check_89606e9ec8ea_6 e :=
  gap_iff check_89606e9ec8ea_6 e
example : tests check_89606e9ec8ea_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门、学校和其他教育机构应当依照国家有关规定，保证中小学教师和职业学校教师享受教龄津贴、班主任津贴和其他津贴。
依明示要求办理
-/
def check_4b1068a9293d_21 : Rule := ⟨"县级以上人民政府及其有关部门、学校和其他教育机构", .instruction, "依照国家有关规定", "保证中小学教师和职业学校教师享受教龄津贴、班主任津贴和其他津贴"⟩
theorem rule_4b1068a9293d_21 (e : Evidence) :
    review check_4b1068a9293d_21 e = .missing ↔ gap check_4b1068a9293d_21 e :=
  gap_iff check_4b1068a9293d_21 e
example : tests check_4b1068a9293d_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当根据山区、丘陵区、平原区的实际情况，确定本行政区域内的森林覆盖率目标。
根据实际情况办理
-/
def check_e22dfacb51db_27 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据山区、丘陵区、平原区的实际情况", "确定本行政区域内的森林覆盖率目标"⟩
theorem rule_e22dfacb51db_27 (e : Evidence) :
    review check_e22dfacb51db_27 e = .missing ↔ gap check_e22dfacb51db_27 e :=
  gap_iff check_e22dfacb51db_27 e
example : tests check_e22dfacb51db_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第四十四条（节选）　在不影响防洪安全和生态保护的前提下，黄河滩区沿线县级以上人民政府应当依据国土空间总体规划和村庄规划，加强滩区居民生产生活必需的道路、供水、排水、用电等公共基础设施建设，
依明示要求办理
-/
def check_4cc19201a494_44 : Rule := ⟨"在不影响防洪安全和生态保护的前提下，黄河滩区沿线县级以上人民政府", .instruction, "依据国土空间总体规划和村庄规划", "加强滩区居民生产生活必需的道路、供水、排水、用电等公共基础设施建设"⟩
theorem rule_4cc19201a494_44 (e : Evidence) :
    review check_4cc19201a494_44 e = .missing ↔ gap check_4cc19201a494_44 e :=
  gap_iff check_4cc19201a494_44 e
example : tests check_4cc19201a494_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第五十四条（节选）　黄河流域和黄河其他供水区设区的市人民政府水行政主管部门应当按照总量控制、优化配置、合理利用、服从调度的要求，组织制定本行政区域黄河水量分配方案，
依明示要求办理
-/
def check_4cc19201a494_54 : Rule := ⟨"黄河流域和黄河其他供水区设区的市人民政府水行政主管部门", .instruction, "按照总量控制、优化配置、合理利用、服从调度的要求", "组织制定本行政区域黄河水量分配方案"⟩
theorem rule_4cc19201a494_54 (e : Evidence) :
    review check_4cc19201a494_54 e = .missing ↔ gap check_4cc19201a494_54 e :=
  gap_iff check_4cc19201a494_54 e
example : tests check_4cc19201a494_54 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第八十九条（节选）　省、黄河流域设区的市人民政府应当按照国家有关规定，组织、协调下级人民政府建立健全财政纵向补偿和流域地区间横向补偿机制，
依明示要求办理
-/
def check_4cc19201a494_89 : Rule := ⟨"省、黄河流域设区的市人民政府", .instruction, "按照国家有关规定", "组织、协调下级人民政府建立健全财政纵向补偿和流域地区间横向补偿机制"⟩
theorem rule_4cc19201a494_89 (e : Evidence) :
    review check_4cc19201a494_89 e = .missing ↔ gap check_4cc19201a494_89 e :=
  gap_iff check_4cc19201a494_89 e
example : tests check_4cc19201a494_89 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第二十六条（节选）　各级人民政府对进入本地兴办企业和从事其他合法经营活动的外地少数民族人员，应当根据情况提供便利条件，予以支持；
根据实际情况办理
-/
def check_07f843d22685_26 : Rule := ⟨"各级人民政府对进入本地兴办企业和从事其他合法经营活动的外地少数民族人员，", .circumstance, "根据情况提供便利条件", "予以支持"⟩
theorem rule_07f843d22685_26 (e : Evidence) :
    review check_07f843d22685_26 e = .missing ↔ gap check_07f843d22685_26 e :=
  gap_iff check_07f843d22685_26 e
example : tests check_07f843d22685_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第七条（节选）　无线电管理、国家安全、公安、工商、财政、物价、教育、文化等部门应当按照职责分工，做好广播电视活动的管理。
依明示要求办理
-/
def check_ea0cb3dc4372_7 : Rule := ⟨"无线电管理、国家安全、公安、工商、财政、物价、教育、文化等部门", .instruction, "按照职责分工", "做好广播电视活动的管理"⟩
theorem rule_ea0cb3dc4372_7 (e : Evidence) :
    review check_ea0cb3dc4372_7 e = .missing ↔ gap check_ea0cb3dc4372_7 e :=
  gap_iff check_ea0cb3dc4372_7 e
example : tests check_ea0cb3dc4372_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十七条（节选）　征兵政治考核应当按照征兵政治考核的规定，核实核查相关情况，
依明示要求办理
-/
def check_84b20201eed3_27 : Rule := ⟨"征兵政治考核", .instruction, "按照征兵政治考核的规定", "核实核查相关情况"⟩
theorem rule_84b20201eed3_27 (e : Evidence) :
    review check_84b20201eed3_27 e = .missing ↔ gap check_84b20201eed3_27 e :=
  gap_iff check_84b20201eed3_27 e
example : tests check_84b20201eed3_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三十三条（节选）　国家机关、事业单位、人民团体、国有和国有控股企业等应当按照国家和省有关规定，履行行业扶贫、社会扶贫职责。
依明示要求办理
-/
def check_67d22869f36d_33 : Rule := ⟨"国家机关、事业单位、人民团体、国有和国有控股企业等", .instruction, "按照国家和省有关规定", "履行行业扶贫、社会扶贫职责"⟩
theorem rule_67d22869f36d_33 (e : Evidence) :
    review check_67d22869f36d_33 e = .missing ↔ gap check_67d22869f36d_33 e :=
  gap_iff check_67d22869f36d_33 e
example : tests check_67d22869f36d_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第四十一条（节选）　县级人民政府扶贫开发行政主管部门会同各相关部门，应当依照国家和省有关规定，建立完善符合实际的精准扶贫项目库，
依明示要求办理
-/
def check_67d22869f36d_41 : Rule := ⟨"县级人民政府扶贫开发行政主管部门会同各相关部门，", .instruction, "依照国家和省有关规定", "建立完善符合实际的精准扶贫项目库"⟩
theorem rule_67d22869f36d_41 (e : Evidence) :
    review check_67d22869f36d_41 e = .missing ↔ gap check_67d22869f36d_41 e :=
  gap_iff check_67d22869f36d_41 e
example : tests check_67d22869f36d_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第四十四条（节选）　网信、公安、教育、文化和旅游、新闻出版、广播电视、电影、市场监管等部门应当按照各自职责，加强对图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等文化产品的监督管理，
依明示要求办理
-/
def check_fdb00678f43a_44 : Rule := ⟨"网信、公安、教育、文化和旅游、新闻出版、广播电视、电影、市场监管等部门", .instruction, "按照各自职责", "加强对图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等文化产品的监督管理"⟩
theorem rule_fdb00678f43a_44 (e : Evidence) :
    review check_fdb00678f43a_44 e = .missing ↔ gap check_fdb00678f43a_44 e :=
  gap_iff check_fdb00678f43a_44 e
example : tests check_fdb00678f43a_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第十九条（节选）　各级机关应当按照一般公务用车平台化、信息化、标识化的管理要求，建立健全使用管理制度。
依明示要求办理
-/
def check_adac27b83a11_19 : Rule := ⟨"各级机关", .instruction, "按照一般公务用车平台化、信息化、标识化的管理要求", "建立健全使用管理制度"⟩
theorem rule_adac27b83a11_19 (e : Evidence) :
    review check_adac27b83a11_19 e = .missing ↔ gap check_adac27b83a11_19 e :=
  gap_iff check_adac27b83a11_19 e
example : tests check_adac27b83a11_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第二十一条（节选）　各级机关应当根据国家和本省有关规定，做好本机关的公务接待工作。
依明示要求办理
-/
def check_adac27b83a11_21 : Rule := ⟨"各级机关", .instruction, "根据国家和本省有关规定", "做好本机关的公务接待工作"⟩
theorem rule_adac27b83a11_21 (e : Evidence) :
    review check_adac27b83a11_21 e = .missing ↔ gap check_adac27b83a11_21 e :=
  gap_iff check_adac27b83a11_21 e
example : tests check_adac27b83a11_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三十七条（节选）　档案馆应当根据经济社会发展和工作需要，加强对档案的研究整理，
根据实际情况办理
-/
def check_072672fd3846_37 : Rule := ⟨"档案馆", .circumstance, "根据经济社会发展和工作需要", "加强对档案的研究整理"⟩
theorem rule_072672fd3846_37 (e : Evidence) :
    review check_072672fd3846_37 e = .missing ↔ gap check_072672fd3846_37 e :=
  gap_iff check_072672fd3846_37 e
example : tests check_072672fd3846_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第十五条（节选）　省辖市、县（市、区）林业主管部门应当依据全省森林防火规划，编制本行政区域的森林防火规划，
依明示要求办理
-/
def check_af5eaa2da33e_15 : Rule := ⟨"省辖市、县（市、区）林业主管部门", .instruction, "依据全省森林防火规划", "编制本行政区域的森林防火规划"⟩
theorem rule_af5eaa2da33e_15 (e : Evidence) :
    review check_af5eaa2da33e_15 e = .missing ↔ gap check_af5eaa2da33e_15 e :=
  gap_iff check_af5eaa2da33e_15 e
example : tests check_af5eaa2da33e_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第八条（节选）　县级以上气象主管机构及其所属的气象台站应当按照监测精密、预报精准、服务精细的要求，开展递进式气象预报预警服务，
依明示要求办理
-/
def check_f6cfb5b52b2d_8 : Rule := ⟨"县级以上气象主管机构及其所属的气象台站", .instruction, "按照监测精密、预报精准、服务精细的要求", "开展递进式气象预报预警服务"⟩
theorem rule_f6cfb5b52b2d_8 (e : Evidence) :
    review check_f6cfb5b52b2d_8 e = .missing ↔ gap check_f6cfb5b52b2d_8 e :=
  gap_iff check_f6cfb5b52b2d_8 e
example : tests check_f6cfb5b52b2d_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第十三条（节选）　有关设区的市、县级人民政府应当按照水生态环境保护规划确定的水生态环境质量改善目标的要求，编制限期达标规划，
依明示要求办理
-/
def check_59572cad7cb7_13 : Rule := ⟨"有关设区的市、县级人民政府", .instruction, "按照水生态环境保护规划确定的水生态环境质量改善目标的要求", "编制限期达标规划"⟩
theorem rule_59572cad7cb7_13 (e : Evidence) :
    review check_59572cad7cb7_13 e = .missing ↔ gap check_59572cad7cb7_13 e :=
  gap_iff check_59572cad7cb7_13 e
example : tests check_59572cad7cb7_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六十七条（节选）　依法实行排污许可管理的企业事业单位和其他生产经营者，应当按照排污许可证的要求和有关标准规范，依法开展自行监测，
依明示要求办理
-/
def check_59572cad7cb7_67 : Rule := ⟨"依法实行排污许可管理的企业事业单位和其他生产经营者，", .instruction, "按照排污许可证的要求和有关标准规范", "依法开展自行监测"⟩
theorem rule_59572cad7cb7_67 (e : Evidence) :
    review check_59572cad7cb7_67 e = .missing ↔ gap check_59572cad7cb7_67 e :=
  gap_iff check_59572cad7cb7_67 e
example : tests check_59572cad7cb7_67 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三十九条（节选）　县级以上人民政府测绘地理信息、网信、新闻出版、广播电视等有关部门和单位应当按照各自职责，加强对地图编制、出版、展示、登载等活动以及互联网地图服务的监督管理。
依明示要求办理
-/
def check_8d56befcd458_39 : Rule := ⟨"县级以上人民政府测绘地理信息、网信、新闻出版、广播电视等有关部门和单位", .instruction, "按照各自职责", "加强对地图编制、出版、展示、登载等活动以及互联网地图服务的监督管理"⟩
theorem rule_8d56befcd458_39 (e : Evidence) :
    review check_8d56befcd458_39 e = .missing ↔ gap check_8d56befcd458_39 e :=
  gap_iff check_8d56befcd458_39 e
example : tests check_8d56befcd458_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第十一条（节选）　县级以上人民政府及其相关部门应当根据国家有关规定以及燃气发展和燃气管网建设情况，制定瓶装液化石油气的替代措施，
根据实际情况办理
-/
def check_1132a22bf4fd_11 : Rule := ⟨"县级以上人民政府及其相关部门", .circumstance, "根据国家有关规定以及燃气发展和燃气管网建设情况", "制定瓶装液化石油气的替代措施"⟩
theorem rule_1132a22bf4fd_11 (e : Evidence) :
    review check_1132a22bf4fd_11 e = .missing ↔ gap check_1132a22bf4fd_11 e :=
  gap_iff check_1132a22bf4fd_11 e
example : tests check_1132a22bf4fd_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第十条（节选）　有关部门必须按照爱国卫生运动委员会部门职责分工，负责做好本部门承担的爱国卫生工作。
依明示要求办理
-/
def check_7c426a115fcb_10 : Rule := ⟨"有关部门", .instruction, "按照爱国卫生运动委员会部门职责分工", "负责做好本部门承担的爱国卫生工作"⟩
theorem rule_7c426a115fcb_10 (e : Evidence) :
    review check_7c426a115fcb_10 e = .missing ↔ gap check_7c426a115fcb_10 e :=
  gap_iff check_7c426a115fcb_10 e
example : tests check_7c426a115fcb_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二十六条（节选）　省盐业行政主管部门应当按照国家有关规定，建立健全食盐储备制度，
依明示要求办理
-/
def check_8dffd0848354_26 : Rule := ⟨"省盐业行政主管部门", .instruction, "按照国家有关规定", "建立健全食盐储备制度"⟩
theorem rule_8dffd0848354_26 (e : Evidence) :
    review check_8dffd0848354_26 e = .missing ↔ gap check_8dffd0848354_26 e :=
  gap_iff check_8dffd0848354_26 e
example : tests check_8dffd0848354_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十四条（节选）　文化、公安、工商行政管理、新闻出版、广播电视、通信等部门应当按照各自职责，加强对网吧、电子游戏厅等娱乐场所的监督管理，
依明示要求办理
-/
def check_e3c15382db1c_14 : Rule := ⟨"文化、公安、工商行政管理、新闻出版、广播电视、通信等部门", .instruction, "按照各自职责", "加强对网吧、电子游戏厅等娱乐场所的监督管理"⟩
theorem rule_e3c15382db1c_14 (e : Evidence) :
    review check_e3c15382db1c_14 e = .missing ↔ gap check_e3c15382db1c_14 e :=
  gap_iff check_e3c15382db1c_14 e
example : tests check_e3c15382db1c_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十五条（节选）　公安、民政、劳动和社会保障、教育、人口与计划生育等部门应当按照各自职责，加强对流动人口的服务、教育和管理，
依明示要求办理
-/
def check_e3c15382db1c_15 : Rule := ⟨"公安、民政、劳动和社会保障、教育、人口与计划生育等部门", .instruction, "按照各自职责", "加强对流动人口的服务、教育和管理"⟩
theorem rule_e3c15382db1c_15 (e : Evidence) :
    review check_e3c15382db1c_15 e = .missing ↔ gap check_e3c15382db1c_15 e :=
  gap_iff check_e3c15382db1c_15 e
example : tests check_e3c15382db1c_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十九条（节选）　保安、物业管理等服务机构应当依照法律、法规、规章的规定和合同的约定履行安全服务职责，维护单位和居民的合法权益，
依明示要求办理
-/
def check_e3c15382db1c_19 : Rule := ⟨"保安、物业管理等服务机构", .instruction, "依照法律、法规、规章的规定和合同的约定履行安全服务职责", "维护单位和居民的合法权益"⟩
theorem rule_e3c15382db1c_19 (e : Evidence) :
    review check_e3c15382db1c_19 e = .missing ↔ gap check_e3c15382db1c_19 e :=
  gap_iff check_e3c15382db1c_19 e
example : tests check_e3c15382db1c_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第五十五条（节选）　应急管理、自然资源、水行政、气象等部门和机构应当根据各自职责，完善灾害风险研判和快速响应制度，
依明示要求办理
-/
def check_414b8e932f98_55 : Rule := ⟨"应急管理、自然资源、水行政、气象等部门和机构", .instruction, "根据各自职责", "完善灾害风险研判和快速响应制度"⟩
theorem rule_414b8e932f98_55 (e : Evidence) :
    review check_414b8e932f98_55 e = .missing ↔ gap check_414b8e932f98_55 e :=
  gap_iff check_414b8e932f98_55 e
example : tests check_414b8e932f98_55 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第十条（节选）　工会、共青团、妇联、社科联等社会团体应当结合自身特点，发挥各自优势，
结合特定情况办理
-/
def check_0f80bf35f19a_10 : Rule := ⟨"工会、共青团、妇联、社科联等社会团体", .consider, "结合自身特点", "发挥各自优势"⟩
theorem rule_0f80bf35f19a_10 (e : Evidence) :
    review check_0f80bf35f19a_10 e = .missing ↔ gap check_0f80bf35f19a_10 e :=
  gap_iff check_0f80bf35f19a_10 e
example : tests check_0f80bf35f19a_10 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第十四条（节选）　核电站、水库大坝、特大桥梁、发射塔等重大建设工程应当按照国家有关规定，设置强震动监测设施。
依明示要求办理
-/
def check_8ce0bf711ffe_14 : Rule := ⟨"核电站、水库大坝、特大桥梁、发射塔等重大建设工程", .instruction, "按照国家有关规定", "设置强震动监测设施"⟩
theorem rule_8ce0bf711ffe_14 (e : Evidence) :
    review check_8ce0bf711ffe_14 e = .missing ↔ gap check_8ce0bf711ffe_14 e :=
  gap_iff check_8ce0bf711ffe_14 e
example : tests check_8ce0bf711ffe_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第四十三条（节选）　学校应当按照县级以上人民政府教育主管部门的规定，开展相关的非物质文化遗产知识教育。
依明示要求办理
-/
def check_29e69fa4323d_43 : Rule := ⟨"学校", .instruction, "按照县级以上人民政府教育主管部门的规定", "开展相关的非物质文化遗产知识教育"⟩
theorem rule_29e69fa4323d_43 (e : Evidence) :
    review check_29e69fa4323d_43 e = .missing ↔ gap check_29e69fa4323d_43 e :=
  gap_iff check_29e69fa4323d_43 e
example : tests check_29e69fa4323d_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第二十条（节选）　省人民政府应当结合工作需要，统筹利用现有基金支持革命老区山区县和条件相对落后的县（区）产业发展和转型升级，
结合特定情况办理
-/
def check_55b46a71c163_20 : Rule := ⟨"省人民政府", .consider, "结合工作需要", "统筹利用现有基金支持革命老区山区县和条件相对落后的县（区）产业发展和转型升级"⟩
theorem rule_55b46a71c163_20 (e : Evidence) :
    review check_55b46a71c163_20 e = .missing ↔ gap check_55b46a71c163_20 e :=
  gap_iff check_55b46a71c163_20 e
example : tests check_55b46a71c163_20 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第十二条（节选）　各级人民政府和各部门、各单位应当按照有关法律、法规和政策规定的要求，及时公开预算及相关信息，
依明示要求办理
-/
def check_cf2a0aa1c7dd_12 : Rule := ⟨"各级人民政府和各部门、各单位", .instruction, "按照有关法律、法规和政策规定的要求", "及时公开预算及相关信息"⟩
theorem rule_cf2a0aa1c7dd_12 (e : Evidence) :
    review check_cf2a0aa1c7dd_12 e = .missing ↔ gap check_cf2a0aa1c7dd_12 e :=
  gap_iff check_cf2a0aa1c7dd_12 e
example : tests check_cf2a0aa1c7dd_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第二十条（节选）　县（市、区）人民政府应当根据本地实际按照谁受益、谁管护的原则，建立政府监管、农村集体经济组织和新型农业经营主体、农户和专业管护人员等实施的管护体系，
依明示要求办理
-/
def check_5a858afb2679_20 : Rule := ⟨"县（市、区）人民政府", .instruction, "根据本地实际按照谁受益、谁管护的原则", "建立政府监管、农村集体经济组织和新型农业经营主体、农户和专业管护人员等实施的管护体系"⟩
theorem rule_5a858afb2679_20 (e : Evidence) :
    review check_5a858afb2679_20 e = .missing ↔ gap check_5a858afb2679_20 e :=
  gap_iff check_5a858afb2679_20 e
example : tests check_5a858afb2679_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第四十三条（节选）　省、设区的市人民政府以及相关单位应当按照适度超前的原则，遵循多式联运规则，
依明示要求办理
-/
def check_36a9e4726305_43 : Rule := ⟨"省、设区的市人民政府以及相关单位", .instruction, "按照适度超前的原则", "遵循多式联运规则"⟩
theorem rule_36a9e4726305_43 (e : Evidence) :
    review check_36a9e4726305_43 e = .missing ↔ gap check_36a9e4726305_43 e :=
  gap_iff check_36a9e4726305_43 e
example : tests check_36a9e4726305_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第四十六条（节选）　高速公路建设单位、高速公路经营者应当按照低碳转型发展要求，建设充换电、清洁能源等设施。
依明示要求办理
-/
def check_36a9e4726305_46 : Rule := ⟨"高速公路建设单位、高速公路经营者", .instruction, "按照低碳转型发展要求", "建设充换电、清洁能源等设施"⟩
theorem rule_36a9e4726305_46 (e : Evidence) :
    review check_36a9e4726305_46 e = .missing ↔ gap check_36a9e4726305_46 e :=
  gap_iff check_36a9e4726305_46 e
example : tests check_36a9e4726305_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十四条（节选）　挖、压、踏的土地，应当按照国家和省有关土地管理的法律、法规的规定，办理相关审批手续，
依明示要求办理
-/
def check_c05832e41427_14 : Rule := ⟨"挖、压、踏的土地，", .instruction, "按照国家和省有关土地管理的法律、法规的规定", "办理相关审批手续"⟩
theorem rule_c05832e41427_14 (e : Evidence) :
    review check_c05832e41427_14 e = .missing ↔ gap check_c05832e41427_14 e :=
  gap_iff check_c05832e41427_14 e
example : tests check_c05832e41427_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第三十七条（节选）　用水应当按照批准的用水计划，实行计量收费和超定额累进加价制度。
依明示要求办理
-/
def check_af5bc69ebd3e_37 : Rule := ⟨"用水", .instruction, "按照批准的用水计划", "实行计量收费和超定额累进加价制度"⟩
theorem rule_af5bc69ebd3e_37 (e : Evidence) :
    review check_af5bc69ebd3e_37 e = .missing ↔ gap check_af5bc69ebd3e_37 e :=
  gap_iff check_af5bc69ebd3e_37 e
example : tests check_af5bc69ebd3e_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第四十四条（节选）　各级防汛指挥机构应当按照国家统计部门批准的洪涝灾害统计报表的要求，核实和统计所管辖范围的洪涝灾情，
依明示要求办理
-/
def check_ae42efeacc0d_44 : Rule := ⟨"各级防汛指挥机构", .instruction, "按照国家统计部门批准的洪涝灾害统计报表的要求", "核实和统计所管辖范围的洪涝灾情"⟩
theorem rule_ae42efeacc0d_44 (e : Evidence) :
    review check_ae42efeacc0d_44 e = .missing ↔ gap check_ae42efeacc0d_44 e :=
  gap_iff check_ae42efeacc0d_44 e
example : tests check_ae42efeacc0d_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十九条（节选）　实验区应当根据经济社会发展需求，定期发布紧缺人才需求目录并适时调整，
根据实际情况办理
-/
def check_06a9b1e47c9b_49 : Rule := ⟨"实验区", .circumstance, "根据经济社会发展需求", "定期发布紧缺人才需求目录并适时调整"⟩
theorem rule_06a9b1e47c9b_49 (e : Evidence) :
    review check_06a9b1e47c9b_49 e = .missing ↔ gap check_06a9b1e47c9b_49 e :=
  gap_iff check_06a9b1e47c9b_49 e
example : tests check_06a9b1e47c9b_49 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十三条（节选）　自主创新示范区应当根据科技创新和产业发展需要，组织开展与其他国家和地区的交流合作，
根据实际情况办理
-/
def check_031ee4911312_33 : Rule := ⟨"自主创新示范区", .circumstance, "根据科技创新和产业发展需要", "组织开展与其他国家和地区的交流合作"⟩
theorem rule_031ee4911312_33 (e : Evidence) :
    review check_031ee4911312_33 e = .missing ↔ gap check_031ee4911312_33 e :=
  gap_iff check_031ee4911312_33 e
example : tests check_031ee4911312_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
