import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十九条（节选）　实验区建设应当坚持城乡一体、地上与地下统筹开发，完善地下综合管网，构建绿色交通系统，积极应用节能环保新材料、新技术，提高城市建成区绿化覆盖率。
适用语境与履行义务
-/
def check_f566009be44a_19 : Rule :=
  ⟨"实验区建设", "实验区建设", "", "坚持城乡一体、地上与地下统筹开发，完善地下综合管网，构建绿色交通系统，积极应用节能环保新材料、新技术，提高城市建成区绿化覆盖率", .duty⟩
theorem rule_f566009be44a_19 (e : Evidence) :
    review check_f566009be44a_19 e = outcome check_f566009be44a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f566009be44a_19.context = .yes ∧ e.party check_f566009be44a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f566009be44a_19.action = .yes ∧ qualification check_f566009be44a_19 e = .yes :=
  review_iff check_f566009be44a_19 e
example : tests check_f566009be44a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十二条（节选）　实验区应当构建水资源集约利用与优化配置体系，优先保护饮用水源地，加强饮用水源地及其他地表水体、地下水源的水质监测和综合治理，加大对饮用水源地保护的投入，加强区外调水，提高区内供水质量。
适用语境与履行义务
-/
def check_f566009be44a_52 : Rule :=
  ⟨"实验区", "实验区", "", "构建水资源集约利用与优化配置体系，优先保护饮用水源地，加强饮用水源地及其他地表水体、地下水源的水质监测和综合治理，加大对饮用水源地保护的投入，加强区外调水，提高区内供水质量", .duty⟩
theorem rule_f566009be44a_52 (e : Evidence) :
    review check_f566009be44a_52 e = outcome check_f566009be44a_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_f566009be44a_52.context = .yes ∧ e.party check_f566009be44a_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f566009be44a_52.action = .yes ∧ qualification check_f566009be44a_52 e = .yes :=
  review_iff check_f566009be44a_52 e
example : tests check_f566009be44a_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第二条（节选）　常委会组成人员应当高举中国特色社会主义伟大旗帜，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，坚持中国共产党的领导、人民当家作主、依法治国有机统一，坚持人民代表大会制度，坚定不移推进社会主义民主法治建设，坚持走中国特色社会主义政治发展道路。
适用语境与履行义务
-/
def check_fca926bf7974_2 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "高举中国特色社会主义伟大旗帜，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，坚持中国共产党的领导、人民当家作主、依法治国有机统一，坚持人民代表大会制度，坚定不移推进社会主义民主法治建设，坚持走中国特色社会主义政治发展道路", .duty⟩
theorem rule_fca926bf7974_2 (e : Evidence) :
    review check_fca926bf7974_2 e = outcome check_fca926bf7974_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_fca926bf7974_2.context = .yes ∧ e.party check_fca926bf7974_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fca926bf7974_2.action = .yes ∧ qualification check_fca926bf7974_2 e = .yes :=
  review_iff check_fca926bf7974_2 e
example : tests check_fca926bf7974_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十六条（节选）　传统风貌建筑所有权人、管理人或者使用人有权参与传统风貌建筑涉及其利益事项的管理。
适用语境与行使权利
-/
def check_541ff0189d65_26 : Rule :=
  ⟨"传统风貌建筑所有权人、管理人或者使用人", "传统风貌建筑所有权人、管理人或者使用人", "", "参与传统风貌建筑涉及其利益事项的管理", .right⟩
theorem rule_541ff0189d65_26 (e : Evidence) :
    review check_541ff0189d65_26 e = outcome check_541ff0189d65_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_541ff0189d65_26.context = .yes ∧ e.party check_541ff0189d65_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_541ff0189d65_26.action = .yes ∧ qualification check_541ff0189d65_26 e = .yes :=
  review_iff check_541ff0189d65_26 e
example : tests check_541ff0189d65_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十一条（节选）　台湾同胞可以在市、县(区)工商行政主管部门直接登记申请设立个体工商户，依法从事闽台农业合作活动。
适用语境与选择办理
-/
def check_ef0f175013c2_11 : Rule :=
  ⟨"台湾同胞", "台湾同胞", "", "在市、县(区)工商行政主管部门直接登记申请设立个体工商户，依法从事闽台农业合作活动", .choice⟩
theorem rule_ef0f175013c2_11 (e : Evidence) :
    review check_ef0f175013c2_11 e = outcome check_ef0f175013c2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef0f175013c2_11.context = .yes ∧ e.party check_ef0f175013c2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef0f175013c2_11.action = .yes ∧ qualification check_ef0f175013c2_11 e = .yes :=
  review_iff check_ef0f175013c2_11 e
example : tests check_ef0f175013c2_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第十八条（节选）　各级人民政府侨务行政主管部门对本规定负有组织实施和行政监督的职责，有权对华侨投资权益的保护事宜要求有关部门作出答复。
适用语境与行使权利
-/
def check_00e72ec6a4c3_18 : Rule :=
  ⟨"各级人民政府侨务行政主管部门对本规定负有组织实施和行政监督的职责", "各级人民政府侨务行政主管部门对本规定负有组织实施和行政监督的职责", "", "对华侨投资权益的保护事宜要求有关部门作出答复", .right⟩
