import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第四十一条（节选）　省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门应当根据工程特点，制定年度监督检查计划，对工程质量与安全生产开展监督检查。
适用语境与履行义务
-/
def check_27bf1934bd0d_41 : Rule :=
  ⟨"省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门", "省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门", "", "根据工程特点，制定年度监督检查计划，对工程质量与安全生产开展监督检查", .duty⟩
theorem rule_27bf1934bd0d_41 (e : Evidence) :
    review check_27bf1934bd0d_41 e = outcome check_27bf1934bd0d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_27bf1934bd0d_41.context = .yes ∧ e.party check_27bf1934bd0d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27bf1934bd0d_41.action = .yes ∧ qualification check_27bf1934bd0d_41 e = .yes :=
  review_iff check_27bf1934bd0d_41 e
example : tests check_27bf1934bd0d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十五条（节选）　场地或者设备的提供者不得纵容、庇护使用者生产、销售违反本条例第十九条规定的产品。
适用语境与禁止行为
-/
def check_4fa737f7272e_25 : Rule :=
  ⟨"场地或者设备的提供者", "场地或者设备的提供者", "", "纵容、庇护使用者生产、销售违反本条例第十九条规定的产品", .ban⟩
theorem rule_4fa737f7272e_25 (e : Evidence) :
    review check_4fa737f7272e_25 e = outcome check_4fa737f7272e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fa737f7272e_25.context = .yes ∧ e.party check_4fa737f7272e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fa737f7272e_25.action = .yes ∧ qualification check_4fa737f7272e_25 e = .yes :=
  review_iff check_4fa737f7272e_25 e
example : tests check_4fa737f7272e_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第三条（节选）　常委会组成人员应当高举中国特色社会主义伟大旗帜，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持人民代表大会制度，坚持党的领导、人民当家作主、依法治国有机统一，树牢“四个意识”，坚定“四个自信”，坚决做到“两个维护”。
适用语境与履行义务
-/
def check_5ba45952ac7b_3 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "高举中国特色社会主义伟大旗帜，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持人民代表大会制度，坚持党的领导、人民当家作主、依法治国有机统一，树牢“四个意识”，坚定“四个自信”，坚决做到“两个维护”", .duty⟩
theorem rule_5ba45952ac7b_3 (e : Evidence) :
    review check_5ba45952ac7b_3 e = outcome check_5ba45952ac7b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ba45952ac7b_3.context = .yes ∧ e.party check_5ba45952ac7b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ba45952ac7b_3.action = .yes ∧ qualification check_5ba45952ac7b_3 e = .yes :=
  review_iff check_5ba45952ac7b_3 e
example : tests check_5ba45952ac7b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第五条（节选）　乡镇人民政府应当协助做好本行政区域内的公路路政管理工作。
适用语境与履行义务
-/
def check_ce5dd1c93fb7_5 : Rule :=
  ⟨"乡镇人民政府", "乡镇人民政府", "", "协助做好本行政区域内的公路路政管理工作", .duty⟩
theorem rule_ce5dd1c93fb7_5 (e : Evidence) :
    review check_ce5dd1c93fb7_5 e = outcome check_ce5dd1c93fb7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5dd1c93fb7_5.context = .yes ∧ e.party check_ce5dd1c93fb7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5dd1c93fb7_5.action = .yes ∧ qualification check_ce5dd1c93fb7_5 e = .yes :=
  review_iff check_ce5dd1c93fb7_5 e
example : tests check_ce5dd1c93fb7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第三十条（节选）　各级人民政府投入的农业综合开发、扶贫开发、国土绿化、土地整理、中低产田（林）改造、农业机械化技术推广、农田水利建设、水土保持、农业产业化、公益林管护、速生丰产林基地等建设项目，可以委托和安排有条件的农民专业合作社实施。
适用语境与选择办理
-/
def check_b3e0c991adfe_30 : Rule :=
  ⟨"各级人民政府投入的农业综合开发、扶贫开发、国土绿化、土地整理、中低产田（林）改造、农业机械化技术推广、农田水利建设、水土保持、农业产业化、公益林管护、速生丰产林基地等建设项目", "各级人民政府投入的农业综合开发、扶贫开发、国土绿化、土地整理、中低产田（林）改造、农业机械化技术推广、农田水利建设、水土保持、农业产业化、公益林管护、速生丰产林基地等建设项目", "", "委托和安排有条件的农民专业合作社实施", .choice⟩
theorem rule_b3e0c991adfe_30 (e : Evidence) :
    review check_b3e0c991adfe_30 e = outcome check_b3e0c991adfe_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3e0c991adfe_30.context = .yes ∧ e.party check_b3e0c991adfe_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3e0c991adfe_30.action = .yes ∧ qualification check_b3e0c991adfe_30 e = .yes :=
  review_iff check_b3e0c991adfe_30 e
example : tests check_b3e0c991adfe_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第二十条（节选）　对两次以上或者严重违反劳动保障法律、法规、规章的用人单位和职业介绍机构，人力资源和社会保障主管部门可以将其违法行为向社会公告。
适用语境与选择办理
-/
def check_03cd4416a7de_20 : Rule :=
  ⟨"对两次以上或者严重违反劳动保障法律、法规、规章的用人单位和职业介绍机构", "人力资源和社会保障主管部门", "", "将其违法行为向社会公告", .choice⟩
theorem rule_03cd4416a7de_20 (e : Evidence) :
    review check_03cd4416a7de_20 e = outcome check_03cd4416a7de_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_03cd4416a7de_20.context = .yes ∧ e.party check_03cd4416a7de_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03cd4416a7de_20.action = .yes ∧ qualification check_03cd4416a7de_20 e = .yes :=
  review_iff check_03cd4416a7de_20 e
example : tests check_03cd4416a7de_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第三十五条（节选）　终止调解的，应当书面通知当事人并说明理由。
限定方式与履行义务
-/
def check_6bc161365c4e_35 : Rule :=
  ⟨"终止调解的", "终止调解的", "书面", "通知当事人并说明理由", .duty⟩
theorem rule_6bc161365c4e_35 (e : Evidence) :
    review check_6bc161365c4e_35 e = outcome check_6bc161365c4e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bc161365c4e_35.context = .yes ∧ e.party check_6bc161365c4e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bc161365c4e_35.action = .yes ∧ qualification check_6bc161365c4e_35 e = .yes :=
  review_iff check_6bc161365c4e_35 e
example : tests check_6bc161365c4e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第七条（节选）　鉴定人应当依法独立、客观、公正地进行鉴定。
适用语境与履行义务
-/
def check_f31bf9506cb9_7 : Rule :=
  ⟨"鉴定人", "鉴定人", "", "依法独立、客观、公正地进行鉴定", .duty⟩
theorem rule_f31bf9506cb9_7 (e : Evidence) :
    review check_f31bf9506cb9_7 e = outcome check_f31bf9506cb9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f31bf9506cb9_7.context = .yes ∧ e.party check_f31bf9506cb9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f31bf9506cb9_7.action = .yes ∧ qualification check_f31bf9506cb9_7 e = .yes :=
  review_iff check_f31bf9506cb9_7 e
example : tests check_f31bf9506cb9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十二条（节选）　选举单位或者选民有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_a29e12877af3_52 : Rule :=
  ⟨"选举单位或者选民", "选举单位或者选民", "", "罢免自己选出的代表", .right⟩
theorem rule_a29e12877af3_52 (e : Evidence) :
    review check_a29e12877af3_52 e = outcome check_a29e12877af3_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29e12877af3_52.context = .yes ∧ e.party check_a29e12877af3_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29e12877af3_52.action = .yes ∧ qualification check_a29e12877af3_52 e = .yes :=
  review_iff check_a29e12877af3_52 e
example : tests check_a29e12877af3_52 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十三条（节选）　在换届选举时未选满的地方各级人民代表大会代表名额，应当召开选民大会或者人民代表大会会议，进行差额选举。
适用语境与履行义务
-/
def check_a29e12877af3_63 : Rule :=
  ⟨"在换届选举时未选满的地方各级人民代表大会代表名额", "在换届选举时未选满的地方各级人民代表大会代表名额", "", "召开选民大会或者人民代表大会会议，进行差额选举", .duty⟩
theorem rule_a29e12877af3_63 (e : Evidence) :
    review check_a29e12877af3_63 e = outcome check_a29e12877af3_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29e12877af3_63.context = .yes ∧ e.party check_a29e12877af3_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29e12877af3_63.action = .yes ∧ qualification check_a29e12877af3_63 e = .yes :=
  review_iff check_a29e12877af3_63 e
example : tests check_a29e12877af3_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第十二条（节选）　编制和实施土地利用总体规划、矿产资源规划以及水利、交通、能源等重大建设工程项目规划，应当考虑地质灾害防治要求，落实防治措施，避免和减轻地质灾害造成的损失。
适用语境与履行义务
-/
def check_7ae6630cecfb_12 : Rule :=
  ⟨"编制和实施土地利用总体规划、矿产资源规划以及水利、交通、能源等重大建设工程项目规划", "编制和实施土地利用总体规划、矿产资源规划以及水利、交通、能源等重大建设工程项目规划", "", "考虑地质灾害防治要求，落实防治措施，避免和减轻地质灾害造成的损失", .duty⟩
theorem rule_7ae6630cecfb_12 (e : Evidence) :
    review check_7ae6630cecfb_12 e = outcome check_7ae6630cecfb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ae6630cecfb_12.context = .yes ∧ e.party check_7ae6630cecfb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ae6630cecfb_12.action = .yes ∧ qualification check_7ae6630cecfb_12 e = .yes :=
  review_iff check_7ae6630cecfb_12 e
example : tests check_7ae6630cecfb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，统筹发展和安全，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_3dc590c7f321_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，统筹发展和安全，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_3dc590c7f321_3 (e : Evidence) :
    review check_3dc590c7f321_3 e = outcome check_3dc590c7f321_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_3.context = .yes ∧ e.party check_3dc590c7f321_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_3.action = .yes ∧ qualification check_3dc590c7f321_3 e = .yes :=
  review_iff check_3dc590c7f321_3 e
example : tests check_3dc590c7f321_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第三十四条（节选）　县级以上人民政府有关部门不得将应由本部门履行的安全生产监督管理等工作职责推诿给其他部门。
适用语境与禁止行为
-/
def check_3dc590c7f321_34 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "将应由本部门履行的安全生产监督管理等工作职责推诿给其他部门", .ban⟩
theorem rule_3dc590c7f321_34 (e : Evidence) :
    review check_3dc590c7f321_34 e = outcome check_3dc590c7f321_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_34.context = .yes ∧ e.party check_3dc590c7f321_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_34.action = .yes ∧ qualification check_3dc590c7f321_34 e = .yes :=
  review_iff check_3dc590c7f321_34 e
example : tests check_3dc590c7f321_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第三十八条（节选）　负有安全生产监督管理职责的部门应当将处理情况及时反馈移送单位。
适用语境与履行义务
-/
def check_3dc590c7f321_38 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "将处理情况及时反馈移送单位", .duty⟩
theorem rule_3dc590c7f321_38 (e : Evidence) :
    review check_3dc590c7f321_38 e = outcome check_3dc590c7f321_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_38.context = .yes ∧ e.party check_3dc590c7f321_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_38.action = .yes ∧ qualification check_3dc590c7f321_38 e = .yes :=
  review_iff check_3dc590c7f321_38 e