theorem rule_00e72ec6a4c3_18 (e : Evidence) :
    review check_00e72ec6a4c3_18 e = outcome check_00e72ec6a4c3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_00e72ec6a4c3_18.context = .yes ∧ e.party check_00e72ec6a4c3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00e72ec6a4c3_18.action = .yes ∧ qualification check_00e72ec6a4c3_18 e = .yes :=
  review_iff check_00e72ec6a4c3_18 e
example : tests check_00e72ec6a4c3_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第三条（节选）　开展公共文化服务工作应当深入贯彻落实习近平文化思想，坚持以人民为中心，坚持以社会主义核心价值观为引领，发展社会主义先进文化，弘扬红色文化，传承中华优秀传统文化，发掘地域特色文化，共建共享、面向基层、服务大众，体现公益性、基本性、均等性、便利性。
适用语境与履行义务
-/
def check_21e41f5ac9d3_3 : Rule :=
  ⟨"开展公共文化服务工作", "开展公共文化服务工作", "", "深入贯彻落实习近平文化思想，坚持以人民为中心，坚持以社会主义核心价值观为引领，发展社会主义先进文化，弘扬红色文化，传承中华优秀传统文化，发掘地域特色文化，共建共享、面向基层、服务大众，体现公益性、基本性、均等性、便利性", .duty⟩
theorem rule_21e41f5ac9d3_3 (e : Evidence) :
    review check_21e41f5ac9d3_3 e = outcome check_21e41f5ac9d3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_21e41f5ac9d3_3.context = .yes ∧ e.party check_21e41f5ac9d3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21e41f5ac9d3_3.action = .yes ∧ qualification check_21e41f5ac9d3_3 e = .yes :=
  review_iff check_21e41f5ac9d3_3 e
example : tests check_21e41f5ac9d3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第九条（节选）　在公路上行驶的车辆，其轴载质量应当符合公路工程技术标准要求。
适用语境与履行义务
-/
def check_aafcd7199ffd_9 : Rule :=
  ⟨"在公路上行驶的车辆", "其轴载质量", "", "符合公路工程技术标准要求", .duty⟩
theorem rule_aafcd7199ffd_9 (e : Evidence) :
    review check_aafcd7199ffd_9 e = outcome check_aafcd7199ffd_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aafcd7199ffd_9.context = .yes ∧ e.party check_aafcd7199ffd_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aafcd7199ffd_9.action = .yes ∧ qualification check_aafcd7199ffd_9 e = .yes :=
  review_iff check_aafcd7199ffd_9 e
example : tests check_aafcd7199ffd_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第七条（节选）　对先征后减（免）的农业税，从确定减（免）之日起三个月内如数退还给农民，不得截留或挪用。
适用语境与禁止行为
-/
def check_0e82387f850e_7 : Rule :=
  ⟨"对先征后减（免）的农业税，从确定减（免）之日起三个月内如数退还给农民", "对先征后减（免）的农业税，从确定减（免）之日起三个月内如数退还给农民", "", "截留或挪用", .ban⟩
theorem rule_0e82387f850e_7 (e : Evidence) :
    review check_0e82387f850e_7 e = outcome check_0e82387f850e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e82387f850e_7.context = .yes ∧ e.party check_0e82387f850e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e82387f850e_7.action = .yes ∧ qualification check_0e82387f850e_7 e = .yes :=
  review_iff check_0e82387f850e_7 e
example : tests check_0e82387f850e_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第十条（节选）　捐赠人有权决定受赠人及捐赠的方式、数量、用途。
适用语境与行使权利
-/
def check_6549541c9c36_10 : Rule :=
  ⟨"捐赠人", "捐赠人", "", "决定受赠人及捐赠的方式、数量、用途", .right⟩
theorem rule_6549541c9c36_10 (e : Evidence) :
    review check_6549541c9c36_10 e = outcome check_6549541c9c36_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6549541c9c36_10.context = .yes ∧ e.party check_6549541c9c36_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6549541c9c36_10.action = .yes ∧ qualification check_6549541c9c36_10 e = .yes :=
  review_iff check_6549541c9c36_10 e
example : tests check_6549541c9c36_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四十五条（节选）　获得过半数选票的当选代表的人数少于应选代表的名额时，对不足的名额应当另行选举。
适用语境与履行义务
-/
def check_27c48bbf3fdd_45 : Rule :=
  ⟨"获得过半数选票的当选代表的人数少于应选代表的名额时", "对不足的名额", "", "另行选举", .duty⟩
theorem rule_27c48bbf3fdd_45 (e : Evidence) :
    review check_27c48bbf3fdd_45 e = outcome check_27c48bbf3fdd_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c48bbf3fdd_45.context = .yes ∧ e.party check_27c48bbf3fdd_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c48bbf3fdd_45.action = .yes ∧ qualification check_27c48bbf3fdd_45 e = .yes :=
  review_iff check_27c48bbf3fdd_45 e
example : tests check_27c48bbf3fdd_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五十一条（节选）　县、乡两级人民代表大会代表，受原选区选民的监督，原选区选民有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_27c48bbf3fdd_51 : Rule :=
  ⟨"县、乡两级人民代表大会代表，受原选区选民的监督", "原选区选民", "", "罢免自己选出的代表", .right⟩
theorem rule_27c48bbf3fdd_51 (e : Evidence) :
    review check_27c48bbf3fdd_51 e = outcome check_27c48bbf3fdd_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c48bbf3fdd_51.context = .yes ∧ e.party check_27c48bbf3fdd_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c48bbf3fdd_51.action = .yes ∧ qualification check_27c48bbf3fdd_51 e = .yes :=
  review_iff check_27c48bbf3fdd_51 e