example : tests check_3dc590c7f321_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第二条（节选）　在本省行政区域内的国家机关、社会团体、公司、企业、事业单位和其他组织(以下统称单位)办理会计事务，必须依照《会计法》和本办法。
适用语境与履行义务
-/
def check_306f0468118d_2 : Rule :=
  ⟨"在本省行政区域内的国家机关、社会团体、公司、企业、事业单位和其他组织(以下统称单位)办理会计事务", "在本省行政区域内的国家机关、社会团体、公司、企业、事业单位和其他组织(以下统称单位)办理会计事务", "", "依照《会计法》和本办法", .duty⟩
theorem rule_306f0468118d_2 (e : Evidence) :
    review check_306f0468118d_2 e = outcome check_306f0468118d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_306f0468118d_2.context = .yes ∧ e.party check_306f0468118d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_306f0468118d_2.action = .yes ∧ qualification check_306f0468118d_2 e = .yes :=
  review_iff check_306f0468118d_2 e
example : tests check_306f0468118d_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十条（节选）　经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。
适用语境与选择办理
-/
def check_edbfb52739d6_20 : Rule :=
  ⟨"经过五分之一以上代表提议", "经过五分之一以上代表提议", "", "临时召集本级人民代表大会会议", .choice⟩
theorem rule_edbfb52739d6_20 (e : Evidence) :
    review check_edbfb52739d6_20 e = outcome check_edbfb52739d6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_edbfb52739d6_20.context = .yes ∧ e.party check_edbfb52739d6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edbfb52739d6_20.action = .yes ∧ qualification check_edbfb52739d6_20 e = .yes :=
  review_iff check_edbfb52739d6_20 e
example : tests check_edbfb52739d6_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第五条（节选）　居民委员会每届任期五年，其成员可以连选连任。
适用语境与选择办理
-/
def check_cd1eb8dfc463_5 : Rule :=
  ⟨"居民委员会每届任期五年", "其成员", "", "连选连任", .choice⟩
theorem rule_cd1eb8dfc463_5 (e : Evidence) :
    review check_cd1eb8dfc463_5 e = outcome check_cd1eb8dfc463_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd1eb8dfc463_5.context = .yes ∧ e.party check_cd1eb8dfc463_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd1eb8dfc463_5.action = .yes ∧ qualification check_cd1eb8dfc463_5 e = .yes :=
  review_iff check_cd1eb8dfc463_5 e
example : tests check_cd1eb8dfc463_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十八条（节选）　居民委员会成员可以兼任工作委员会的成员。
适用语境与选择办理
-/
def check_cd1eb8dfc463_18 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任工作委员会的成员", .choice⟩
theorem rule_cd1eb8dfc463_18 (e : Evidence) :
    review check_cd1eb8dfc463_18 e = outcome check_cd1eb8dfc463_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd1eb8dfc463_18.context = .yes ∧ e.party check_cd1eb8dfc463_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd1eb8dfc463_18.action = .yes ∧ qualification check_cd1eb8dfc463_18 e = .yes :=
  review_iff check_cd1eb8dfc463_18 e
example : tests check_cd1eb8dfc463_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第十八条（节选）　受害妇女可以向有关单位和国家机关投诉。
适用语境与选择办理
-/
def check_59500a935225_18 : Rule :=
  ⟨"受害妇女", "受害妇女", "", "向有关单位和国家机关投诉", .choice⟩
theorem rule_59500a935225_18 (e : Evidence) :
    review check_59500a935225_18 e = outcome check_59500a935225_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_59500a935225_18.context = .yes ∧ e.party check_59500a935225_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59500a935225_18.action = .yes ∧ qualification check_59500a935225_18 e = .yes :=
  review_iff check_59500a935225_18 e
example : tests check_59500a935225_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第五条（节选）　村民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_a76189e16ff2_5 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_a76189e16ff2_5 (e : Evidence) :
    review check_a76189e16ff2_5 e = outcome check_a76189e16ff2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a76189e16ff2_5.context = .yes ∧ e.party check_a76189e16ff2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a76189e16ff2_5.action = .yes ∧ qualification check_a76189e16ff2_5 e = .yes :=
  review_iff check_a76189e16ff2_5 e
example : tests check_a76189e16ff2_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十一条（节选）　经过产前检查，医师发现或者怀疑孕妇有《中华人民共和国母婴保健法实施办法》第二十条情形之一的，应当及时对其进行产前诊断。
限定方式与履行义务
-/
def check_930992925cd6_11 : Rule :=
  ⟨"经过产前检查，医师发现或者怀疑孕妇有《中华人民共和国母婴保健法实施办法》第二十条情形之一的", "经过产前检查，医师发现或者怀疑孕妇有《中华人民共和国母婴保健法实施办法》第二十条情形之一的", "及时", "对其进行产前诊断", .duty⟩
theorem rule_930992925cd6_11 (e : Evidence) :
    review check_930992925cd6_11 e = outcome check_930992925cd6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_930992925cd6_11.context = .yes ∧ e.party check_930992925cd6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930992925cd6_11.action = .yes ∧ qualification check_930992925cd6_11 e = .yes :=
  review_iff check_930992925cd6_11 e
example : tests check_930992925cd6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二十四条（节选）　与鉴定有关的材料和鉴定结论原件必须存档。
适用语境与履行义务
-/
def check_930992925cd6_24 : Rule :=
  ⟨"与鉴定有关的材料和鉴定结论原件", "与鉴定有关的材料和鉴定结论原件", "", "存档", .duty⟩
theorem rule_930992925cd6_24 (e : Evidence) :
    review check_930992925cd6_24 e = outcome check_930992925cd6_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_930992925cd6_24.context = .yes ∧ e.party check_930992925cd6_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930992925cd6_24.action = .yes ∧ qualification check_930992925cd6_24 e = .yes :=
  review_iff check_930992925cd6_24 e
example : tests check_930992925cd6_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第十七条（节选）　在侵蚀沟的沟坡和沟岸、河流的两岸和湖泊、水库的周边，土地所有权人、使用权人或者有关管理单位应当根据当地自然条件营造植物保护带。
适用语境与履行义务
-/
def check_9635c3aa9001_17 : Rule :=
  ⟨"在侵蚀沟的沟坡和沟岸、河流的两岸和湖泊、水库的周边", "土地所有权人、使用权人或者有关管理单位", "", "根据当地自然条件营造植物保护带", .duty⟩
theorem rule_9635c3aa9001_17 (e : Evidence) :
    review check_9635c3aa9001_17 e = outcome check_9635c3aa9001_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9635c3aa9001_17.context = .yes ∧ e.party check_9635c3aa9001_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9635c3aa9001_17.action = .yes ∧ qualification check_9635c3aa9001_17 e = .yes :=
  review_iff check_9635c3aa9001_17 e
example : tests check_9635c3aa9001_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第十八条（节选）　水土保持设施的所有权人、使用权人或者有关管理单位应当加强对水土保持设施的管理与维护，落实管护责任，保障其功能正常发挥。
适用语境与履行义务
-/
def check_9635c3aa9001_18 : Rule :=
  ⟨"水土保持设施的所有权人、使用权人或者有关管理单位", "水土保持设施的所有权人、使用权人或者有关管理单位", "", "加强对水土保持设施的管理与维护，落实管护责任，保障其功能正常发挥", .duty⟩
theorem rule_9635c3aa9001_18 (e : Evidence) :
    review check_9635c3aa9001_18 e = outcome check_9635c3aa9001_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9635c3aa9001_18.context = .yes ∧ e.party check_9635c3aa9001_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9635c3aa9001_18.action = .yes ∧ qualification check_9635c3aa9001_18 e = .yes :=
  review_iff check_9635c3aa9001_18 e
example : tests check_9635c3aa9001_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第十六条（节选）　尚未登记的机动车，需要临时上道路行驶的，应当取得临时通行牌证。
适用语境与履行义务
-/
def check_618dfc6ecd17_16 : Rule :=
  ⟨"尚未登记的机动车，需要临时上道路行驶的", "尚未登记的机动车，需要临时上道路行驶的", "", "取得临时通行牌证", .duty⟩
theorem rule_618dfc6ecd17_16 (e : Evidence) :
    review check_618dfc6ecd17_16 e = outcome check_618dfc6ecd17_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_16.context = .yes ∧ e.party check_618dfc6ecd17_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_16.action = .yes ∧ qualification check_618dfc6ecd17_16 e = .yes :=
  review_iff check_618dfc6ecd17_16 e
example : tests check_618dfc6ecd17_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第二十条（节选）　机动车驾驶人应当保持行驶记录仪或者全球定位系统的正常运行。
适用语境与履行义务
-/
def check_618dfc6ecd17_20 : Rule :=
  ⟨"机动车驾驶人", "机动车驾驶人", "", "保持行驶记录仪或者全球定位系统的正常运行", .duty⟩
theorem rule_618dfc6ecd17_20 (e : Evidence) :
    review check_618dfc6ecd17_20 e = outcome check_618dfc6ecd17_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_20.context = .yes ∧ e.party check_618dfc6ecd17_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_20.action = .yes ∧ qualification check_618dfc6ecd17_20 e = .yes :=
  review_iff check_618dfc6ecd17_20 e
example : tests check_618dfc6ecd17_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第二十一条（节选）　电动自行车等非机动车应当实行登记管理。
适用语境与履行义务
-/
def check_618dfc6ecd17_21 : Rule :=
  ⟨"电动自行车等非机动车", "电动自行车等非机动车", "", "实行登记管理", .duty⟩
theorem rule_618dfc6ecd17_21 (e : Evidence) :
    review check_618dfc6ecd17_21 e = outcome check_618dfc6ecd17_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_21.context = .yes ∧ e.party check_618dfc6ecd17_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_21.action = .yes ∧ qualification check_618dfc6ecd17_21 e = .yes :=
  review_iff check_618dfc6ecd17_21 e
example : tests check_618dfc6ecd17_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第五十五条（节选）　高速公路经营管理单位应当做好抢通物资和专用抢通设备储备，及时抢通道路。
适用语境与履行义务
-/
def check_618dfc6ecd17_55 : Rule :=
  ⟨"高速公路经营管理单位", "高速公路经营管理单位", "", "做好抢通物资和专用抢通设备储备，及时抢通道路", .duty⟩
theorem rule_618dfc6ecd17_55 (e : Evidence) :
    review check_618dfc6ecd17_55 e = outcome check_618dfc6ecd17_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_55.context = .yes ∧ e.party check_618dfc6ecd17_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_55.action = .yes ∧ qualification check_618dfc6ecd17_55 e = .yes :=
  review_iff check_618dfc6ecd17_55 e
example : tests check_618dfc6ecd17_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十七条（节选）　取得特许猎捕证的单位和个人,必须按照特许猎捕证规定的种类、数量、地点、期限、工具和方法进行猎捕。
适用语境与履行义务
-/
def check_ef334dbfde52_17 : Rule :=
  ⟨"取得特许猎捕证的单位和个人,", "取得特许猎捕证的单位和个人,", "", "按照特许猎捕证规定的种类、数量、地点、期限、工具和方法进行猎捕", .duty⟩
theorem rule_ef334dbfde52_17 (e : Evidence) :
    review check_ef334dbfde52_17 e = outcome check_ef334dbfde52_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef334dbfde52_17.context = .yes ∧ e.party check_ef334dbfde52_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef334dbfde52_17.action = .yes ∧ qualification check_ef334dbfde52_17 e = .yes :=
  review_iff check_ef334dbfde52_17 e
example : tests check_ef334dbfde52_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第六条（节选）　父母或者其他监护人对未成年人家庭教育负有直接责任，依法享有教育未成年人的权利，承担教育未成年人的义务，其他家庭成员应当予以协助。
适用语境与履行义务
-/
def check_54b4d3be4eb1_6 : Rule :=
  ⟨"父母或者其他监护人对未成年人家庭教育负有直接责任，依法享有教育未成年人的权利，承担教育未成年人的义务", "其他家庭成员", "", "予以协助", .duty⟩