example : tests check_27c48bbf3fdd_51 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第十七条（节选）　国家安全机关应当予以支持和协助。
适用语境与履行义务
-/
def check_d97fede34703_17 : Rule :=
  ⟨"国家安全机关", "国家安全机关", "", "予以支持和协助", .duty⟩
theorem rule_d97fede34703_17 (e : Evidence) :
    review check_d97fede34703_17 e = outcome check_d97fede34703_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d97fede34703_17.context = .yes ∧ e.party check_d97fede34703_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d97fede34703_17.action = .yes ∧ qualification check_d97fede34703_17 e = .yes :=
  review_iff check_d97fede34703_17 e
example : tests check_d97fede34703_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十三条（节选）　未经国家安全机关专项验收、逾期不整改或者整改不合格的，该建设项目不得投入使用。
适用语境与禁止行为
-/
def check_d97fede34703_33 : Rule :=
  ⟨"未经国家安全机关专项验收、逾期不整改或者整改不合格的", "该建设项目", "", "投入使用", .ban⟩
theorem rule_d97fede34703_33 (e : Evidence) :
    review check_d97fede34703_33 e = outcome check_d97fede34703_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d97fede34703_33.context = .yes ∧ e.party check_d97fede34703_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d97fede34703_33.action = .yes ∧ qualification check_d97fede34703_33 e = .yes :=
  review_iff check_d97fede34703_33 e
example : tests check_d97fede34703_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省发挥村规民约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a21b1d0e81
原文节选
第一条（节选）　制定村规民约应当依据《中华人民共和国村民委员会组织法》，坚持党组织领导下的自治、法治、德治相结合，体现社会主义核心价值观，弘扬中华优秀传统文化，立足本村实际，突出本村特点，促进乡村振兴发展，做到通俗易懂、简便易行。
适用语境与履行义务
-/
def check_afb6a2c5458e_1 : Rule :=
  ⟨"制定村规民约", "制定村规民约", "", "依据《中华人民共和国村民委员会组织法》，坚持党组织领导下的自治、法治、德治相结合，体现社会主义核心价值观，弘扬中华优秀传统文化，立足本村实际，突出本村特点，促进乡村振兴发展，做到通俗易懂、简便易行", .duty⟩
theorem rule_afb6a2c5458e_1 (e : Evidence) :
    review check_afb6a2c5458e_1 e = outcome check_afb6a2c5458e_1.mode true ↔ e.sameEvent = true ∧
    e.applies check_afb6a2c5458e_1.context = .yes ∧ e.party check_afb6a2c5458e_1.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afb6a2c5458e_1.action = .yes ∧ qualification check_afb6a2c5458e_1 e = .yes :=
  review_iff check_afb6a2c5458e_1 e
example : tests check_afb6a2c5458e_1 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第三十条（节选）　从事交通运输的单位和个人，接到运送被征召预备役人员任务的通知或者被征召人员提出运送请求时，应当优先运送被征召的预备役人员。
限定方式与履行义务
-/
def check_d3a595e3c30e_30 : Rule :=
  ⟨"从事交通运输的单位和个人，接到运送被征召预备役人员任务的通知或者被征召人员提出运送请求时", "从事交通运输的单位和个人，接到运送被征召预备役人员任务的通知或者被征召人员提出运送请求时", "优先", "运送被征召的预备役人员", .duty⟩
theorem rule_d3a595e3c30e_30 (e : Evidence) :
    review check_d3a595e3c30e_30 e = outcome check_d3a595e3c30e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3a595e3c30e_30.context = .yes ∧ e.party check_d3a595e3c30e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3a595e3c30e_30.action = .yes ∧ qualification check_d3a595e3c30e_30 e = .yes :=
  review_iff check_d3a595e3c30e_30 e
example : tests check_d3a595e3c30e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三条（节选）　土地管理应当贯彻执行十分珍惜、合理利用土地和切实保护耕地的基本国策，落实土地用途管制制度，严格限制农用地转为建设用地，控制建设用地总量，对耕地实行特殊保护。
适用语境与履行义务
-/
def check_a6764ba02342_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "贯彻执行十分珍惜、合理利用土地和切实保护耕地的基本国策，落实土地用途管制制度，严格限制农用地转为建设用地，控制建设用地总量，对耕地实行特殊保护", .duty⟩
theorem rule_a6764ba02342_3 (e : Evidence) :
    review check_a6764ba02342_3 e = outcome check_a6764ba02342_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6764ba02342_3.context = .yes ∧ e.party check_a6764ba02342_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6764ba02342_3.action = .yes ∧ qualification check_a6764ba02342_3 e = .yes :=
  review_iff check_a6764ba02342_3 e
example : tests check_a6764ba02342_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第九条（节选）　任何组织和个人都有权对污染土壤环境的行为进行举报。
适用语境与行使权利
-/
def check_6460a94dc013_9 : Rule :=
  ⟨"任何组织和个人都", "任何组织和个人都", "", "对污染土壤环境的行为进行举报", .right⟩
theorem rule_6460a94dc013_9 (e : Evidence) :
    review check_6460a94dc013_9 e = outcome check_6460a94dc013_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6460a94dc013_9.context = .yes ∧ e.party check_6460a94dc013_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6460a94dc013_9.action = .yes ∧ qualification check_6460a94dc013_9 e = .yes :=
  review_iff check_6460a94dc013_9 e