theorem rule_54b4d3be4eb1_6 (e : Evidence) :
    review check_54b4d3be4eb1_6 e = outcome check_54b4d3be4eb1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b4d3be4eb1_6.context = .yes ∧ e.party check_54b4d3be4eb1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b4d3be4eb1_6.action = .yes ∧ qualification check_54b4d3be4eb1_6 e = .yes :=
  review_iff check_54b4d3be4eb1_6 e
example : tests check_54b4d3be4eb1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第九条（节选）　少数民族人口一万人以上的设区的市、辖有民族乡或者少数民族人口五千人以上的县(市、区)，其人民代表大会常务委员会和人民政府组成人员的候选人或者人选中，应当有少数民族公民。
适用语境与履行义务
-/
def check_6cb481994a2c_9 : Rule :=
  ⟨"少数民族人口一万人以上的设区的市、辖有民族乡或者少数民族人口五千人以上的县(市、区)，其人民代表大会常务委员会和人民政府组成人员的候选人或者人选中", "少数民族人口一万人以上的设区的市、辖有民族乡或者少数民族人口五千人以上的县(市、区)，其人民代表大会常务委员会和人民政府组成人员的候选人或者人选中", "", "有少数民族公民", .duty⟩
theorem rule_6cb481994a2c_9 (e : Evidence) :
    review check_6cb481994a2c_9 e = outcome check_6cb481994a2c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cb481994a2c_9.context = .yes ∧ e.party check_6cb481994a2c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cb481994a2c_9.action = .yes ∧ qualification check_6cb481994a2c_9 e = .yes :=
  review_iff check_6cb481994a2c_9 e
example : tests check_6cb481994a2c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第十五条（节选）　教育、人力资源和社会保障主管部门应当为大中专院校毕业生提供就业指导、信息支持、创业培训等服务。
适用语境与履行义务
-/
def check_57e3d3b5b0ff_15 : Rule :=
  ⟨"教育、人力资源和社会保障主管部门", "教育、人力资源和社会保障主管部门", "", "为大中专院校毕业生提供就业指导、信息支持、创业培训等服务", .duty⟩
theorem rule_57e3d3b5b0ff_15 (e : Evidence) :
    review check_57e3d3b5b0ff_15 e = outcome check_57e3d3b5b0ff_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_57e3d3b5b0ff_15.context = .yes ∧ e.party check_57e3d3b5b0ff_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57e3d3b5b0ff_15.action = .yes ∧ qualification check_57e3d3b5b0ff_15 e = .yes :=
  review_iff check_57e3d3b5b0ff_15 e
example : tests check_57e3d3b5b0ff_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第七条（节选）　生产经营者对政府定价、政府指导价的商品和经营性服务价格的制定、调整有权提出建议。
适用语境与行使权利
-/
def check_c771d5297f5d_7 : Rule :=
  ⟨"生产经营者对政府定价、政府指导价的商品和经营性服务价格的制定、调整", "生产经营者对政府定价、政府指导价的商品和经营性服务价格的制定、调整", "", "提出建议", .right⟩
theorem rule_c771d5297f5d_7 (e : Evidence) :
    review check_c771d5297f5d_7 e = outcome check_c771d5297f5d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c771d5297f5d_7.context = .yes ∧ e.party check_c771d5297f5d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c771d5297f5d_7.action = .yes ∧ qualification check_c771d5297f5d_7 e = .yes :=
  review_iff check_c771d5297f5d_7 e
example : tests check_c771d5297f5d_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第十三条（节选）　综治中心应当加强标准化、实体化建设，根据工作需要配备必要的办公场所和人员，健全实体化运行工作机制，履行平安建设相关工作职责。
适用语境与履行义务
-/
def check_27be0a16f300_13 : Rule :=
  ⟨"综治中心", "综治中心", "", "加强标准化、实体化建设，根据工作需要配备必要的办公场所和人员，健全实体化运行工作机制，履行平安建设相关工作职责", .duty⟩
theorem rule_27be0a16f300_13 (e : Evidence) :
    review check_27be0a16f300_13 e = outcome check_27be0a16f300_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_27be0a16f300_13.context = .yes ∧ e.party check_27be0a16f300_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27be0a16f300_13.action = .yes ∧ qualification check_27be0a16f300_13 e = .yes :=
  review_iff check_27be0a16f300_13 e
example : tests check_27be0a16f300_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二十四条（节选）　政府非税收入应当通过国库单一账户、财政专户构成的政府非税收入账户体系收缴、核算、存储、分成、退付、支付、清算。
适用语境与履行义务
-/
def check_1034aad14dff_24 : Rule :=
  ⟨"政府非税收入", "政府非税收入", "", "通过国库单一账户、财政专户构成的政府非税收入账户体系收缴、核算、存储、分成、退付、支付、清算", .duty⟩
theorem rule_1034aad14dff_24 (e : Evidence) :
    review check_1034aad14dff_24 e = outcome check_1034aad14dff_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1034aad14dff_24.context = .yes ∧ e.party check_1034aad14dff_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1034aad14dff_24.action = .yes ∧ qualification check_1034aad14dff_24 e = .yes :=
  review_iff check_1034aad14dff_24 e
example : tests check_1034aad14dff_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十二条（节选）　旅游饭店为旅游者提供的客房、餐饮、洗衣、电话、付费电视及其他服务项目应当明码标价。
适用语境与履行义务
-/
def check_eaf6eb99cbef_22 : Rule :=
  ⟨"旅游饭店为旅游者提供的客房、餐饮、洗衣、电话、付费电视及其他服务项目", "旅游饭店为旅游者提供的客房、餐饮、洗衣、电话、付费电视及其他服务项目", "", "明码标价", .duty⟩
theorem rule_eaf6eb99cbef_22 (e : Evidence) :
    review check_eaf6eb99cbef_22 e = outcome check_eaf6eb99cbef_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_eaf6eb99cbef_22.context = .yes ∧ e.party check_eaf6eb99cbef_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eaf6eb99cbef_22.action = .yes ∧ qualification check_eaf6eb99cbef_22 e = .yes :=
  review_iff check_eaf6eb99cbef_22 e
example : tests check_eaf6eb99cbef_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第六十条（节选）　法律援助机构应当指派熟悉未成年人身心特点的律师、基层法律服务工作者、法律援助志愿者等法律援助人员为未成年人提供法律援助服务。
适用语境与履行义务
-/
def check_83579ad42747_60 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "指派熟悉未成年人身心特点的律师、基层法律服务工作者、法律援助志愿者等法律援助人员为未成年人提供法律援助服务", .duty⟩
theorem rule_83579ad42747_60 (e : Evidence) :
    review check_83579ad42747_60 e = outcome check_83579ad42747_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_83579ad42747_60.context = .yes ∧ e.party check_83579ad42747_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83579ad42747_60.action = .yes ∧ qualification check_83579ad42747_60 e = .yes :=
  review_iff check_83579ad42747_60 e
example : tests check_83579ad42747_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第六十二条（节选）　开展社会调查，应当依法保护相关未成年人的个人隐私。
限定方式与履行义务
-/
def check_83579ad42747_62 : Rule :=
  ⟨"开展社会调查", "开展社会调查", "依法", "保护相关未成年人的个人隐私", .duty⟩
theorem rule_83579ad42747_62 (e : Evidence) :
    review check_83579ad42747_62 e = outcome check_83579ad42747_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_83579ad42747_62.context = .yes ∧ e.party check_83579ad42747_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83579ad42747_62.action = .yes ∧ qualification check_83579ad42747_62 e = .yes :=
  review_iff check_83579ad42747_62 e
example : tests check_83579ad42747_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第十二条（节选）　（六）采伐后的林木应当及时运出伐区并清理现场。
限定方式与履行义务
-/
def check_bbfd0346473f_12 : Rule :=
  ⟨"（六）采伐后的林木", "（六）采伐后的林木", "及时", "运出伐区并清理现场", .duty⟩
theorem rule_bbfd0346473f_12 (e : Evidence) :
    review check_bbfd0346473f_12 e = outcome check_bbfd0346473f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbfd0346473f_12.context = .yes ∧ e.party check_bbfd0346473f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbfd0346473f_12.action = .yes ∧ qualification check_bbfd0346473f_12 e = .yes :=
  review_iff check_bbfd0346473f_12 e
example : tests check_bbfd0346473f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三十六条（节选）　省人民政府林业主管部门预留采伐限额不得超过年森林采伐限额的百分之十。
适用语境与禁止行为
-/
def check_793c1186639c_36 : Rule :=
  ⟨"省人民政府林业主管部门预留采伐限额", "省人民政府林业主管部门预留采伐限额", "", "超过年森林采伐限额的百分之十", .ban⟩
theorem rule_793c1186639c_36 (e : Evidence) :
    review check_793c1186639c_36 e = outcome check_793c1186639c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_793c1186639c_36.context = .yes ∧ e.party check_793c1186639c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_793c1186639c_36.action = .yes ∧ qualification check_793c1186639c_36 e = .yes :=
  review_iff check_793c1186639c_36 e
example : tests check_793c1186639c_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十三条（节选）　森林、林木使用权和林地使用权的转让期限不得超过原承包经营剩余期限。
适用语境与禁止行为
-/
def check_9b197cccc512_23 : Rule :=
  ⟨"森林、林木使用权和林地使用权的转让期限", "森林、林木使用权和林地使用权的转让期限", "", "超过原承包经营剩余期限", .ban⟩
theorem rule_9b197cccc512_23 (e : Evidence) :
    review check_9b197cccc512_23 e = outcome check_9b197cccc512_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b197cccc512_23.context = .yes ∧ e.party check_9b197cccc512_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b197cccc512_23.action = .yes ∧ qualification check_9b197cccc512_23 e = .yes :=
  review_iff check_9b197cccc512_23 e
example : tests check_9b197cccc512_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第十条（节选）　武夷山国家公园总体规划应当依据国土空间规划和国家公园设立标准编制，与武夷山世界文化和自然遗产保护管理规划相衔接，体现武夷山国家公园生态系统区域分布特点，明确武夷山国家公园保护管理目标任务、总体布局、保护管理体系、监测监管平台、科技支撑平台、教育体验平台、和谐社区建设和保障措施等内容。
适用语境与履行义务
-/
def check_48e7f3ed55fa_10 : Rule :=
  ⟨"武夷山国家公园总体规划", "武夷山国家公园总体规划", "", "依据国土空间规划和国家公园设立标准编制，与武夷山世界文化和自然遗产保护管理规划相衔接，体现武夷山国家公园生态系统区域分布特点，明确武夷山国家公园保护管理目标任务、总体布局、保护管理体系、监测监管平台、科技支撑平台、教育体验平台、和谐社区建设和保障措施等内容", .duty⟩
theorem rule_48e7f3ed55fa_10 (e : Evidence) :
    review check_48e7f3ed55fa_10 e = outcome check_48e7f3ed55fa_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e7f3ed55fa_10.context = .yes ∧ e.party check_48e7f3ed55fa_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e7f3ed55fa_10.action = .yes ∧ qualification check_48e7f3ed55fa_10 e = .yes :=
  review_iff check_48e7f3ed55fa_10 e
example : tests check_48e7f3ed55fa_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第十二条（节选）　良种场应当引进原种和经过审定的良种，繁育后备亲本或者子一代良种亲本，供应苗种场。
适用语境与履行义务
-/
def check_e4d6dc9cb056_12 : Rule :=
  ⟨"良种场", "良种场", "", "引进原种和经过审定的良种，繁育后备亲本或者子一代良种亲本，供应苗种场", .duty⟩