example : tests check_6460a94dc013_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第二十二条（节选）　城镇污水处理设施维护运营单位或者污泥处理单位应当按照国家和本省标准对污水进行安全处理、对污泥进行无害化处理处置，并采取措施防止土壤污染。
适用语境与履行义务
-/
def check_6460a94dc013_22 : Rule :=
  ⟨"城镇污水处理设施维护运营单位或者污泥处理单位", "城镇污水处理设施维护运营单位或者污泥处理单位", "", "按照国家和本省标准对污水进行安全处理、对污泥进行无害化处理处置，并采取措施防止土壤污染", .duty⟩
theorem rule_6460a94dc013_22 (e : Evidence) :
    review check_6460a94dc013_22 e = outcome check_6460a94dc013_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6460a94dc013_22.context = .yes ∧ e.party check_6460a94dc013_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6460a94dc013_22.action = .yes ∧ qualification check_6460a94dc013_22 e = .yes :=
  review_iff check_6460a94dc013_22 e
example : tests check_6460a94dc013_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第三十九条（节选）　县级以上地方人民政府有关部门开展土壤污染状况普查、详查、监测、现场检查，需要到相关地块取样时，土地使用权人应当予以配合。
适用语境与履行义务
-/
def check_6460a94dc013_39 : Rule :=
  ⟨"县级以上地方人民政府有关部门开展土壤污染状况普查、详查、监测、现场检查，需要到相关地块取样时", "土地使用权人", "", "予以配合", .duty⟩
theorem rule_6460a94dc013_39 (e : Evidence) :
    review check_6460a94dc013_39 e = outcome check_6460a94dc013_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6460a94dc013_39.context = .yes ∧ e.party check_6460a94dc013_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6460a94dc013_39.action = .yes ∧ qualification check_6460a94dc013_39 e = .yes :=
  review_iff check_6460a94dc013_39 e
example : tests check_6460a94dc013_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第八条（节选）　全省基本农田保护区面积应当不低于耕地总面积的百分之八十五。
适用语境与履行义务
-/
def check_bd5961d96c6d_8 : Rule :=
  ⟨"全省基本农田保护区面积", "全省基本农田保护区面积", "", "不低于耕地总面积的百分之八十五", .duty⟩
theorem rule_bd5961d96c6d_8 (e : Evidence) :
    review check_bd5961d96c6d_8 e = outcome check_bd5961d96c6d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd5961d96c6d_8.context = .yes ∧ e.party check_bd5961d96c6d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd5961d96c6d_8.action = .yes ∧ qualification check_bd5961d96c6d_8 e = .yes :=
  review_iff check_bd5961d96c6d_8 e
example : tests check_bd5961d96c6d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第十条（节选）　不具备耕作条件的土地不得划入基本农田保护区。
适用语境与禁止行为
-/
def check_bd5961d96c6d_10 : Rule :=
  ⟨"不具备耕作条件的土地", "不具备耕作条件的土地", "", "划入基本农田保护区", .ban⟩
theorem rule_bd5961d96c6d_10 (e : Evidence) :
    review check_bd5961d96c6d_10 e = outcome check_bd5961d96c6d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd5961d96c6d_10.context = .yes ∧ e.party check_bd5961d96c6d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd5961d96c6d_10.action = .yes ∧ qualification check_bd5961d96c6d_10 e = .yes :=
  review_iff check_bd5961d96c6d_10 e
example : tests check_bd5961d96c6d_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第四条（节选）　凡未建立工会组织的外商投资企业，上级工会有权派员到该单位宣传《中华人民共和国工会法》等法律、法规，指导组建工会。
适用语境与行使权利
-/
def check_397580c0f0a6_4 : Rule :=
  ⟨"凡未建立工会组织的外商投资企业", "上级工会", "", "派员到该单位宣传《中华人民共和国工会法》等法律、法规，指导组建工会", .right⟩
theorem rule_397580c0f0a6_4 (e : Evidence) :
    review check_397580c0f0a6_4 e = outcome check_397580c0f0a6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_397580c0f0a6_4.context = .yes ∧ e.party check_397580c0f0a6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_397580c0f0a6_4.action = .yes ∧ qualification check_397580c0f0a6_4 e = .yes :=
  review_iff check_397580c0f0a6_4 e
example : tests check_397580c0f0a6_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第二十五条（节选）　有条件的地方可以扩大检查对象和增加筛查项目。
适用语境与选择办理
-/
def check_6b6067f62677_25 : Rule :=
  ⟨"有条件的地方", "有条件的地方", "", "扩大检查对象和增加筛查项目", .choice⟩
theorem rule_6b6067f62677_25 (e : Evidence) :
    review check_6b6067f62677_25 e = outcome check_6b6067f62677_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b6067f62677_25.context = .yes ∧ e.party check_6b6067f62677_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b6067f62677_25.action = .yes ∧ qualification check_6b6067f62677_25 e = .yes :=
  review_iff check_6b6067f62677_25 e
example : tests check_6b6067f62677_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，强化安全发展等先进理念，坚持安全第一、预防为主、标本兼治、综合治理、系统建设的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_9fd29a9da5cc_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，强化安全发展等先进理念，坚持安全第一、预防为主、标本兼治、综合治理、系统建设的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_9fd29a9da5cc_3 (e : Evidence) :
    review check_9fd29a9da5cc_3 e = outcome check_9fd29a9da5cc_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fd29a9da5cc_3.context = .yes ∧ e.party check_9fd29a9da5cc_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fd29a9da5cc_3.action = .yes ∧ qualification check_9fd29a9da5cc_3 e = .yes :=
  review_iff check_9fd29a9da5cc_3 e
example : tests check_9fd29a9da5cc_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_79188b42c64e_3 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_79188b42c64e_3 (e : Evidence) :
    review check_79188b42c64e_3 e = outcome check_79188b42c64e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_79188b42c64e_3.context = .yes ∧ e.party check_79188b42c64e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79188b42c64e_3.action = .yes ∧ qualification check_79188b42c64e_3 e = .yes :=
  review_iff check_79188b42c64e_3 e
example : tests check_79188b42c64e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第八条（节选）　村民委员会成员可以兼任下属委员会成员。
适用语境与选择办理
-/
def check_e013f4ca8f2e_8 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会成员", .choice⟩
theorem rule_e013f4ca8f2e_8 (e : Evidence) :
    review check_e013f4ca8f2e_8 e = outcome check_e013f4ca8f2e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e013f4ca8f2e_8.context = .yes ∧ e.party check_e013f4ca8f2e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e013f4ca8f2e_8.action = .yes ∧ qualification check_e013f4ca8f2e_8 e = .yes :=
  review_iff check_e013f4ca8f2e_8 e
example : tests check_e013f4ca8f2e_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十五条（节选）　经营者以商业广告、产品说明、销售推介、实物样品或者通知、声明、店堂告示等方式，对商品或者服务的质量、价格、售后责任等做出具体确定的承诺，应当履行。
适用语境与履行义务
-/
def check_daa5c4dc28a9_15 : Rule :=
  ⟨"经营者以商业广告、产品说明、销售推介、实物样品或者通知、声明、店堂告示等方式，对商品或者服务的质量、价格、售后责任等做出具体确定的承诺", "经营者以商业广告、产品说明、销售推介、实物样品或者通知、声明、店堂告示等方式，对商品或者服务的质量、价格、售后责任等做出具体确定的承诺", "", "履行", .duty⟩
theorem rule_daa5c4dc28a9_15 (e : Evidence) :
    review check_daa5c4dc28a9_15 e = outcome check_daa5c4dc28a9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_15.context = .yes ∧ e.party check_daa5c4dc28a9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_15.action = .yes ∧ qualification check_daa5c4dc28a9_15 e = .yes :=
  review_iff check_daa5c4dc28a9_15 e
example : tests check_daa5c4dc28a9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第五条（节选）　（五）地面及井下供电系统必须符合矿山安全规程和行业技术规范。
适用语境与履行义务
-/
def check_536d3066d874_5 : Rule :=
  ⟨"（五）地面及井下供电系统", "（五）地面及井下供电系统", "", "符合矿山安全规程和行业技术规范", .duty⟩
theorem rule_536d3066d874_5 (e : Evidence) :
    review check_536d3066d874_5 e = outcome check_536d3066d874_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_536d3066d874_5.context = .yes ∧ e.party check_536d3066d874_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_536d3066d874_5.action = .yes ∧ qualification check_536d3066d874_5 e = .yes :=
  review_iff check_536d3066d874_5 e
example : tests check_536d3066d874_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三条（节选）　居民委员会（社区居民委员会）、村民委员会应当协助做好道路交通安全管理工作。
适用语境与履行义务
-/
def check_cfc84faa2a5f_3 : Rule :=
  ⟨"居民委员会（社区居民委员会）、村民委员会", "居民委员会（社区居民委员会）、村民委员会", "", "协助做好道路交通安全管理工作", .duty⟩
theorem rule_cfc84faa2a5f_3 (e : Evidence) :
    review check_cfc84faa2a5f_3 e = outcome check_cfc84faa2a5f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_3.context = .yes ∧ e.party check_cfc84faa2a5f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_3.action = .yes ∧ qualification check_cfc84faa2a5f_3 e = .yes :=
  review_iff check_cfc84faa2a5f_3 e
example : tests check_cfc84faa2a5f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第二十四条（节选）　在少数民族人口较多的地方，当地县人民政府应根据实际情况，建立寄宿制民族小学和民族中学，对家庭生活有困难的少数民族学生，应当减免学杂费，实行助学金和定期困难补助。
适用语境与履行义务
-/
def check_1c6b2fd5b196_24 : Rule :=
  ⟨"在少数民族人口较多的地方，当地县人民政府应根据实际情况，建立寄宿制民族小学和民族中学，对家庭生活有困难的少数民族学生", "在少数民族人口较多的地方，当地县人民政府应根据实际情况，建立寄宿制民族小学和民族中学，对家庭生活有困难的少数民族学生", "", "减免学杂费，实行助学金和定期困难补助", .duty⟩
theorem rule_1c6b2fd5b196_24 (e : Evidence) :
    review check_1c6b2fd5b196_24 e = outcome check_1c6b2fd5b196_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c6b2fd5b196_24.context = .yes ∧ e.party check_1c6b2fd5b196_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c6b2fd5b196_24.action = .yes ∧ qualification check_1c6b2fd5b196_24 e = .yes :=
  review_iff check_1c6b2fd5b196_24 e