theorem rule_e4d6dc9cb056_12 (e : Evidence) :
    review check_e4d6dc9cb056_12 e = outcome check_e4d6dc9cb056_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4d6dc9cb056_12.context = .yes ∧ e.party check_e4d6dc9cb056_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4d6dc9cb056_12.action = .yes ∧ qualification check_e4d6dc9cb056_12 e = .yes :=
  review_iff check_e4d6dc9cb056_12 e
example : tests check_e4d6dc9cb056_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第十条（节选）　经标记的自动监测数据，可以作为排污许可、污水及生活垃圾处理费核算、环境统计、环境保护税费征收等生态环境监督管理的依据和认定案件事实的证据。
适用语境与选择办理
-/
def check_323badb83ed1_10 : Rule :=
  ⟨"经标记的自动监测数据", "经标记的自动监测数据", "", "作为排污许可、污水及生活垃圾处理费核算、环境统计、环境保护税费征收等生态环境监督管理的依据和认定案件事实的证据", .choice⟩
theorem rule_323badb83ed1_10 (e : Evidence) :
    review check_323badb83ed1_10 e = outcome check_323badb83ed1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_323badb83ed1_10.context = .yes ∧ e.party check_323badb83ed1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_323badb83ed1_10.action = .yes ∧ qualification check_323badb83ed1_10 e = .yes :=
  review_iff check_323badb83ed1_10 e
example : tests check_323badb83ed1_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十一条（节选）　其他天然水域可以休闲垂钓。
适用语境与选择办理
-/
def check_1aa3b7c3a431_31 : Rule :=
  ⟨"其他天然水域", "其他天然水域", "", "休闲垂钓", .choice⟩
theorem rule_1aa3b7c3a431_31 (e : Evidence) :
    review check_1aa3b7c3a431_31 e = outcome check_1aa3b7c3a431_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aa3b7c3a431_31.context = .yes ∧ e.party check_1aa3b7c3a431_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aa3b7c3a431_31.action = .yes ∧ qualification check_1aa3b7c3a431_31 e = .yes :=
  review_iff check_1aa3b7c3a431_31 e
example : tests check_1aa3b7c3a431_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第三十三条（节选）　在饮用水水源的湖泊进行水产养殖的，实行人放天养，禁止投饵养殖。
适用语境与禁止行为
-/
def check_9fd83f97aa05_33 : Rule :=
  ⟨"在饮用水水源的湖泊进行水产养殖的，实行人放天养", "在饮用水水源的湖泊进行水产养殖的，实行人放天养", "", "投饵养殖", .ban⟩
theorem rule_9fd83f97aa05_33 (e : Evidence) :
    review check_9fd83f97aa05_33 e = outcome check_9fd83f97aa05_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fd83f97aa05_33.context = .yes ∧ e.party check_9fd83f97aa05_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fd83f97aa05_33.action = .yes ∧ qualification check_9fd83f97aa05_33 e = .yes :=
  review_iff check_9fd83f97aa05_33 e
example : tests check_9fd83f97aa05_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第三十九条（节选）　电梯乘用人发现电梯运行异常的，应当立即告知电梯使用管理人或者其他相关人员。
适用语境与履行义务
-/
def check_b111b306bc3f_39 : Rule :=
  ⟨"电梯乘用人发现电梯运行异常的", "电梯乘用人发现电梯运行异常的", "", "立即告知电梯使用管理人或者其他相关人员", .duty⟩
theorem rule_b111b306bc3f_39 (e : Evidence) :
    review check_b111b306bc3f_39 e = outcome check_b111b306bc3f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b111b306bc3f_39.context = .yes ∧ e.party check_b111b306bc3f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b111b306bc3f_39.action = .yes ∧ qualification check_b111b306bc3f_39 e = .yes :=
  review_iff check_b111b306bc3f_39 e
example : tests check_b111b306bc3f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第五十七条（节选）　勘查、开采矿产资源应当保护矿山地质环境，避免和减轻矿山地质环境破坏，防治地质灾害和地质环境污染。
适用语境与履行义务
-/
def check_bf45389dc0e3_57 : Rule :=
  ⟨"勘查、开采矿产资源", "勘查、开采矿产资源", "", "保护矿山地质环境，避免和减轻矿山地质环境破坏，防治地质灾害和地质环境污染", .duty⟩
theorem rule_bf45389dc0e3_57 (e : Evidence) :
    review check_bf45389dc0e3_57 e = outcome check_bf45389dc0e3_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf45389dc0e3_57.context = .yes ∧ e.party check_bf45389dc0e3_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf45389dc0e3_57.action = .yes ∧ qualification check_bf45389dc0e3_57 e = .yes :=
  review_iff check_bf45389dc0e3_57 e
example : tests check_bf45389dc0e3_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第十七条（节选）　市、县道路运输管理机构应当按照有关标准对城市公共汽（电）车线路、站点进行统一命名，方便乘客出行及换乘。
适用语境与履行义务
-/
def check_27675f8628bd_17 : Rule :=
  ⟨"市、县道路运输管理机构", "市、县道路运输管理机构", "", "按照有关标准对城市公共汽（电）车线路、站点进行统一命名，方便乘客出行及换乘", .duty⟩
theorem rule_27675f8628bd_17 (e : Evidence) :
    review check_27675f8628bd_17 e = outcome check_27675f8628bd_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_27675f8628bd_17.context = .yes ∧ e.party check_27675f8628bd_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27675f8628bd_17.action = .yes ∧ qualification check_27675f8628bd_17 e = .yes :=
  review_iff check_27675f8628bd_17 e
example : tests check_27675f8628bd_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第五十九条（节选）　客运站经营者应当建立出站客运车辆检查制度。
适用语境与履行义务
-/
def check_27675f8628bd_59 : Rule :=
  ⟨"客运站经营者", "客运站经营者", "", "建立出站客运车辆检查制度", .duty⟩