example : tests check_1c6b2fd5b196_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第五十九条（节选）　处理结果应当以适当方式告知相关单位和人员。
适用语境与履行义务
-/
def check_db4030f7699c_59 : Rule :=
  ⟨"处理结果", "处理结果", "", "以适当方式告知相关单位和人员", .duty⟩
theorem rule_db4030f7699c_59 (e : Evidence) :
    review check_db4030f7699c_59 e = outcome check_db4030f7699c_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_db4030f7699c_59.context = .yes ∧ e.party check_db4030f7699c_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db4030f7699c_59.action = .yes ∧ qualification check_db4030f7699c_59 e = .yes :=
  review_iff check_db4030f7699c_59 e
example : tests check_db4030f7699c_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第十七条（节选）　以招标或者拍卖方式出让海域使用权的，编制招标或者拍卖方案的部门应当委托评估机构对拟出让使用权的海域进行评估，并根据评估结果确定招标的标底或者拍卖的保留价。
适用语境与履行义务
-/
def check_5d90097a694d_17 : Rule :=
  ⟨"以招标或者拍卖方式出让海域使用权的", "编制招标或者拍卖方案的部门", "", "委托评估机构对拟出让使用权的海域进行评估，并根据评估结果确定招标的标底或者拍卖的保留价", .duty⟩
theorem rule_5d90097a694d_17 (e : Evidence) :
    review check_5d90097a694d_17 e = outcome check_5d90097a694d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d90097a694d_17.context = .yes ∧ e.party check_5d90097a694d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d90097a694d_17.action = .yes ∧ qualification check_5d90097a694d_17 e = .yes :=
  review_iff check_5d90097a694d_17 e
example : tests check_5d90097a694d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第二条（节选）　在本省行政区域及毗邻海域从事海岸带保护、利用及其他活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_f2574a4b8563_2 : Rule :=
  ⟨"在本省行政区域及毗邻海域从事海岸带保护、利用及其他活动的单位和个人", "在本省行政区域及毗邻海域从事海岸带保护、利用及其他活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_f2574a4b8563_2 (e : Evidence) :
    review check_f2574a4b8563_2 e = outcome check_f2574a4b8563_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2574a4b8563_2.context = .yes ∧ e.party check_f2574a4b8563_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2574a4b8563_2.action = .yes ∧ qualification check_f2574a4b8563_2 e = .yes :=
  review_iff check_f2574a4b8563_2 e
example : tests check_f2574a4b8563_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十六条（节选）　船舶垃圾应当存放在容器或者垃圾袋内。
适用语境与履行义务
-/
def check_827a225daf50_26 : Rule :=
  ⟨"船舶垃圾", "船舶垃圾", "", "存放在容器或者垃圾袋内", .duty⟩
theorem rule_827a225daf50_26 (e : Evidence) :
    review check_827a225daf50_26 e = outcome check_827a225daf50_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_827a225daf50_26.context = .yes ∧ e.party check_827a225daf50_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_827a225daf50_26.action = .yes ∧ qualification check_827a225daf50_26 e = .yes :=
  review_iff check_827a225daf50_26 e
example : tests check_827a225daf50_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第三十九条（节选）　物业服务人和居民用户对相关施工作业应当予以配合。
适用语境与履行义务
-/
def check_1289ae3a3fe4_39 : Rule :=
  ⟨"物业服务人和居民用户对相关施工作业", "物业服务人和居民用户对相关施工作业", "", "予以配合", .duty⟩
theorem rule_1289ae3a3fe4_39 (e : Evidence) :
    review check_1289ae3a3fe4_39 e = outcome check_1289ae3a3fe4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1289ae3a3fe4_39.context = .yes ∧ e.party check_1289ae3a3fe4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1289ae3a3fe4_39.action = .yes ∧ qualification check_1289ae3a3fe4_39 e = .yes :=
  review_iff check_1289ae3a3fe4_39 e
example : tests check_1289ae3a3fe4_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十条（节选）　献血点应当布局在商业综合体（商场）、公园、车站、景点、高校、企业集中区等交通便捷、人流量大的区域。
适用语境与履行义务
-/
def check_87af5dab2e76_10 : Rule :=
  ⟨"献血点", "献血点", "", "布局在商业综合体（商场）、公园、车站、景点、高校、企业集中区等交通便捷、人流量大的区域", .duty⟩
theorem rule_87af5dab2e76_10 (e : Evidence) :
    review check_87af5dab2e76_10 e = outcome check_87af5dab2e76_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_87af5dab2e76_10.context = .yes ∧ e.party check_87af5dab2e76_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87af5dab2e76_10.action = .yes ∧ qualification check_87af5dab2e76_10 e = .yes :=
  review_iff check_87af5dab2e76_10 e
example : tests check_87af5dab2e76_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第七条（节选）　社会科学普及应当从社会实际和公众需求出发，采取举办讲坛、讲座、咨询、展览、文艺演出，出版书刊、电子和音像制品等形式普及社会科学知识。
适用语境与履行义务
-/
def check_aa9f8bfcad5f_7 : Rule :=
  ⟨"社会科学普及", "社会科学普及", "", "从社会实际和公众需求出发，采取举办讲坛、讲座、咨询、展览、文艺演出，出版书刊、电子和音像制品等形式普及社会科学知识", .duty⟩