theorem rule_27675f8628bd_59 (e : Evidence) :
    review check_27675f8628bd_59 e = outcome check_27675f8628bd_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_27675f8628bd_59.context = .yes ∧ e.party check_27675f8628bd_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27675f8628bd_59.action = .yes ∧ qualification check_27675f8628bd_59 e = .yes :=
  review_iff check_27675f8628bd_59 e
example : tests check_27675f8628bd_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第三条（节选）　生前未表示捐献意愿的自然人死亡后，可以由其具有完全民事行为能力的近亲属共同表示捐献意愿。
适用语境与选择办理
-/
def check_81daaf1c6ef2_3 : Rule :=
  ⟨"生前未表示捐献意愿的自然人死亡后", "生前未表示捐献意愿的自然人死亡后", "", "由其具有完全民事行为能力的近亲属共同表示捐献意愿", .choice⟩
theorem rule_81daaf1c6ef2_3 (e : Evidence) :
    review check_81daaf1c6ef2_3 e = outcome check_81daaf1c6ef2_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_81daaf1c6ef2_3.context = .yes ∧ e.party check_81daaf1c6ef2_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81daaf1c6ef2_3.action = .yes ∧ qualification check_81daaf1c6ef2_3 e = .yes :=
  review_iff check_81daaf1c6ef2_3 e
example : tests check_81daaf1c6ef2_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第十三条（节选）　职工一方或者企业工会可以请求上级工会派员指导和帮助开展平等协商。
适用语境与选择办理
-/
def check_a9f5c93d8fb4_13 : Rule :=
  ⟨"职工一方或者企业工会", "职工一方或者企业工会", "", "请求上级工会派员指导和帮助开展平等协商", .choice⟩
theorem rule_a9f5c93d8fb4_13 (e : Evidence) :
    review check_a9f5c93d8fb4_13 e = outcome check_a9f5c93d8fb4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f5c93d8fb4_13.context = .yes ∧ e.party check_a9f5c93d8fb4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f5c93d8fb4_13.action = .yes ∧ qualification check_a9f5c93d8fb4_13 e = .yes :=
  review_iff check_a9f5c93d8fb4_13 e
example : tests check_a9f5c93d8fb4_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第九条（节选）　市场监督管理部门应当公布举报投诉电话或者电子邮件地址，接受咨询、投诉和举报。
适用语境与履行义务
-/
def check_b335a1bc4d0c_9 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "", "公布举报投诉电话或者电子邮件地址，接受咨询、投诉和举报", .duty⟩
theorem rule_b335a1bc4d0c_9 (e : Evidence) :
    review check_b335a1bc4d0c_9 e = outcome check_b335a1bc4d0c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b335a1bc4d0c_9.context = .yes ∧ e.party check_b335a1bc4d0c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b335a1bc4d0c_9.action = .yes ∧ qualification check_b335a1bc4d0c_9 e = .yes :=
  review_iff check_b335a1bc4d0c_9 e
example : tests check_b335a1bc4d0c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第三十二条（节选）　从事食品小摊贩经营应当有与其经营的食品品种、数量相适应的工具、容器、工作台面以及防蝇、防雨、防尘等设备设施。
适用语境与履行义务
-/
def check_b335a1bc4d0c_32 : Rule :=
  ⟨"从事食品小摊贩经营", "从事食品小摊贩经营", "", "有与其经营的食品品种、数量相适应的工具、容器、工作台面以及防蝇、防雨、防尘等设备设施", .duty⟩
theorem rule_b335a1bc4d0c_32 (e : Evidence) :
    review check_b335a1bc4d0c_32 e = outcome check_b335a1bc4d0c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b335a1bc4d0c_32.context = .yes ∧ e.party check_b335a1bc4d0c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b335a1bc4d0c_32.action = .yes ∧ qualification check_b335a1bc4d0c_32 e = .yes :=
  review_iff check_b335a1bc4d0c_32 e
example : tests check_b335a1bc4d0c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第四十三条（节选）　列入黑名单的食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营者三年内不得从事食品生产经营活动。
适用语境与禁止行为
-/
def check_b335a1bc4d0c_43 : Rule :=
  ⟨"列入黑名单的食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营者三年内", "列入黑名单的食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营者三年内", "", "从事食品生产经营活动", .ban⟩
theorem rule_b335a1bc4d0c_43 (e : Evidence) :
    review check_b335a1bc4d0c_43 e = outcome check_b335a1bc4d0c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_b335a1bc4d0c_43.context = .yes ∧ e.party check_b335a1bc4d0c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b335a1bc4d0c_43.action = .yes ∧ qualification check_b335a1bc4d0c_43 e = .yes :=
  review_iff check_b335a1bc4d0c_43 e
example : tests check_b335a1bc4d0c_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十四条（节选）　在鄱阳湖生态经济区内，各级人民政府应当加强农村生活污水处理设施建设，结合生态乡、镇、村创建活动，实施河塘清淤，改造和完善水利设施，利用河塘沟渠的自净能力处理生活污水。
适用语境与履行义务
-/
def check_ec50cc93b5b7_44 : Rule :=
  ⟨"在鄱阳湖生态经济区内", "各级人民政府", "", "加强农村生活污水处理设施建设，结合生态乡、镇、村创建活动，实施河塘清淤，改造和完善水利设施，利用河塘沟渠的自净能力处理生活污水", .duty⟩
theorem rule_ec50cc93b5b7_44 (e : Evidence) :
    review check_ec50cc93b5b7_44 e = outcome check_ec50cc93b5b7_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec50cc93b5b7_44.context = .yes ∧ e.party check_ec50cc93b5b7_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec50cc93b5b7_44.action = .yes ∧ qualification check_ec50cc93b5b7_44 e = .yes :=
  review_iff check_ec50cc93b5b7_44 e
example : tests check_ec50cc93b5b7_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