theorem rule_aa9f8bfcad5f_7 (e : Evidence) :
    review check_aa9f8bfcad5f_7 e = outcome check_aa9f8bfcad5f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9f8bfcad5f_7.context = .yes ∧ e.party check_aa9f8bfcad5f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9f8bfcad5f_7.action = .yes ∧ qualification check_aa9f8bfcad5f_7 e = .yes :=
  review_iff check_aa9f8bfcad5f_7 e
example : tests check_aa9f8bfcad5f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第十一条（节选）　凡属规定不应公开的内容，不得以任何方式传播。
适用语境与禁止行为
-/
def check_8230a356aaac_11 : Rule :=
  ⟨"凡属规定不应公开的内容", "凡属规定不应公开的内容", "", "以任何方式传播", .ban⟩
theorem rule_8230a356aaac_11 (e : Evidence) :
    review check_8230a356aaac_11 e = outcome check_8230a356aaac_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8230a356aaac_11.context = .yes ∧ e.party check_8230a356aaac_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8230a356aaac_11.action = .yes ∧ qualification check_8230a356aaac_11 e = .yes :=
  review_iff check_8230a356aaac_11 e
example : tests check_8230a356aaac_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第二十三条（节选）　全省政府粮食储备根据国务院确定的总量规模实施，并实行动态调整，地方各级政府粮食储备规模不得低于上一级人民政府确定的数量，并及时足额落实到位，确保储备粮数量真实、质量良好、储存安全。
适用语境与禁止行为
-/
def check_3eec6a90b5bc_23 : Rule :=
  ⟨"全省政府粮食储备根据国务院确定的总量规模实施，并实行动态调整", "地方各级政府粮食储备规模", "", "低于上一级人民政府确定的数量，并及时足额落实到位，确保储备粮数量真实、质量良好、储存安全", .ban⟩
theorem rule_3eec6a90b5bc_23 (e : Evidence) :
    review check_3eec6a90b5bc_23 e = outcome check_3eec6a90b5bc_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eec6a90b5bc_23.context = .yes ∧ e.party check_3eec6a90b5bc_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eec6a90b5bc_23.action = .yes ∧ qualification check_3eec6a90b5bc_23 e = .yes :=
  review_iff check_3eec6a90b5bc_23 e
example : tests check_3eec6a90b5bc_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第三条（节选）　老年人依法享有人身、财产等权益，从国家和社会获得物质帮助的权利，享受社会服务和社会优待的权利，参与社会发展和共享发展成果的权利，任何单位和个人不得侵犯。
适用语境与禁止行为
-/
def check_852b3b54a213_3 : Rule :=
  ⟨"老年人依法享有人身、财产等权益，从国家和社会获得物质帮助的权利，享受社会服务和社会优待的权利，参与社会发展和共享发展成果的权利", "任何单位和个人", "", "侵犯", .ban⟩
theorem rule_852b3b54a213_3 (e : Evidence) :
    review check_852b3b54a213_3 e = outcome check_852b3b54a213_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_852b3b54a213_3.context = .yes ∧ e.party check_852b3b54a213_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_852b3b54a213_3.action = .yes ∧ qualification check_852b3b54a213_3 e = .yes :=
  review_iff check_852b3b54a213_3 e
example : tests check_852b3b54a213_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第五条（节选）　航道主管部门可以依法委托其所属的航道管理机构按照省人民政府交通运输主管部门确定的航道管理分工，履行本条例规定的职责。
适用语境与选择办理
-/
def check_8279be21f511_5 : Rule :=
  ⟨"航道主管部门", "航道主管部门", "", "依法委托其所属的航道管理机构按照省人民政府交通运输主管部门确定的航道管理分工，履行本条例规定的职责", .choice⟩
theorem rule_8279be21f511_5 (e : Evidence) :
    review check_8279be21f511_5 e = outcome check_8279be21f511_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_8279be21f511_5.context = .yes ∧ e.party check_8279be21f511_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8279be21f511_5.action = .yes ∧ qualification check_8279be21f511_5 e = .yes :=
  review_iff check_8279be21f511_5 e
example : tests check_8279be21f511_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第十四条（节选）　遗体接受单位可以作为红十字会委托的遗体捐献登记单位。
适用语境与选择办理
-/
def check_4c08378a8bc7_14 : Rule :=
  ⟨"遗体接受单位", "遗体接受单位", "", "作为红十字会委托的遗体捐献登记单位", .choice⟩
theorem rule_4c08378a8bc7_14 (e : Evidence) :
    review check_4c08378a8bc7_14 e = outcome check_4c08378a8bc7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c08378a8bc7_14.context = .yes ∧ e.party check_4c08378a8bc7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c08378a8bc7_14.action = .yes ∧ qualification check_4c08378a8bc7_14 e = .yes :=
  review_iff check_4c08378a8bc7_14 e
example : tests check_4c08378a8bc7_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第十九条（节选）　设区市、县（市、区）红十字会应当将登记情况在三日内报送省红十字会。
适用语境与履行义务
-/
def check_4c08378a8bc7_19 : Rule :=
  ⟨"设区市、县（市、区）红十字会", "设区市、县（市、区）红十字会", "", "将登记情况在三日内报送省红十字会", .duty⟩
theorem rule_4c08378a8bc7_19 (e : Evidence) :
    review check_4c08378a8bc7_19 e = outcome check_4c08378a8bc7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c08378a8bc7_19.context = .yes ∧ e.party check_4c08378a8bc7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c08378a8bc7_19.action = .yes ∧ qualification check_4c08378a8bc7_19 e = .yes :=
  review_iff check_4c08378a8bc7_19 e
example : tests check_4c08378a8bc7_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第二十四条（节选）　未经申请人的书面要求，不得对登记内容进行删减、更改。
适用语境与禁止行为
-/
def check_4c08378a8bc7_24 : Rule :=
  ⟨"未经申请人的书面要求", "未经申请人的书面要求", "", "对登记内容进行删减、更改", .ban⟩
theorem rule_4c08378a8bc7_24 (e : Evidence) :
    review check_4c08378a8bc7_24 e = outcome check_4c08378a8bc7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c08378a8bc7_24.context = .yes ∧ e.party check_4c08378a8bc7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c08378a8bc7_24.action = .yes ∧ qualification check_4c08378a8bc7_24 e = .yes :=
  review_iff check_4c08378a8bc7_24 e
example : tests check_4c08378a8bc7_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第三条（节选）　省人民政府渔业行政主管部门可以根据渔业资源情况和生产需要，调整苗种、亲体的种类和规格，报省人民政府批准后公布施行。
适用语境与选择办理
-/
def check_5620425e5eb3_3 : Rule :=
  ⟨"省人民政府渔业行政主管部门", "省人民政府渔业行政主管部门", "", "根据渔业资源情况和生产需要，调整苗种、亲体的种类和规格，报省人民政府批准后公布施行", .choice⟩
theorem rule_5620425e5eb3_3 (e : Evidence) :
    review check_5620425e5eb3_3 e = outcome check_5620425e5eb3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5620425e5eb3_3.context = .yes ∧ e.party check_5620425e5eb3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5620425e5eb3_3.action = .yes ∧ qualification check_5620425e5eb3_3 e = .yes :=
  review_iff check_5620425e5eb3_3 e
example : tests check_5620425e5eb3_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十三条（节选）　企业应当通过技术创新减少资源消耗和污染物排放。
适用语境与履行义务
-/
def check_c69bb6a47609_43 : Rule :=
  ⟨"企业", "企业", "", "通过技术创新减少资源消耗和污染物排放", .duty⟩
theorem rule_c69bb6a47609_43 (e : Evidence) :
    review check_c69bb6a47609_43 e = outcome check_c69bb6a47609_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c69bb6a47609_43.context = .yes ∧ e.party check_c69bb6a47609_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c69bb6a47609_43.action = .yes ∧ qualification check_c69bb6a47609_43 e = .yes :=
  review_iff check_c69bb6a47609_43 e
example : tests check_c69bb6a47609_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第十七条（节选）　新建、扩建、改建建设工程应当避免对地震监测设施和地震观测环境造成干扰及危害。
适用语境与履行义务
-/
def check_184ed64d7549_17 : Rule :=
  ⟨"新建、扩建、改建建设工程", "新建、扩建、改建建设工程", "", "避免对地震监测设施和地震观测环境造成干扰及危害", .duty⟩
theorem rule_184ed64d7549_17 (e : Evidence) :
    review check_184ed64d7549_17 e = outcome check_184ed64d7549_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_184ed64d7549_17.context = .yes ∧ e.party check_184ed64d7549_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_184ed64d7549_17.action = .yes ∧ qualification check_184ed64d7549_17 e = .yes :=
  review_iff check_184ed64d7549_17 e
example : tests check_184ed64d7549_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第十条（节选）　因设立风景名胜区对土地、森林等自然资源和房屋等财产的所有权人、使用权人造成损失的，风景名胜区所在地县级以上地方人民政府应当就损失的补偿方式、金额和支付期限等事项与权利人充分协商，依法给予补偿。
适用语境与履行义务
-/
def check_73e408255b19_10 : Rule :=
  ⟨"因设立风景名胜区对土地、森林等自然资源和房屋等财产的所有权人、使用权人造成损失的", "风景名胜区所在地县级以上地方人民政府", "", "就损失的补偿方式、金额和支付期限等事项与权利人充分协商，依法给予补偿", .duty⟩
theorem rule_73e408255b19_10 (e : Evidence) :
    review check_73e408255b19_10 e = outcome check_73e408255b19_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_73e408255b19_10.context = .yes ∧ e.party check_73e408255b19_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73e408255b19_10.action = .yes ∧ qualification check_73e408255b19_10 e = .yes :=
  review_iff check_73e408255b19_10 e
example : tests check_73e408255b19_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第五十条（节选）　网络食品交易第三方平台提供者应当对入网食品经营者实行实名登记和营业执照、食品生产经营许可证资格审查，建立入网食品经营者档案，与其签订食品安全管理责任协议，并按照食品安全监督管理部门的要求提供相关数据和信息。
适用语境与履行义务
-/
def check_13c31f72871c_50 : Rule :=
  ⟨"网络食品交易第三方平台提供者", "网络食品交易第三方平台提供者", "", "对入网食品经营者实行实名登记和营业执照、食品生产经营许可证资格审查，建立入网食品经营者档案，与其签订食品安全管理责任协议，并按照食品安全监督管理部门的要求提供相关数据和信息", .duty⟩
theorem rule_13c31f72871c_50 (e : Evidence) :
    review check_13c31f72871c_50 e = outcome check_13c31f72871c_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_50.context = .yes ∧ e.party check_13c31f72871c_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_50.action = .yes ∧ qualification check_13c31f72871c_50 e = .yes :=
  review_iff check_13c31f72871c_50 e
example : tests check_13c31f72871c_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
